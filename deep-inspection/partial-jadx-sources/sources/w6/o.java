package w6;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.Shader;

/* JADX INFO: loaded from: classes.dex */
public final class o extends t {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final q f24753c;

    public o(q qVar) {
        this.f24753c = qVar;
    }

    @Override // w6.t
    public final void a(Matrix matrix, v6.a aVar, int i6, Canvas canvas) {
        q qVar = this.f24753c;
        float f10 = qVar.f24762f;
        float f11 = qVar.f24763g;
        RectF rectF = new RectF(qVar.f24758b, qVar.f24759c, qVar.f24760d, qVar.f24761e);
        aVar.getClass();
        boolean z2 = f11 < 0.0f;
        Path path = aVar.f24230g;
        int[] iArr = v6.a.f24222k;
        if (z2) {
            iArr[0] = 0;
            iArr[1] = aVar.f24229f;
            iArr[2] = aVar.f24228e;
            iArr[3] = aVar.f24227d;
        } else {
            path.rewind();
            path.moveTo(rectF.centerX(), rectF.centerY());
            path.arcTo(rectF, f10, f11);
            path.close();
            float f12 = -i6;
            rectF.inset(f12, f12);
            iArr[0] = 0;
            iArr[1] = aVar.f24227d;
            iArr[2] = aVar.f24228e;
            iArr[3] = aVar.f24229f;
        }
        float fWidth = rectF.width() / 2.0f;
        if (fWidth <= 0.0f) {
            return;
        }
        float f13 = 1.0f - (i6 / fWidth);
        float[] fArr = v6.a.f24223l;
        fArr[1] = f13;
        fArr[2] = ((1.0f - f13) / 2.0f) + f13;
        RadialGradient radialGradient = new RadialGradient(rectF.centerX(), rectF.centerY(), fWidth, iArr, fArr, Shader.TileMode.CLAMP);
        Paint paint = aVar.f24225b;
        paint.setShader(radialGradient);
        canvas.save();
        canvas.concat(matrix);
        canvas.scale(1.0f, rectF.height() / rectF.width());
        if (!z2) {
            canvas.clipPath(path, Region.Op.DIFFERENCE);
            canvas.drawPath(path, aVar.f24231h);
        }
        canvas.drawArc(rectF, f10, f11, true, paint);
        canvas.restore();
    }
}
