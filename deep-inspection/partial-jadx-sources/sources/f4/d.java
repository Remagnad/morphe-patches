package f4;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List f10321a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final char f10322b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final double f10323c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10324d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f10325e;

    public d(ArrayList arrayList, char c3, double d3, String str, String str2) {
        this.f10321a = arrayList;
        this.f10322b = c3;
        this.f10323c = d3;
        this.f10324d = str;
        this.f10325e = str2;
    }

    public static int a(char c3, String str, String str2) {
        return str2.hashCode() + i4.e.f(str, (c3 + 0) * 31, 31);
    }

    public final int hashCode() {
        return a(this.f10322b, this.f10325e, this.f10324d);
    }
}
