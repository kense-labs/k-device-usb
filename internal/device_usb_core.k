namespace device_usb_core;

import std;

fn class_valid(cls: i64) -> bool {
    return cls >= 0 && cls <= 255;
}
