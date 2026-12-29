# UAS Wiki

Universal Android Subsystem (`jimedranddotorg/uas`) builds universal Android images for **Jimdroid** from **API 20 (Android 4.4 KitKat)** through **API 36+**.

## API Tiers & HAL Generations
| API | Android | HAL Generation | Build Files |
|-----|---------|----------------|-------------|
| 20  | 4.4     | HAL1           | `Android.mk` |
| 25  | 7.1     | HAL1           | `Android.mk` |
| 27  | 8.1     | HIDL (early)   | `Android.mk` |
| 29  | 10      | HIDL           | `Android.bp` |
| 30  | 11      | HIDL/AIDL      | `Android.bp` |
| 33  | 13      | AIDL           | `Android.bp` |
| 34  | 14      | AIDL           | `Android.bp` |
| 35  | 15      | AIDL           | `Android.bp` |
| 36  | 16      | AIDL           | `Android.bp` |

## Usage
```bash
./scripts/uas-build --api 34 --flavor vanilla-foss --target pc --arch x86_64 --dry-run
./scripts/uas-build --api 20 --flavor vanilla-foss --target wear --arch x86 --emit-manifest --out out
```
