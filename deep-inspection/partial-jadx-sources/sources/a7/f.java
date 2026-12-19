package a7;

import android.graphics.Canvas;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
public final class f extends w6.h {
    public final RectF D;

    public f(w6.k kVar) {
        super(kVar == null ? new w6.k() : kVar);
        this.D = new RectF();
    }

    @Override // w6.h
    public final void g(Canvas canvas) {
        RectF rectF = this.D;
        if (rectF.isEmpty()) {
            super.g(canvas);
            return;
        }
        canvas.save();
        canvas.clipOutRect(rectF);
        super.g(canvas);
        canvas.restore();
    }

    public final void o(float f10, float f11, float f12, float f13) {
        RectF rectF = this.D;
        if (f10 == rectF.left && f11 == rectF.top && f12 == rectF.right && f13 == rectF.bottom) {
            return;
        }
        rectF.set(f10, f11, f12, f13);
        invalidateSelf();
    }
}
