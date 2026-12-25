<div align="center">
  <img src="docs/banner.svg" alt="VGA / Display Sync Timing Generator" width="100%" />
  <br/><br/>
  [![License](https://img.shields.io/badge/License-MIT-6366F1?style=for-the-badge)](LICENSE)
  <p><strong>English</strong> | <a href="README.fa.md">نسخه فارسی</a></p>
</div>

---

## Timing Specification (`sources_1/new/disp_sync.v`)

| Axis | Active | Front Porch | Sync | Back Porch | Total | Polarity |
| --- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Horizontal** | `640` | `16` | `96` | `48` | **`800`** | Active-Low |
| **Vertical** | `480` | `11` | `2` | `31` | **`525`** | Active-Low |

## Module Interface (`VGA_Sync`)

| Port | Direction | Width | Description |
| --- | :---: | :---: | --- |
| `clk` | In | 1 | Pixel clock (~25.175 MHz) |
| `LOCKED` | In | 1 | PLL lock guard / synchronous reset when low |
| `video_on` | Out | 1 | High inside active `640×480` display area |
| `hsync` | Out | 1 | Active-low horizontal sync pulse |
| `vsync` | Out | 1 | Active-low vertical sync pulse |
| `RGB` | Out | 24 | 24-bit pixel color output |


---

<div align="center">
  <strong>MohammadSadegh Ghasemi</strong> — Isfahan University of Technology (IUT)<br/>
  GitHub: <a href="https://github.com/mohammas3983">@mohammas3983</a>
</div>
