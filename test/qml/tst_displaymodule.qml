// SPDX-License-Identifier: GPL-2.0-or-later
//
// tiles/displaymodule.js: old .display modules are not loaded on Plasma 6.8+.

import QtQuick
import QtTest

import "../../package/contents/ui/tiles/displaymodule.js" as DisplayModule

TestCase {
    name: "DisplayModule"

    function test_usable_data() {
        return [
            { tag: "old module, 6.3", module: "1.0.0", plasma: "6.3.5", usable: true },
            { tag: "old module, 6.7", module: "1.0.0", plasma: "6.7.5", usable: true },
            { tag: "old module, 6.8 development", module: "1.0.0", plasma: "6.7.80", usable: false },
            { tag: "old module, 6.8 beta", module: "1.0.0", plasma: "6.7.90", usable: false },
            { tag: "old module, 6.8", module: "1.0.0", plasma: "6.8.0", usable: false },
            { tag: "old module, 6.10", module: "1.0.0", plasma: "6.10.1", usable: false },
            { tag: "old module, 7", module: "1.0.0", plasma: "7.0.0", usable: false },
            { tag: "old module, no version", module: "1.0.0", plasma: "", usable: false },
            { tag: "old module, undefined", module: "1.0.0", plasma: undefined, usable: false },
            { tag: "pre-release module, 6.7", module: "0.1.0", plasma: "6.7.5", usable: true },
            { tag: "pre-release module, 6.8", module: "0.1.0", plasma: "6.8.4", usable: false },
            { tag: "later module, 6.8", module: "1.0.10", plasma: "6.8.4", usable: true },
            { tag: "new module, 6.7", module: "1.0.1", plasma: "6.7.5", usable: true },
            { tag: "new module, 6.8", module: "1.0.1", plasma: "6.8.4", usable: true },
            { tag: "new module, no version", module: "1.0.1", plasma: "", usable: true }
        ];
    }

    function test_usable(data) {
        compare(DisplayModule.usable(data.module, ["core", "display"], data.plasma), data.usable);
    }

    function test_leftoverModule() {
        // .core was rebuilt without .display: the installed one is older.
        compare(DisplayModule.usable("1.0.1", ["core", "audio", "network"], "6.8.4"), false);
        compare(DisplayModule.usable("1.0.0", ["core"], "6.7.5"), false);
    }
}
