namespace device_usb;

import std;
import .internal.device_usb_core;

struct UsbBus {
    ports:    i64    = 3,
    attached: i64[8] = [0; 8],
    classes:  i64[8] = [0; 8],
}

struct EnumResult {
    ok:      bool = false,
    rc:      i64  = 0,
    matched: i64  = 0,
}

fn usb_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid USB class filter code";
}

fn enumerate_devices(bus: const UsbBus&, want_class: i64) -> EnumResult {
    if !device_usb_core::class_valid(want_class) {
        return EnumResult { ok: false, rc: 1, matched: 0 };
    }
    var cnt: i64 = 0;
    for i in 0..bus.ports {
        if bus.attached[i] == 1 && (want_class == 0 || bus.classes[i] == want_class) {
            cnt += 1;
        }
    }
    return EnumResult { ok: true, rc: 0, matched: cnt };
}
