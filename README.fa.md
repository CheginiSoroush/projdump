<div align="center" dir="rtl">

<img src="docs/assets/banner.svg" alt="projdump — کل پروژه را در یک فایل برای هوش مصنوعی بریز">

# 📦 projdump

**کل کدبیز شما. یک فایل. آمادهٔ هوش مصنوعی.**

پروج‌دامپ هر پروژه‌ای — درخت دایرکتوری، سورس‌ها و آمار — را در یک فایل واحد
Markdown، XML یا JSON می‌ریزد تا مستقیم در **Claude**، **ChatGPT**، **DeepSeek**،
**Gemini** یا هر مدل زبانی دیگری بیندازید.

[![CI](https://github.com/CheginiSoroush/projdump/actions/workflows/ci.yml/badge.svg)](https://github.com/CheginiSoroush/projdump/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![bash](https://img.shields.io/badge/bash-5.0%2B-4EAA25?logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![tests](https://img.shields.io/badge/tests-71%20passing-2EA043)](test/)
[![shellcheck](https://img.shields.io/badge/shellcheck-clean-2EA043?logo=shell&logoColor=white)](.shellcheckrc)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Docs](https://img.shields.io/badge/docs-live%20site-34D399?logo=githubpages&logoColor=white)](https://cheginisoroush.github.io/projdump/)
[![Try Online](https://img.shields.io/badge/try_it-in_your_browser-10B981?logo=googlechrome&logoColor=white)](https://cheginisoroush.github.io/projdump/#playground)

[English](README.md) · **فارسی**

</div>

---

> [!TIP]
> 🌐 **مستندات تعاملی و سازندهٔ دستور:** [cheginisoroush.github.io/projdump](https://cheginisoroush.github.io/projdump/)
>
> 🚀 راهنمای صفر تا صد انتشار در گیت‌هاب و جذب بازدید: [docs/GOING-LIVE.md](docs/GOING-LIVE.md)

## 🎬 ببینید چطور کار می‌کند

<div align="center">
<img src="docs/assets/demo.svg" alt="دموی متحرک پروج‌دامپ در ترمینال" width="760">
</div>

## 🤔 چرا؟

چت‌بات‌ها وقتی **کل تصویر** را ببینند هوشمندتر جواب می‌دهند. اما کپی‌کردن مخزن، پوشه‌به‌پوشه،
کند، پرخطا و کلافه‌کننده است. `projdump` این را با **یک دستور** حل می‌کند:

- 🌳 **درخت دایرکتوری**، همهٔ **فایل‌های سورس** با تگ زبان درست، به‌همراه **خلاصهٔ آماری**؛
- در **یک فایل** به اندازهٔ **بودجهٔ توکن** شما، در قالبی که مدل‌تان دوست دارد؛
- تولیدشده **۱۰۰٪ لوکال** — کد شما هرگز به سرور کسی نمی‌رود.

هیچ وابستگی‌ای فراتر از `bash 5+`، `find` و `git` ندارد. `python3` (اسکنر دسته‌ای) و
`jq` (کوت‌کردن سریع‌تر JSON) اگر نصب باشند استفاده و در نبودشان بی‌صدا رد می‌شوند.
**نسخهٔ ۲ بین ۷ تا ۲۵ برابر سریع‌تر است** — به‌جای فراخوانی ~۶ فرایند کمکی برای هر
فایل، یک فرایند python3 کل درخت را در یک گذر اسکن می‌کند.

## ✨ امکانات

- ⚡ **اسکنر دسته‌ای v2** — یک گذر python3 برای کل درخت (بدون فراخوانی به ازای هر فایل)، ۷ تا ۲۵ برابر سریع‌تر روی مخازن بزرگ
- 🌳 رندرکنندهٔ درخت دایرکتوری داخلی — بدون نیاز به `tree(1)`، همراه با `--tree-depth N`
- 🎨 تگ زبان برای بیش از ۱۲۰ پسوند فایل (هایلایت Markdown / XML)
- 🧩 `--ext-only sh,py` و `--exclude` و **`--include`** — هر دو قابل تکرار
- 📏 `--max-size` با مقایسهٔ دقیق در سطح بایت
- 🚫 تشخیص فایل باینری با مسیر سریع پسوندی (بدون فراخوانی `file(1)` برای رسانه‌ها)
- 🎯 سه قالب: **Markdown**، **XML** (بلوک‌های `<file>` مناسب Claude)، **JSON**
- ✂️ `--since REF` — فقط تغییرات بعد از یک رفرنس گیت را دامپ کن
- 💰 `--tokens-budget N` **یا `--model NAME`** — جا شدن در پنجرهٔ کانتکست (پیش‌تنظیم برای gpt-4o، claude-sonnet، gemini-2.5-pro، …)
- 📚 `--split 60k` — تقسیم دامپ به بخش‌هایی به اندازهٔ چت‌های طولانی
- ⚖️ **تخمین وزنی توکن** — به تفکیک کلاس زبان، نه تقسیم مسطح بر ۳٫۵
- ⚙️ فایل تنظیمات برای پیش‌فرض‌های همیشگی شما — به‌صورت خودکار از XDG خوانده می‌شود؛ فایل‌های پروژه فقط با `--config` (هرگز به‌خودی‌خود اجرا نمی‌شوند، پس پروژه‌های نامطمئن نمی‌توانند کد اجرا کنند)
- 📜 `--git-log N` — افزودن N کامیت آخر به دامپ
- 🔀 `--sort name|size|size-desc|ext` — کنترل ترتیب فایل‌ها
- 📝 `--note` — درج بلوک «یادداشت برای هوش مصنوعی» در ابتدای خروجی
- 🗂️ تفکیک زبان‌ها + جدول بزرگ‌ترین فایل‌ها در خلاصه
- 🌿 فرادادهٔ گیت در هدر (`main @ a1b2c3d (dirty)`)
- 📋 کپی خودکار در کلیپ‌بورد (`pbcopy` / `wl-copy` / `clip.exe` / `putclip` / `xclip` / `xsel`)
- 📊 خلاصه با تعداد فایل، خط، حجم و تخمین (وزنی) توکن
- 🛡️ فنس امن و escape صحیح CDATA — دامپ هرگز خودش را خراب نمی‌کند
- ⚡ در مخازن گیت از `git ls-files` استفاده می‌کند؛ پس `.gitignore` رعایت می‌شود — بیرون مخازن هم به‌صورت best-effort رعایت می‌شود
- 🩺 `--verbose` — دلیل ردشدن هر فایل را دقیق توضیح می‌دهد
- 🔍 اجرای خشک با `--list` — دقیقاً ببینید چه چیزی دامپ می‌شد
- 🌐 [سایت مستندات دوزبانه](https://cheginisoroush.github.io/projdump/) — سازندهٔ تعاملی دستور، جست‌وجوی ⌘/Ctrl+K (۵۸ نتیجه شامل همهٔ فلگ‌ها، دستورکارها و پیش‌تنظیم‌ها)، کتاب دستورکارهای آمادهٔ کپی (با دکمه‌های *کپی همه* و *دانلود ‎.sh*، دکمهٔ 🔗 کپی لینک برای هر دستورکار و لینک‌های عمیق ‎`?recipe=RX`‎ / ‎`#recipe=RX`‎ که دستورکار را هنگام باز شدن خودکار اجرا می‌کنند)، **زمین بازی با ترمینال شبیه‌سازی‌شده** (CLI را همین‌جا در مرورگر امتحان کنید، بدون نصب — **▶ نمایش** برای اجرای دست‌آزاد یا **⬇ گزارش** برای ذخیرهٔ نشست)، برگهٔ میان‌برهای صفحه‌کلید با ‎`?`‎، دانلود برگهٔ تقلب و ابزار تخمین توکن (انگلیسی + فارسی، تم تاریک/روشن)

## 🚀 شروع سریع

```bash
git clone https://github.com/CheginiSoroush/projdump.git
cd projdump
./install.sh
exec $SHELL          # یا: source ~/.bashrc
```

`install.sh` فایل `projdump.sh` را با symlink در `~/.local/bin` قرار می‌دهد (با
`--prefix /usr/local` قابل تغییر است) و تکمیل خودکار bash و zsh را نصب می‌کند. به‌جز فایل‌های
تکمیل خودکار چیزی کپی نمی‌شود؛ پس `git pull` نصب شما را به‌روز نگه می‌دارد.

> ▶ **عجله دارید؟** [پروج‌دامپ را در مرورگر امتحان کنید](https://cheginisoroush.github.io/projdump/#playground) —
> یک ترمینال شبیه‌سازی‌شده با همان فلگ‌ها و همان شکل خروجی، بدون هیچ نصبی.

## 🎯 نحوهٔ استفاده

```bash
cd ~/my-project

projdump                              # → my-project_dump.md
projdump --model claude-sonnet        # جا شدن در کانتکست ۲۰۰k
projdump --split 60k                  # بخش‌های تکه‌ای برای چت‌های طولانی
projdump -o out.md                    # نام دلخواه خروجی
projdump --no-tree                    # بدون درخت دایرکتوری
projdump --tree-depth 2               # درخت فشرده
projdump -e sh,bats                   # فقط فایل‌های شل
projdump -x 'test/*' -x '*.min.js'    # ردکردن مسیرها (قابل تکرار)
projdump -i 'src/*' -i 'docs/*'       # فقط این مسیرها
projdump --since HEAD~5 --git-log 10  # تغییرات اخیر + تاریخچه
projdump --tokens-budget 60000        # جا شدن در پنجرهٔ کانتکست
projdump --sort size-desc             # بزرگ‌ترین فایل‌ها اول
projdump --list                       # پیش‌نمایش فهرست فایل‌ها
projdump --note 'باگ‌های امنیتی احراز هویت را بررسی کن'
projdump --max-size 100               # ردکردن فایل‌های بالای ۱۰۰ کیلوبایت
projdump --format xml                 # XML برای Claude
projdump --format json                # JSON (مناسب jq)
projdump --stdout | pbcopy            # مستقیم به کلیپ‌بورد
projdump -v                           # توضیح فایل‌های ردشده
projdump -q                           # بی‌صدا: بدون خط خلاصه
```

> 💡 **نمی‌دانید کدام فلگ‌ها را لازم دارید؟** در
> [سازندهٔ دستور](https://cheginisoroush.github.io/projdump/#builder) دستورتان را بسازید،
> از [کتاب دستورکارها](https://cheginisoroush.github.io/projdump/#cookbook) یک گردش‌کاری آماده کپی کنید،
> یا در سایت مستندات `Ctrl+K` را بزنید تا همهٔ فلگ‌ها را جست‌وجو کنید — و همان‌جا
> [برگهٔ تقلب](https://cheginisoroush.github.io/projdump/#options) را هم دانلود کنید.

<details>
<summary><b>🔧 فهرست کامل گزینه‌ها</b></summary>

| فلگ | توضیح |
|---|---|
| `[output]`، `-o, --output FILE` | فایل خروجی (پیش‌فرض: `<project>_dump.<ext>`) |
| `-f, --format md\|xml\|json` | قالب خروجی (پیش‌فرض `md`) |
| `--split N[k\|m]` | نوشتن چند بخش، هر کدام ≤ N توکن (مثلاً `--split 60k`) |
| `-e, --ext-only sh,md` | فقط این پسوندها (بی‌توجه به بزرگی/کوچکی حروف) |
| `-x, --exclude GLOB` | ردکردن مسیرهای منطبق، قابل تکرار |
| `-i, --include GLOB` | فقط مسیرهای منطبق، قابل تکرار |
| `--since REF` | فقط فایل‌های تغییرکرده از یک رفرنس گیت (+ فایل‌های untracked) |
| `--sort KEY` | `name` (پیش‌فرض)، `size`، `size-desc`، `ext` |
| `--tokens-budget N` | توقف افزودن فایل پس از رسیدن به ~N توکن |
| `--model NAME` | بودجهٔ پیش‌تنظیم برای یک مدل (ببینید: `--list-models`) |
| `--list-models` | نمایش پیش‌تنظیم‌های موجود و خروج |
| `--max-size N` | ردکردن فایل‌های بزرگ‌تر از N کیلوبایت (پیش‌فرض `500`) |
| `--no-tree` | عدم درج درخت دایرکتوری |
| `--tree-depth N` | محدودکردن عمق درخت (پیش‌فرض: نامحدود) |
| `--note TEXT` | افزودن بلوک «یادداشت برای هوش مصنوعی» در ابتدای خروجی |
| `--git-log N` | درج N کامیت آخر در دامپ |
| `-j, --jobs N` | workerهای موازی برای probing پشتیبان (پیش‌فرض: خودکار) |
| `--config FILE` | استفاده از این فایل تنظیمات (پیش‌فرض: XDG؛ فایل‌های پروژه فقط با همین فلگ و هرگز به‌خودی‌خود اجرا نمی‌شوند) |
| `--no-config` | نادیده‌گرفتن همهٔ فایل‌های تنظیمات |
| `--include-secrets` | ⚠️ غیرفعال‌کردن گارد سکرت: درج فایل‌های حساس و بدون رداکشن مقادیر |
| `--allow-file PATH` | عبور یک فایل مشخص از قاعدهٔ *نام‌محور* گارد سکرت (قابل تکرار، مسیر دقیق) — مثلاً فایل کدی به نام `secret-utils.ts`؛ مقادیر توکن‌مانند همچنان رداکت می‌شوند |
| `--list` | اجرای خشک: چاپ فهرست و خروج |
| `--stdout` | نوشتن به stdout به‌جای فایل |
| `--copy` / `--no-copy` | اجبار / غیرفعال‌سازی کپی در کلیپ‌بورد |
| `-v, --verbose` | توضیح فایل‌های ردشده روی stderr |
| `-q, --quiet` | چاپ نکردن خط خلاصه |
| `--version` | نمایش نسخه |
| `-h, --help` | نمایش راهنما |

</details>

<details>
<summary><b>📤 قالب‌های خروجی</b></summary>

**Markdown** — خوانا برای انسان، با آمار هر فایل، تفکیک زبان‌ها و جدول خلاصه.

````markdown
# 📦 my-project — Project Dump

**Generated:** 2026-10-08 12:00:00 UTC
**Path:** `/home/you/my-project`
**Git:** `main @ a1b2c3d (clean)`
...

## 📄 Source Files

### `src/main.py`

```python
print("hello")
```

<sub>1 lines · 19B</sub>

---

## 📊 Summary

| Files | Lines | Size |
|---:|---:|---:|
| 1 | 1 | 19B |

> Roughly 5 tokens (weighted per language)

### 🗂️ Languages

| Language | Files | Lines | Size |
|---|---:|---:|---:|
| python | 1 | 1 | 19B |
````

**XML** — بلوک‌های `<file>` مناسب Claude همراه با CDATA:

```xml
<project name="my-project" path="/home/you/my-project" generated="2026-10-08T12:00:00Z" tool="projdump v2.0.0" git="main @ a1b2c3d (clean)">
  <file path="src/main.py" lang="python" lines="1" bytes="19">
    <![CDATA[
print("hello")
    ]]>
  </file>
  <stats files="1" lines="1" bytes="19" tokens="5">
    <language name="python" files="1" lines="1" bytes="19"/>
  </stats>
</project>
```

**JSON** — سازگار با jq، محتوای بایت‌به‌بایت یکسان (خط پایانی حفظ می‌شود):

```json
{"project":"my-project","files":[{"path":"src/main.py","lang":"python","lines":1,"bytes":19,"content":"print(\"hello\")\n"}],"stats":{"files":1,"lines":1,"bytes":19,"tokens":5,"languages":{"python":{"files":1,"lines":1,"bytes":19}}}}
```

</details>

## ⚡ نسخهٔ ۲ — نسخهٔ سریع

نسخهٔ ۱ برای هر فایل ~۶ فرایند کمکی اجرا می‌کرد (~۴۰ ثانیه برای مخزنی با ۲۰۰۰ فایل).
نسخهٔ ۲ همه را دسته‌ای انجام می‌دهد: **یک فرایند python3** همهٔ فایل‌ها را (حجم، خط،
تشخیص باینری، بک‌تیک، CDATA) در یک گذر اسکن می‌کند، درخت با bash خالص رندر می‌شود و
تگ‌های زبان کش می‌شوند — هیچ فراخوانی به ازای فایل:

| دامپ ۲۰۰۰ فایل | v1.1.0 | v2.0.0 | سرعت |
|---|---:|---:|---:|
| `--format md`   | 40.6 s | 5.5 s | **7.3×** |
| `--format xml`  | 40.6 s | 2.4 s | **17×** |
| `--format json` | 40.6 s | 1.6 s | **25×** |

بدون python3، نسخهٔ ۲ به یک دستهٔ GNU `stat` و سپس به probing تک‌فایلی شبیه v1 عقب‌نشینی
می‌کند — همه‌جا درست کار می‌کند (از جمله BSD/macOS؛ بدون `sort -z` یا `numfmt` مخصوص GNU).

## ⚠️ نکته دربارهٔ فایل‌های خروجی

فایلی که در حال نوشته‌شدن است همیشه کنار گذاشته می‌شود (حتی در زیرپوشه‌ها) و
`*_dump.md|xml|json` در `.gitignore` همین پروژه هست. اگر با **نام سفارشی** دامپ بگیرید
(`projdump notes.md`)، آن فایل یک فایل معمولی پروژه حساب می‌شود و دامپِ *بعدی* آن را
شامل می‌شود — آن را به `.gitignore` اضافه کنید یا از `--exclude 'notes.md'` استفاده کنید.

## 🧪 تست

```bash
git clone --depth 1 https://github.com/bats-core/bats-core.git
bats-core/bin/bats test/          # اختیاری: jq، shellcheck
```

**۷۱ تست کاربردی** هر سه قالب، نام‌های فایل متخاصم (گیومه، خط جدید، بک‌تیک، `<>&`)،
فایل تنظیمات، پیش‌تنظیم مدل‌ها، بخش‌های `--split`، توکن‌های وزنی و دقت بایتیِ همهٔ
فیلترها را پوشش می‌دهد.

## 🤝 مشارکت

ایسو و پول‌ریکوئست خوش‌آمد است — قوانین سبک‌نویسی (بدون خطای shellcheck، تست bats برای
هر رفتار) و نقشهٔ راه در [CONTRIBUTING.md](CONTRIBUTING.md).

## 🗑️ حذف نصب

```bash
./uninstall.sh        # یا: ./install.sh --uninstall
```

## 📄 مجوز

MIT — ببینید [LICENSE](LICENSE)

<div align="center" dir="rtl">
<sub>ساخته‌شده با بش و کمی لجبازی 🔒 ۱۰۰٪ لوکال اجرا می‌شود — بدون هیچ تلمتری.</sub>
</div>
