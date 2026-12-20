import std;
import device_usb from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let filters = [-1, 0, 3, 8, 256];
    for a0 in 0..2 {
        for a1 in 0..2 {
            for fi in 0..5 {
                let flt = filters[fi];
                var bus = device_usb::UsbBus { ports: 2, .. };
                bus.attached[0] = a0; bus.classes[0] = 3;
                bus.attached[1] = a1; bus.classes[1] = 8;
                let exp = flt >= 0 && flt <= 255;
                var want: i64 = 0;
                if a0 == 1 && (flt == 0 || flt == 3) { want += 1; }
                if a1 == 1 && (flt == 0 || flt == 8) { want += 1; }
                let r = device_usb::enumerate_devices(bus, flt);
                let post = if exp { r.rc == 0 && r.matched == want } else { r.rc == 1 && r.matched == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
