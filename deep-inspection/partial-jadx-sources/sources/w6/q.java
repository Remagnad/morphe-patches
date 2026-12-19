package w6;

import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
public final class q extends s {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final RectF f24757h = new RectF();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f24758b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f24759c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f24760d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f24761e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f24762f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f24763g;

    public q(float f10, float f11, float f12, float f13) {
        this.f24758b = f10;
        this.f24759c = f11;
        this.f24760d = f12;
        this.f24761e = f13;
    }

    @Override // w6.s
    public final void a(Matrix matrix, Path path) {
        Matrix matrix2 = this.f24766a;
        matrix.invert(matrix2);
        path.transform(matrix2);
        RectF rectF = f24757h;
        rectF.set(this.f24758b, this.f24759c, this.f24760d, this.f24761e);
        path.arcTo(rectF, this.f24762f, this.f24763g, false);
        path.transform(matrix);
    }
}
