package h4;

import a4.x;
import c4.s;

/* JADX INFO: loaded from: classes.dex */
public final class n implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f12715a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12716b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g4.a f12717c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f12718d;

    public n(String str, int i6, g4.a aVar, boolean z2) {
        this.f12715a = str;
        this.f12716b = i6;
        this.f12717c = aVar;
        this.f12718d = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new s(xVar, bVar, this);
    }

    public final String toString() {
        return "ShapePath{name=" + this.f12715a + ", index=" + this.f12716b + '}';
    }
}
