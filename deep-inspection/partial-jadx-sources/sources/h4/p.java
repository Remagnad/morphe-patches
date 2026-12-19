package h4;

import a4.x;
import c4.u;

/* JADX INFO: loaded from: classes.dex */
public final class p implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12729a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g4.b f12730b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g4.b f12731c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g4.b f12732d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f12733e;

    public p(String str, int i6, g4.b bVar, g4.b bVar2, g4.b bVar3, boolean z2) {
        this.f12729a = i6;
        this.f12730b = bVar;
        this.f12731c = bVar2;
        this.f12732d = bVar3;
        this.f12733e = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new u(bVar, this);
    }

    public final String toString() {
        return "Trim Path: {start: " + this.f12730b + ", end: " + this.f12731c + ", offset: " + this.f12732d + "}";
    }
}
