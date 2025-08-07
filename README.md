# Custom PPSSPP shaders

A small collection of custom shaders for the PPSSPP emulator.

## How to install PPSSPP shaders

The location where to put the files depends on your operating system.

From within PPSSPP, use **Settings** > **System** > **Show Memory Stick folder** to open the main directory.
Locate the `PSP` subdirectory and create a `shaders` directory within it if it does not already exists, i.e., `PSP/shaders/`.
Put the shader files (`.fsh`, `.vsh` and `.ini`) into the `PSP/shaders/` subdirectory in the memory stick folder.

## Contents

### DPX

This is a port of the **DPX/Cineon** shader from ReShade originally authored by Loadus and Marot Satil.

Due to PPSSPP being limited to a maximum of 4 user-configurable values per shader, the settings have been reduced to:

- Contrast
- Saturation
- Colorfulness
- Strength

The "RGB Curve" and "RGB C" settings have been removed and the values are hardcoded in the shader code now.
They are set the default from the original DPX shader.

Note that the contrast and colorfulness sliders work in reverse, which is the same like in the original ReShade version.

### Edge Flicker Fix for Phantasy Star

This shader is intended as a stopgap measure for the ["Flickering pink screen edge" PPSSPP bug](https://github.com/hrydgard/ppsspp/issues/16858) affecting Phantasy Star Portable 2 Infinity (PSPo2i).
It adds slim black borders to screen edges to cover up the affected areas.

Per default, the borders are only applied to the right and bottom edge but can also be mirrored to their opposing edges (left and top respectively) to form a proper symmetric frame around the screen by setting the "Symmetric" parameter in the shader's settings to 1.

The size of the borders can be configured for the right and bottom edges individually in the shader's settings. However, the default sizes should be the smallest size possible to cover up the pink flicker, so usually you shouldn't need to adjust them.
