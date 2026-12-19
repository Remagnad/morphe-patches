package g3;

import dn.n;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f11557a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f11558b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f11559c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11560d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11561e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11562f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11563g;

    public a(String str, String str2, boolean z2, int i6, String str3, int i10) {
        this.f11557a = str;
        this.f11558b = str2;
        this.f11559c = z2;
        this.f11560d = i6;
        this.f11561e = str3;
        this.f11562f = i10;
        Locale locale = Locale.US;
        k.l(locale, "US");
        String upperCase = str2.toUpperCase(locale);
        k.l(upperCase, "this as java.lang.String).toUpperCase(locale)");
        this.f11563g = n.h0(upperCase, "INT", false) ? 3 : (n.h0(upperCase, "CHAR", false) || n.h0(upperCase, "CLOB", false) || n.h0(upperCase, "TEXT", false)) ? 2 : n.h0(upperCase, "BLOB", false) ? 5 : (n.h0(upperCase, "REAL", false) || n.h0(upperCase, "FLOA", false) || n.h0(upperCase, "DOUB", false)) ? 4 : 1;
    }

    /* JADX WARN: Code restructure failed: missing block: B:37:0x0057, code lost:
    
        r1 = true;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        if (this.f11560d != aVar.f11560d) {
            return false;
        }
        if (!k.d(this.f11557a, aVar.f11557a) || this.f11559c != aVar.f11559c) {
            return false;
        }
        int i6 = aVar.f11562f;
        String str = aVar.f11561e;
        String str2 = this.f11561e;
        int i10 = this.f11562f;
        if (i10 == 1 && i6 == 2 && str2 != null && !e2.b.c(str2, str)) {
            return false;
        }
        if (i10 == 2 && i6 == 1 && str != null && !e2.b.c(str, str2)) {
            return false;
        }
        if (i10 != 0 && i10 == i6) {
            boolean z2 = str2 != null ? false : false;
            if (z2) {
                return false;
            }
        }
        return this.f11563g == aVar.f11563g;
    }

    public final int hashCode() {
        return (((((this.f11557a.hashCode() * 31) + this.f11563g) * 31) + (this.f11559c ? 1231 : 1237)) * 31) + this.f11560d;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Column{name='");
        sb2.append(this.f11557a);
        sb2.append("', type='");
        sb2.append(this.f11558b);
        sb2.append("', affinity='");
        sb2.append(this.f11563g);
        sb2.append("', notNull=");
        sb2.append(this.f11559c);
        sb2.append(", primaryKeyPosition=");
        sb2.append(this.f11560d);
        sb2.append(", defaultValue='");
        String str = this.f11561e;
        if (str == null) {
            str = "undefined";
        }
        return com.honeyspace.ui.common.parser.a.m(sb2, str, "'}");
    }
}
