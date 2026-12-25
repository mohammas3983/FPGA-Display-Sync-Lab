<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="VGA / Display Sync Timing Generator" width="100%" />
  <br/><br/>
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation</a></p>
</div>

---

## مشخصات زمان‌بندی (`disp_sync.v`)

| محور | ناحیه فعال | Front Porch | Sync | Back Porch | کل | قطبیت |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| **افقی** | `640` | `16` | `96` | `48` | **`800`** | Active-Low |
| **عمودی** | `480` | `11` | `2` | `31` | **`525`** | Active-Low |

## رابط ماژول `VGA_Sync`
- ورودی‌ها: `clk` (کلاک پیکسل)، `LOCKED` (قفل PLL)
- خروجی‌ها: `video_on`، `hsync`، `vsync` و `RGB[23:0]`


---

<div align="center">
  <strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>

</div>
