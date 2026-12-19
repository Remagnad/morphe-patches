package tn;

import com.honeyspace.sdk.source.entity.PairAppsItem;

/* JADX INFO: loaded from: classes2.dex */
public final class c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final xn.i f23353d = xn.i.d(PairAppsItem.DELIMITER_USER_ID);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final xn.i f23354e = xn.i.d(":status");

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final xn.i f23355f = xn.i.d(":method");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final xn.i f23356g = xn.i.d(":path");

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final xn.i f23357h = xn.i.d(":scheme");

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final xn.i f23358i = xn.i.d(":authority");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final xn.i f23359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final xn.i f23360b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23361c;

    public c(String str, String str2) {
        this(xn.i.d(str), xn.i.d(str2));
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f23359a.equals(cVar.f23359a) && this.f23360b.equals(cVar.f23360b);
    }

    public final int hashCode() {
        return this.f23360b.hashCode() + ((this.f23359a.hashCode() + 527) * 31);
    }

    public final String toString() {
        return on.c.k("%s: %s", this.f23359a.m(), this.f23360b.m());
    }

    public c(xn.i iVar, String str) {
        this(iVar, xn.i.d(str));
    }

    public c(xn.i iVar, xn.i iVar2) {
        this.f23359a = iVar;
        this.f23360b = iVar2;
        this.f23361c = iVar2.j() + iVar.j() + 32;
    }
}
