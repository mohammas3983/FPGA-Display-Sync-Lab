<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="ماژول سنکرون‌ساز تصویر VGA روی FPGA" width="100%" />
  <br/><br/>
  <a href="#فهرست-کامل-فایل‌ها"><img alt="Files" src="https://img.shields.io/badge/Files-4-34d399?style=for-the-badge" /></a>
  <a href="#مرجع-ماژول‌های-rtl"><img alt="HDL" src="https://img.shields.io/badge/HDL-1-a78bfa?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation (مستندات کامل)</a></p>

</div>

---

## معرفی جامع پروژه

ماژول مستقل تولید زمان‌بندی استاندارد `640×480 @ 60 Hz` (`800×525`) با سیگنال‌های `hsync`، `vsync`، `video_on` و محافظ `LOCKED`.

تمام جداول ماژول‌ها، پورت‌ها، پارامترها، قیدهای `.xdc`، آمار فایل‌های `.coe/.mem` و هش‌های SHA-256 **مستقیماً از سورس واقعی داخل مخزن استخراج شده‌اند**.

---

## آمار و ساختار مخزن

| شاخص | مقدار |
| --- | :---: |
| **کل فایل‌های تمیز** | `4` |
| **فایل‌های Verilog / SystemVerilog** | `1` |
| **فایل‌های VHDL** | `0` |
| **فایل‌های قید XDC** | `0` |
| **فایل‌های حافظه/ضریب (`.coe/.mem`)** | `0` |
| **اسکریپت‌های Python / TCL / MATLAB** | `0` |
| **گزارش‌های PDF** | `0` |
| **مجموع خطوط کد (HDL + اسکریپت)** | `106` |
| **حجم کل مخزن** | `6.6 KB` |

---

## مرجع ماژول‌های RTL

### 1. ماژول `VGA_Sync` — [`sources_1/new/disp_sync.v`](sources_1/new/disp_sync.v) (`106` خط | SHA-256: `2b6a206a`)

| جهت | نوع | عرض | سیگنال |
| :---: | :---: | :---: | --- |
| `input` | `wire` | `1-bit` | `clk` |
| `input` | `wire` | `1-bit` | `LOCKED` |
| `output` | `wire` | `1-bit` | `video_on` |
| `output` | `wire` | `1-bit` | `hsync` |
| `output` | `wire` | `1-bit` | `vsync` |
| `output` | `reg` | `[23:0]` | `RGB` |

---

## فهرست کامل فایل‌ها

| # | مسیر فایل | نوع | حجم | SHA-256 |
| :---: | --- | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | `0.5 KB` | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | `2.1 KB` | `32cb8b4a` |
| 3 | [`LICENSE`](LICENSE) | `—` | `1.1 KB` | `866df8cf` |
| 4 | [`sources_1/new/disp_sync.v`](sources_1/new/disp_sync.v) | `.v` | `3.0 KB` | `2b6a206a` |

---

## راهنمای اجرا و عیب‌یابی

- فایل‌های RTL و تست‌بنچ‌ها را در یک پروژه Vivado هدف قرار داده و `Behavioral Simulation` یا `Synthesis → Implementation → Bitstream` را اجرا کنید.
- هشدار `ZPS7-1` در طراحی‌های تمام-PL روی Zynq-7000 طبیعی است و مانع پروگرم کردن از طریق JTAG نیست.
- تمام پوشه‌های بیلد سنگین Vivado و `ipshared/` توسط `.gitignore` حذف شده‌اند.

---

<div align="center"><strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a> | لایسنس MIT</div>
</div>