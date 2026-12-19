package g3;

import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11569e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11570h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f11571i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f11572j;

    public c(String str, int i6, int i10, String str2) {
        this.f11569e = i6;
        this.f11570h = i10;
        this.f11571i = str;
        this.f11572j = str2;
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        c cVar = (c) obj;
        k.m(cVar, "other");
        int i6 = this.f11569e - cVar.f11569e;
        return i6 == 0 ? this.f11570h - cVar.f11570h : i6;
    }
}
