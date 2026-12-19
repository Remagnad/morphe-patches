package h4;

import a4.x;

/* JADX INFO: loaded from: classes.dex */
public final class a implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f12651a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g4.e f12652b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g4.a f12653c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f12654d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f12655e;

    public a(String str, g4.e eVar, g4.a aVar, boolean z2, boolean z3) {
        this.f12651a = str;
        this.f12652b = eVar;
        this.f12653c = aVar;
        this.f12654d = z2;
        this.f12655e = z3;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new c4.g(xVar, bVar, this);
    }
}
