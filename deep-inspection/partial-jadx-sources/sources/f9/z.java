package f9;

import java.util.LinkedHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10805a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10806b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashMap f10807c = new LinkedHashMap();

    public z(String str, String str2) {
        this.f10805a = str;
        this.f10806b = str2;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("kwd: " + this.f10805a + ", url: " + this.f10806b);
        LinkedHashMap linkedHashMap = this.f10807c;
        if (linkedHashMap != null) {
            for (String str : linkedHashMap.keySet()) {
                sb2.append(" ");
                sb2.append(str);
                sb2.append(": ");
                sb2.append((String) linkedHashMap.get(str));
            }
        }
        String string = sb2.toString();
        gi.k.l(string, "s.toString()");
        return string;
    }
}
