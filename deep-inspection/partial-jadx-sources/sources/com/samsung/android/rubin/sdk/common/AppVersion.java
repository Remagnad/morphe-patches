package com.samsung.android.rubin.sdk.common;

import dn.d;
import dn.e;
import gi.k;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public final class AppVersion implements Comparable<AppVersion> {
    private final int major;
    private final int minor;

    public AppVersion(int i6, int i10) {
        this.major = i6;
        this.minor = i10;
    }

    private final String getVersionName() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.major);
        sb2.append('.');
        sb2.append(this.minor);
        return sb2.toString();
    }

    public String toString() {
        return getVersionName();
    }

    @Override // java.lang.Comparable
    public int compareTo(AppVersion appVersion) {
        k.m(appVersion, "other");
        int i6 = this.major;
        int i10 = appVersion.major;
        return i6 - i10 != 0 ? i6 - i10 : this.minor - appVersion.minor;
    }

    public AppVersion(String str) {
        k.m(str, "versionName");
        Pattern patternCompile = Pattern.compile("(\\d+)\\.(\\d+)");
        k.l(patternCompile, "compile(pattern)");
        Matcher matcher = patternCompile.matcher(str);
        k.l(matcher, "nativePattern.matcher(input)");
        e eVar = !matcher.find(0) ? null : new e(matcher, str);
        List listA = eVar != null ? eVar.a() : null;
        if (listA != null) {
            d dVar = (d) listA;
            this.major = Integer.parseInt((String) dVar.get(1));
            this.minor = Integer.parseInt((String) dVar.get(2));
        } else {
            this.major = 0;
            this.minor = 0;
        }
    }
}
