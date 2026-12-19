package h4;

import a4.x;
import c4.q;

/* JADX INFO: loaded from: classes.dex */
public final class i implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12696a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f12697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g4.b f12698c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f12699d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g4.e f12700e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f12701f;

    public i(String str, g4.b bVar, g4.b bVar2, g4.d dVar, boolean z2) {
        this.f12697b = str;
        this.f12698c = bVar;
        this.f12700e = bVar2;
        this.f12701f = dVar;
        this.f12699d = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        switch (this.f12696a) {
            case 0:
                return new c4.p(xVar, bVar, this);
            default:
                return new q(xVar, bVar, this);
        }
    }

    public final String toString() {
        switch (this.f12696a) {
            case 0:
                return "RectangleShape{position=" + this.f12700e + ", size=" + ((g4.e) this.f12701f) + '}';
            default:
                return super.toString();
        }
    }

    public i(String str, g4.e eVar, g4.a aVar, g4.b bVar, boolean z2) {
        this.f12697b = str;
        this.f12700e = eVar;
        this.f12701f = aVar;
        this.f12698c = bVar;
        this.f12699d = z2;
    }
}
