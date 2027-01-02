# everpal-patches

ROM source changes for Xiaomi everpal phones (evergo, evergreen, opal; MT6833), kept as patches instead of full copies of each Android repo.

## Use

```bash
repo sync                                 # sync the ROM source first
./apply.sh lunaris-16.2 ~/lunaris         # <set> <ROM source folder>
```

- Running it again skips projects that already have the set. After a `repo sync` that resets them, run it again.
- It checks every project before changing anything, and stops at the first conflict.
- Each `INFO` file has the upstream repo, the commit the patches were made on (`base`) and the resulting tree.

The device tree, vendor tree and kernel are separate: [device](https://github.com/anasvhora284/device_xiaomi_everpal), [vendor](https://github.com/anasvhora284/vendor_xiaomi_everpal), [kernel](https://github.com/anasvhora284/android_kernel_xiaomi_mt6833).

## lunaris-16.2

Current Lunaris 16.2 set.

| Project | Patch |
|---|---|
| `frameworks/av` | codec2: Drop dummy work that comes back as finished |
| `frameworks/base` | GestureLauncherService: Let the double press power gesture be off by default |
|  | ScrimController: Guard against a crash |
|  | OomAdjuster: Keep a recently used game alive longer |
|  | DisplayPowerController: Do not ramp the brightness when leaving doze |
|  | SystemUI: LunarisBar: Make the island size settings work |
|  | display: Make the screen off animation end with the backlight |
|  | SystemUI: Let the Lunaris bar move below the status bar |
|  | OomAdjuster: Only keep recent games on phones with more than 4 GB |
|  | SystemUI: Make the glass clock cheaper to draw |
|  | SystemUI: Center the Lunaris bar and make it smaller |
|  | SystemUI: Make the Lunaris bar narrower with a smaller equalizer |
| `frameworks/native` | RenderEngine: Convert video buffers only when the GPU draws them |
| `hardware/dolby` | dolby: Do not ship the HIDL AC3 and E-AC3 decoder |
| `hardware/interfaces` | cas: 1.2: Build the service as 64-bit |
| `hardware/mediatek` | InCallService: Do not change the speaker gain while a call rings |
|  | bluetooth: Release the chip when the Bluetooth process dies |
| `packages/apps/FaceUnlock` | FaceUnlock: Open the camera after the wake animation |
| `packages/apps/Launcher3` | Launcher3: Pause the search bar and dock blur during app transitions |
|  | Launcher3: Keep the weather widget when the launcher stops |
|  | Launcher3: Fix the broken path of the locked camera icon |
|  | Launcher3: Fit widget clocks that are wider than their space |
| `packages/apps/Settings` | Settings: Let the double press power gesture be off by default |
| `packages/apps/Singularity` | LunarisBar: Limit the height to what fits in the status bar |
|  | LunarisBar: Follow the new defaults and position range |
| `system/memory/mmd` | mmd: Run the zram setup in the mmd domain |
|  | mmd: Do not make the zram setup a critical service |
| `system/sepolicy` | sepolicy: Let mmd run mkswap for the zram setup |
|  | vendor: Drop the nlmsg rules of the simulated Thread radio |
|  | su: Make the domain enforcing in user builds |
|  | mmd: Let the zram setup read mmd.zram.enabled |
| `vendor/lineage` | release: Turn on the memory management daemon |

## lineage-23.2

LineageOS 23.2 set, for the 64-bit only device tree.

| Project | Patch |
|---|---|
| `frameworks/av` | codec2: aidl: keep ComponentStore at its Android 15 size |
|  | codec2: Drop dummy work that comes back as finished |
| `frameworks/base` | GestureLauncherService: Let the double press power gesture be off by default |
|  | OomAdjuster: Keep a recently used game alive longer |
|  | OomAdjuster: Only keep recent games on phones with more than 4 GB |
|  | DisplayPowerController: Do not ramp the brightness when leaving doze |
|  | display: Fade the backlight within 0.5 s when entering doze |
| `frameworks/native` | RenderEngine: Convert video buffers only when the GPU draws them |
| `hardware/interfaces` | cas: 1.2: Build the service as 64-bit |
| `hardware/xiaomi` | aidl: fingerprint: Handle missing devices and closed sessions |
| `kernel/xiaomi/mt6833` | media: mtk-vcu: Fix buffer and error handling |
|  | media: mtk-vcu: Support owned secure handles |
| `packages/apps/Launcher3` | Launcher3: Fit widget clocks that are wider than their space |
| `packages/apps/Settings` | Settings: Let the double press power gesture be off by default |
| `system/core` | fastbootd: Add an option to ignore the lock state |
| `system/memory/mmd` | mmd: Run the zram setup in the mmd domain |
|  | mmd: Do not make the zram setup a critical service |
| `system/sepolicy` | sepolicy: Let mmd run mkswap for the zram setup |
|  | vendor: Drop the nlmsg rules of the simulated Thread radio |
|  | mmd: Let the zram setup read mmd.zram.enabled |
| `vendor/lineage` | release: Turn on the memory management daemon |

Also apply the `hardware/mediatek` and `hardware/dolby` patches of `lunaris-16.2`.

Goes with device `everpal/lineage-23.2`, vendor `dev/vpud64` and kernel `anas/4.14-lunaris-v18`. Not tested on a phone yet.

## lineage-23.0

LineageOS 23.0 set.

| Project | Patch |
|---|---|
| `frameworks/av` | codec2: aidl: keep ComponentStore at its Android 15 size |
|  | codec2: Drop dummy work that comes back as finished |
| `frameworks/base` | DisplayPowerController: Do not ramp the brightness when leaving doze |
|  | GestureLauncherService: Let the double press power gesture be off by default |
|  | display: Fade the backlight within 0.5 s when entering doze |
|  | OomAdjuster: Keep a recently used game alive longer |
| `frameworks/native` | RenderEngine: Convert video buffers only when the GPU draws them |
| `hardware/interfaces` | audio: Allow legacy HALs without the latency mode functions |
|  | cas: 1.2: Build the service as 64-bit |
| `hardware/mediatek` | InCallService: Do not change the speaker gain while a call rings |
| `packages/apps/Launcher3` | Launcher3: Fit widget clocks that are wider than their space |
| `packages/apps/Settings` | Settings: Let the double press power gesture be off by default |

## lunaris-16.2-before-v13

Older versions of three projects, for reference. Use `lunaris-16.2` for new builds.

| Project | Patch |
|---|---|
| `frameworks/base` | GestureLauncherService: Let the double press power gesture be off by default |
|  | ScrimController: Guard against a crash |
|  | OomAdjuster: Keep a recently used game alive longer |
|  | DisplayPowerController: Do not ramp the brightness when leaving doze |
|  | SystemUI: LunarisBar: Make the island size settings work |
| `packages/apps/Singularity` | LunarisBar: Limit the height to what fits in the status bar |
| `vendor/lineage` | config: Update build fingerprint |
|  | config: Update build version |
|  | release: Turn on the memory management daemon |

## Licence

Each patch is under the licence of the project it changes.
