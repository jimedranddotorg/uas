# AGENTS.md — UAS (Universal Android Subsystem)

1. Follow the **Little Meat Proxy (LMP)** policy: human critical thinking stays in the loop.
2. No AI slop or broken placeholder HAL stubs.
3. Maintain both `Android.mk` (API 20–27) and `Android.bp` (API 28+).
4. Default flavor is `vanilla-foss` with F-Droid + F-Droid Privileged Extension.
5. Rolling release versioning: `api<N>-yymmdd-<6commitcode>`.
