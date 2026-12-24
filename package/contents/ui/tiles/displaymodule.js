// SPDX-License-Identifier: GPL-2.0-or-later
//
// Whether the installed .display module may be loaded.
//
// The applet and the compiled modules are updated separately, so a new applet
// can meet old modules. Before version 1.0.1 the .display module calls
// functions that libkscreen 6.8 (Plasma 6.8) removed, and the first such call
// ends the whole plasmashell process. It must not be loaded there; from 1.0.1
// a module that does not fit the installed libraries fails to import instead.

.pragma library

/// @p coreVersion and @p builtModules: ModuleInfo.version and .builtModules,
/// which describe the build .core belongs to. A .display module that was not
/// part of that build is a leftover of an older one and is never loaded.
/// @p plasmaVersion: "6.8.4"; anything that is not a version counts as new,
/// because loading is the risky answer.
function usable(coreVersion, builtModules, plasmaVersion) {
    if (builtModules.indexOf("display") === -1) {
        return false;
    }
    if (!/^(0\.|1\.0\.0$)/.test(coreVersion)) {
        return true;
    }
    const match = /^6\.(\d+)/.exec(plasmaVersion || "");
    // 6.7.80 and up are the pre-releases of 6.8.
    return match !== null && (Number(match[1]) < 7 || (Number(match[1]) === 7 && !/^6\.7\.[89]\d/.test(plasmaVersion)));
}
