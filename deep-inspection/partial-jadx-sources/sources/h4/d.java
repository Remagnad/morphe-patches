package h4;

import a4.x;
import android.graphics.Path;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12658a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Path.FillType f12659b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g4.a f12660c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g4.a f12661d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g4.a f12662e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final g4.a f12663f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f12664g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f12665h;

    public d(String str, int i6, Path.FillType fillType, g4.a aVar, g4.a aVar2, g4.a aVar3, g4.a aVar4, boolean z2) {
        this.f12658a = i6;
        this.f12659b = fillType;
        this.f12660c = aVar;
        this.f12661d = aVar2;
        this.f12662e = aVar3;
        this.f12663f = aVar4;
        this.f12664g = str;
        this.f12665h = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new c4.i(xVar, bVar, this);
    }
}
