package dn;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Pattern f9114e;

    public f(String str) {
        gi.k.m(str, "pattern");
        Pattern patternCompile = Pattern.compile(str);
        gi.k.l(patternCompile, "compile(pattern)");
        this.f9114e = patternCompile;
    }

    public final List a(String str) {
        gi.k.m(str, "input");
        int iEnd = 0;
        n.B0(0);
        Matcher matcher = this.f9114e.matcher(str);
        if (!matcher.find()) {
            return uh.a.O(str.toString());
        }
        ArrayList arrayList = new ArrayList(10);
        do {
            arrayList.add(str.subSequence(iEnd, matcher.start()).toString());
            iEnd = matcher.end();
        } while (matcher.find());
        arrayList.add(str.subSequence(iEnd, str.length()).toString());
        return arrayList;
    }

    public final String toString() {
        String string = this.f9114e.toString();
        gi.k.l(string, "nativePattern.toString()");
        return string;
    }
}
