# Nauvis Grace Period

**Author:** NineToe (a.k.a PacketSpike) | **Version:** 1.0.1 | **Factorio:** 2.1

A configurable grace period on Nauvis so you can focus on building your factory before normal enemy attacks begin.

## Installation

Copy the release ZIP (`nauvis-grace_1.0.0.zip`) into `%APPDATA%/Factorio/mods` on Windows. Do not extract it. Enable the mod in Factorio.

## Configuration

Go to **Settings → Mod settings → Map** and set the grace period in minutes. Default: 120; range: 0–10,080. The timer starts when the mod is first initialized in a save and uses simulation ticks. Changes adjust the total duration from the original start. Once expired, the grace period cannot restart.

Use `/nauvis-grace` to check remaining time. A warning appears within the final five minutes.

## Behavior and limitations

- Uses native peaceful mode on Nauvis only; restores the original setting on expiry.
- Enemy evolution, pollution and expansion settings remain unchanged.
- Enemies can retaliate, and existing attack orders may persist.
- Before removing the mod during grace, set duration to zero and save.
- Other mods modifying peaceful mode may conflict.

## Build

Package `info.json`, `control.lua`, `settings.lua`, and `locale/` inside a top-level folder named `nauvis-grace_1.0.0`, then ZIP that folder as `nauvis-grace_1.0.0.zip`.

## Testing

The original 1.0.0 gameplay implementation was confirmed working in Factorio 2.1 by NineToe (a.k.a PacketSpike)
