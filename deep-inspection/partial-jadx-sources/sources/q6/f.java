package q6;

import android.animation.TypeEvaluator;
import android.graphics.Matrix;

/* JADX INFO: loaded from: classes.dex */
public final class f implements TypeEvaluator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float[] f20653a = new float[9];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float[] f20654b = new float[9];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Matrix f20655c = new Matrix();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ j f20656d;

    public f(j jVar) {
        this.f20656d = jVar;
    }

    @Override // android.animation.TypeEvaluator
    public final Object evaluate(float f10, Object obj, Object obj2) {
        this.f20656d.f20688p = f10;
        float[] fArr = this.f20653a;
        ((Matrix) obj).getValues(fArr);
        float[] fArr2 = this.f20654b;
        ((Matrix) obj2).getValues(fArr2);
        for (int i6 = 0; i6 < 9; i6++) {
            float f11 = fArr2[i6];
            float f12 = fArr[i6];
            fArr2[i6] = com.honeyspace.ui.common.parser.a.c(f11, f12, f10, f12);
        }
        Matrix matrix = this.f20655c;
        matrix.setValues(fArr2);
        return matrix;
    }
}
