# 7Ktel radio bridge integration

This directory contains the Android framework companion used by 7Ktel on the
Samsung Galaxy A20 (SM-A205W).

## ROM product integration

The bridge module is vendored under `7ktel-radio-bridge/`, where Soong discovers
its `Android.bp`. Include the product fragment from the **full ROM product
makefile**:

```make
$(call inherit-product, device/samsung/a20/7ktel_radio_bridge.mk)
```

The fragment installs the privileged platform-signed app in `system_ext` and
copies the fixed `READ_PHONE_STATE` default-permission grant into
`system_ext/etc/default-permissions`.

## Important boundary

The repository's existing `device.mk` belongs to its recovery/TWRP build
configuration. The 7Ktel fragment is intentionally **not** included there:
the bridge must run in Android's full framework environment, not in recovery.

The module uses Android's `TelephonyManager` to report only the SIM state over
the abstract local socket `@7ktel-radio-sim`. It does not expose IMSI, ICCID,
IMEI, PIN, PUK, or phone number and does not access Samsung IPC devices.

## Build and runtime verification

A ROM build must compile `7KtelRadioBridge` from the same Android platform
source tree as the target ROM and include the fragment above in that ROM's
product configuration. A successful host-side Java/API compile is not a
substitute for this Soong build, installation, SELinux validation, or a
physical SIM test.

Android and Alpine must be able to see the same abstract Unix socket namespace.
The Alpine daemon authenticates the Android peer as UID 1000; the Android
service accepts only a root client. SELinux policy and namespace visibility
must be verified on the actual ROM/runtime before claiming the bridge works.
