package w6;

import android.graphics.Matrix;
import android.graphics.Path;

/* JADX INFO: loaded from: classes.dex */
public final class r extends s {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f24764b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f24765c;

    @Override // w6.s
    public final void a(Matrix matrix, Path path) {
        Matrix matrix2 = this.f24766a;
        matrix.invert(matrix2);
        path.transform(matrix2);
        path.lineTo(this.f24764b, this.f24765c);
        path.transform(matrix);
    }
}
