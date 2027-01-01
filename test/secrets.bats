# Secret guard: sensitive-file exclusion, content redaction, --include-secrets.
# All secret values below are synthetic fakes.
load helpers

setup() {
  new_repo
  a app.py 'normal = "hello"'
  a README.md '# hi'
}

@test "secrets: .env and key files are excluded by default" {
  a .env 'API_KEY=fake-env-value-123456'
  a server.pem 'fake pem material'
  a id_rsa 'fake key material'
  a credentials.json '{"fake": true}'
  a sub/.env.local 'TOKEN=fake-local-value'
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"fake-env-value-123456"* ]]
  [[ "$output" != *"fake pem material"* ]]
  [[ "$output" != *"fake key material"* ]]
  [[ "$output" != *"fake-local-value"* ]]
  [[ "$output" == *"Secret guard: excluded 5 sensitive file(s)"* ]]
  [[ "$output" == *".env"* ]]
}

@test "secrets: .env.example is kept, placeholders untouched" {
  a .env.example 'TOKEN=your-token-here'
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" == *".env.example"* ]]
  [[ "$output" == *"your-token-here"* ]]
}

@test "secrets: token-like values are redacted in content" {
  cat > tokens.py <<'EOF'
gh = "ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
bot = "123456789:AAEffffffffffffffffffffffffffffffff"
aws = "AKIAIOSFODNN7EXAMPLE"
hdr = "Authorization: Bearer abcdefghijklmnopqrstuvwxyz012345"
jwt = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIxMjM0NTY3ODkwIn0.signaturepart123456"
password = "hunter2hunter2"
EOF
  git add -A && git -c commit.gpgsign=false commit -qm tokens
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ"* ]]
  [[ "$output" != *"AAEffffffff"* ]]
  [[ "$output" != *"AKIAIOSFODNN7EXAMPLE"* ]]
  [[ "$output" != *"abcdefghijklmnopqrstuvwxyz012345"* ]]
  [[ "$output" != *"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9"* ]]
  [[ "$output" != *"hunter2hunter2"* ]]
  [[ "$output" == *"[REDACTED]"* ]]
  [[ "$output" == *"redacted 6 token-like value(s)"* ]]
}

@test "secrets: private key blocks are redacted whole" {
  cat > key.txt <<'EOF'
-----BEGIN PRIVATE KEY-----
FAKEKEYMATERIAL123456
-----END PRIVATE KEY-----
EOF
  git add -A && git -c commit.gpgsign=false commit -qm key
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"FAKEKEYMATERIAL123456"* ]]
  [[ "$output" == *"[REDACTED PRIVATE KEY]"* ]]
}

@test "secrets: redaction applies to json and xml formats" {
  a tokens.py 'gh = "ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"'
  run_pd --no-tree --format json
  [ "$status" -eq 0 ]
  [[ "$output" != *"ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ"* ]]
  run_pd --no-tree --format xml
  [ "$status" -eq 0 ]
  [[ "$output" != *"ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ"* ]]
}

@test "secrets: --include-secrets opts out, loudly" {
  a .env 'API_KEY=fake-env-value-123456'
  a tokens.py 'gh = "ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"'
  run_pd --no-tree --include-secrets
  [ "$status" -eq 0 ]
  [[ "$output" == *"fake-env-value-123456"* ]]
  [[ "$output" == *"ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ"* ]]
  [[ "$output" == *"secret guard DISABLED"* ]]
}

@test "secrets: symlink escaping the project is excluded" {
  printf 'outside-content-xyz\n' > "$BATS_TEST_TMPDIR/outside.txt"
  ln -s "$BATS_TEST_TMPDIR/outside.txt" linked.txt
  git add linked.txt
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"outside-content-xyz"* ]]
  [[ "$output" == *"linked.txt"* ]]
}

@test "secrets: clean projects get no secret-guard warning" {
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"Secret guard"* ]]
}

@test "secrets: name-heuristic files are excluded by default" {
  a src/secret-utils.ts 'export const mask = (s: string) => "[REDACTED]";'
  a docs/secrets.md '# Rotating secrets'
  run_pd --no-tree
  [ "$status" -eq 0 ]
  [[ "$output" != *"export const mask"* ]]
  [[ "$output" != *"Rotating secrets"* ]]
  [[ "$output" == *"excluded 2 sensitive file(s)"* ]]
}

@test "secrets: --allow-file overrides only the name heuristic" {
  a src/secret-utils.ts 'export const mask = (s: string) => "[REDACTED]";'
  a .env 'API_KEY=fake-env-value-123456'
  run_pd --no-tree --allow-file src/secret-utils.ts
  [ "$status" -eq 0 ]
  [[ "$output" == *"export const mask"* ]]          # allowed file included
  [[ "$output" != *"fake-env-value-123456"* ]]      # .env stays excluded
  [[ "$output" == *"excluded 1 sensitive file(s)"* ]]
  [[ "$output" == *"allowed by name"* ]]
}

@test "secrets: --allow-file still redacts token-like values" {
  a src/secret-utils.ts 'token = "ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"'
  run_pd --no-tree --allow-file src/secret-utils.ts
  [ "$status" -eq 0 ]
  [[ "$output" == *"secret-utils.ts"* ]]
  [[ "$output" != *"ghp_ABCDEFGHIJKLMNOPQRSTUVWXYZ"* ]]
  [[ "$output" == *"[REDACTED]"* ]]
}

@test "secrets: --allow-file rejects patterns and warns when unused" {
  run_pd --no-tree --allow-file 'docs/*'
  [ "$status" -ne 0 ]
  [[ "$output" == *"exact path"* ]]
  run_pd --no-tree --allow-file docs/secrets.md
  [ "$status" -eq 0 ]
  [[ "$output" == *"did not make it into the dump"* ]]
}
