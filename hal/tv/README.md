# UAS TV HAL

Optional Android TV interface metadata grounded in `waydroid-atv/android_hardware_interfaces`:

- **HIDL (API 27–30):** `android.hardware.tv.cec` (`1.0`/`1.1`), `android.hardware.tv.input` (`1.0`)
- **AIDL (API 31–37):** `android.hardware.tv.hdmi.cec`, `android.hardware.tv.hdmi.connection`, `android.hardware.tv.hdmi.earc`, `android.hardware.tv.input`, `android.hardware.tv.mediaquality`, `android.hardware.tv.tuner`

Only staged when `--target tv` is selected so `pc` and other minimal builds stay lean.
