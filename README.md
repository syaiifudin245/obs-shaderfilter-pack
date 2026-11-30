# OBS Shader Filter Collection

A set of ready-to-use custom HLSL shaders for the **obs-shaderfilter** plugin in OBS Studio, built with adjustable controls directly inside the filter properties panel.

These effects are great for spontaneous live visuals—such as playing songs, mood transitions, or interactive entertainment moments (a live broadcast style popular in Indonesia).

## Shaders Included

* **`wave_distortion.shader`** — Adds a smooth wave distortion effect to video/image visuals with controls for wave strength, wave frequency, wave speed, and zoom to hide edge artifacts.
* **`smooth_bounce.shader`** — Moves visuals with bouncing or circular motion across multiple directions (*Up-Down*, *Left-Right*, two *Diagonal* directions, *Corner Bounce*, and *Circular*), with controls for movement distance, speed, and zoom.
* **`grid_flash.shader`** — Creates patterned strobe/flash effects across a grid (*1 Full Screen*, *4 Cells 2x2*, *8 Cells 4x2*, or *16 Cells 4x4*) with *Alternating (Checkerboard / Diagonal)* or *Sequential Clockwise* patterns, plus controls for flash speed, fade-out decay, and intensity.

## How to Use in OBS Studio

1. Make sure the **obs-shaderfilter** plugin is installed in OBS Studio.
2. Right-click the **Scene** or **Source** (whichever fits your setup) you want to apply the effect to, then select **Filters**.
3. Under **Effect Filters**, click **`+`** and choose **User-defined Shader**.
4. Check **Load shader text from file**, then select one of the `.shader` files from this repository.
5. Adjust the sliders or dropdown options to match your stream or recording.

### Tip: Use OBS Hotkeys

For quick, spontaneous control during a live session, setting up **Hotkeys** (*Settings > Hotkeys*) is strongly recommended:

* **Key `0`:** Bind to hide/disable all effect filters at once as a clean reset/neutral key.
* **Key `1` (or other number keys):** Bind to toggle/show-hide effects like `wave_distortion` or `smooth_bounce`.
* **Hold a key (Push-to-show):** Ideal for `grid_flash` so the flash effect stays active only while holding the key along with the music beat.

## Usage Terms & Credit

* These shader scripts are **completely free** and open for anyone to use, share, or modify for personal use or broadcasts—**not for commercial resale**.
* Created by **@syaiifudin** — East Java, Indonesia.
