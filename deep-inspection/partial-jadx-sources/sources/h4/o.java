package h4;

import a4.x;
import c4.t;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class o implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f12719a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g4.b f12720b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List f12721c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g4.a f12722d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g4.a f12723e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final g4.b f12724f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f12725g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f12726h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f12727i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f12728j;

    public o(String str, g4.b bVar, ArrayList arrayList, g4.a aVar, g4.a aVar2, g4.b bVar2, int i6, int i10, float f10, boolean z2) {
        this.f12719a = str;
        this.f12720b = bVar;
        this.f12721c = arrayList;
        this.f12722d = aVar;
        this.f12723e = aVar2;
        this.f12724f = bVar2;
        this.f12725g = i6;
        this.f12726h = i10;
        this.f12727i = f10;
        this.f12728j = z2;
    }

    @Override // h4.b
    public final c4.d a(x xVar, i4.b bVar) {
        return new t(xVar, bVar, this);
    }
}
