import std;
import device_usb from "..";

fn main() {
    var bus = device_usb::UsbBus { ports: 3, .. };
    bus.attached[0] = 1; bus.classes[0] = 3; // HID
    bus.attached[1] = 0; bus.classes[1] = 3; // detached
    bus.attached[2] = 1; bus.classes[2] = 8; // MSC
    let r = device_usb::enumerate_devices(bus, 3);
    assert(r.ok && r.matched == 1);
    let all = device_usb::enumerate_devices(bus, 0);
    assert(all.ok && all.matched == 2);

    let bad = device_usb::enumerate_devices(bus, -1);
    assert(!bad.ok && bad.rc == 1);
    assert(device_usb::usb_diagnostic(bad.rc) == "invalid USB class filter code");
    print("E2E OK");
}
