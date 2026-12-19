package i4;

import a4.x;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.RectF;
import h4.m;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class h extends b {
    public final c4.e C;
    public final c D;

    public h(x xVar, f fVar, c cVar) {
        super(xVar, fVar);
        this.D = cVar;
        c4.e eVar = new c4.e(xVar, this, new m("__container", fVar.f14033a, false));
        this.C = eVar;
        eVar.c(Collections.emptyList(), Collections.emptyList());
    }

    @Override // i4.b, c4.f
    public final void f(RectF rectF, Matrix matrix, boolean z2) {
        super.f(rectF, matrix, z2);
        this.C.f(rectF, this.f14021n, z2);
    }

    @Override // i4.b
    public final void k(Canvas canvas, Matrix matrix, int i6) {
        this.C.h(canvas, matrix, i6);
    }

    @Override // i4.b
    public final j4.c l() {
        j4.c cVar = this.f14023p.w;
        return cVar != null ? cVar : this.D.f14023p.w;
    }

    @Override // i4.b
    public final w8.h m() {
        w8.h hVar = this.f14023p.f14055x;
        return hVar != null ? hVar : this.D.f14023p.f14055x;
    }

    @Override // i4.b
    public final void q(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        this.C.d(eVar, i6, arrayList, eVar2);
    }
}
