package h4;

import a4.x;
import android.graphics.Path;

/* JADX INFO: loaded from: classes.dex */
public final class l implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f12706a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path.FillType f12707b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f12708c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g4.a f12709d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g4.a f12710e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f12711f;

    public l(String str, boolean z2, Path.FillType fillType, g4.a aVar, g4.a aVar2, boolean z3) {
        this.f12708c = str;
        this.f12706a = z2;
        this.f12707b = fillType;
        this.f12709d = aVar;
        this.f12710e = aVar2;
        this.f12711f = z3;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new c4.h(xVar, bVar, this);
    }

    public final String toString() {
        return "ShapeFill{color=, fillEnabled=" + this.f12706a + '}';
    }
}
