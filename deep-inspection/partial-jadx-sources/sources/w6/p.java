package w6;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;

/* JADX INFO: loaded from: classes.dex */
public final class p extends t {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r f24754c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f24755d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f24756e;

    public p(r rVar, float f10, float f11) {
        this.f24754c = rVar;
        this.f24755d = f10;
        this.f24756e = f11;
    }

    @Override // w6.t
    public final void a(Matrix matrix, v6.a aVar, int i6, Canvas canvas) {
        r rVar = this.f24754c;
        float f10 = rVar.f24765c;
        float f11 = this.f24756e;
        float f12 = rVar.f24764b;
        float f13 = this.f24755d;
        RectF rectF = new RectF(0.0f, 0.0f, (float) Math.hypot(f10 - f11, f12 - f13), 0.0f);
        Matrix matrix2 = this.f24768a;
        matrix2.set(matrix);
        matrix2.preTranslate(f13, f11);
        matrix2.preRotate(b());
        aVar.getClass();
        rectF.bottom += i6;
        rectF.offset(0.0f, -i6);
        int[] iArr = v6.a.f24220i;
        iArr[0] = aVar.f24229f;
        iArr[1] = aVar.f24228e;
        iArr[2] = aVar.f24227d;
        Paint paint = aVar.f24226c;
        float f14 = rectF.left;
        paint.setShader(new LinearGradient(f14, rectF.top, f14, rectF.bottom, iArr, v6.a.f24221j, Shader.TileMode.CLAMP));
        canvas.save();
        canvas.concat(matrix2);
        canvas.drawRect(rectF, paint);
        canvas.restore();
    }

    public final float b() {
        r rVar = this.f24754c;
        return (float) Math.toDegrees(Math.atan((rVar.f24765c - this.f24756e) / (rVar.f24764b - this.f24755d)));
    }
}
