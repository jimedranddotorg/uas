# UAS Automotive HAL

Optional Android Automotive interface metadata grounded in `waydroid-atv/android_hardware_interfaces`:

- **HIDL (API 27–30):** `android.hardware.automotive.vehicle` (`2.0`)
- **AIDL (API 31–37):** `android.hardware.automotive.audiocontrol`, `android.hardware.automotive.can`, `android.hardware.automotive.evs`, `android.hardware.automotive.ivn`, `android.hardware.automotive.occupant_awareness`, `android.hardware.automotive.remoteaccess`, `android.hardware.automotive.vehicle`

Only staged when `--target automotive` is selected so `pc` and other minimal builds stay lean.
