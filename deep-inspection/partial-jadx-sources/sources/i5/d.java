package i5;

import a4.v;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class d extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v f14078a = new v(1, this);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f14079b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Rect f14080c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Matrix f14081d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ValueAnimator f14082e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public c f14083f;

    public d() {
        Paint paint = new Paint();
        this.f14079b = paint;
        this.f14080c = new Rect();
        this.f14081d = new Matrix();
        paint.setAntiAlias(true);
    }

    public final void a() {
        c cVar;
        ValueAnimator valueAnimator = this.f14082e;
        if (valueAnimator == null || valueAnimator.isStarted() || (cVar = this.f14083f) == null || !cVar.f14072o || getCallback() == null) {
            return;
        }
        this.f14082e.start();
    }

    public final void b() {
        c cVar;
        Shader radialGradient;
        Rect bounds = getBounds();
        int iWidth = bounds.width();
        int iHeight = bounds.height();
        if (iWidth == 0 || iHeight == 0 || (cVar = this.f14083f) == null) {
            return;
        }
        int iRound = cVar.f14064g;
        if (iRound <= 0) {
            iRound = Math.round(cVar.f14066i * iWidth);
        }
        c cVar2 = this.f14083f;
        int iRound2 = cVar2.f14065h;
        if (iRound2 <= 0) {
            iRound2 = Math.round(cVar2.f14067j * iHeight);
        }
        c cVar3 = this.f14083f;
        boolean z2 = true;
        if (cVar3.f14063f != 1) {
            int i6 = cVar3.f14060c;
            if (i6 != 1 && i6 != 3) {
                z2 = false;
            }
            if (z2) {
                iRound = 0;
            }
            if (!z2) {
                iRound2 = 0;
            }
            c cVar4 = this.f14083f;
            radialGradient = new LinearGradient(0.0f, 0.0f, iRound, iRound2, cVar4.f14059b, cVar4.f14058a, Shader.TileMode.CLAMP);
        } else {
            float f10 = iRound2 / 2.0f;
            float fMax = (float) (((double) Math.max(iRound, iRound2)) / Math.sqrt(2.0d));
            c cVar5 = this.f14083f;
            radialGradient = new RadialGradient(iRound / 2.0f, f10, fMax, cVar5.f14059b, cVar5.f14058a, Shader.TileMode.CLAMP);
        }
        this.f14079b.setShader(radialGradient);
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        float fC;
        float fC2;
        if (this.f14083f != null) {
            Paint paint = this.f14079b;
            if (paint.getShader() == null) {
                return;
            }
            float fTan = (float) Math.tan(Math.toRadians(this.f14083f.f14070m));
            Rect rect = this.f14080c;
            float fWidth = (rect.width() * fTan) + rect.height();
            float fHeight = (fTan * rect.height()) + rect.width();
            ValueAnimator valueAnimator = this.f14082e;
            float f10 = 0.0f;
            float animatedFraction = valueAnimator != null ? valueAnimator.getAnimatedFraction() : 0.0f;
            int i6 = this.f14083f.f14060c;
            if (i6 != 1) {
                if (i6 == 2) {
                    fC2 = com.honeyspace.ui.common.parser.a.c(-fHeight, fHeight, animatedFraction, fHeight);
                } else if (i6 != 3) {
                    float f11 = -fHeight;
                    fC2 = com.honeyspace.ui.common.parser.a.c(fHeight, f11, animatedFraction, f11);
                } else {
                    fC = com.honeyspace.ui.common.parser.a.c(-fWidth, fWidth, animatedFraction, fWidth);
                }
                f10 = fC2;
                fC = 0.0f;
            } else {
                float f12 = -fWidth;
                fC = com.honeyspace.ui.common.parser.a.c(fWidth, f12, animatedFraction, f12);
            }
            Matrix matrix = this.f14081d;
            matrix.reset();
            matrix.setRotate(this.f14083f.f14070m, rect.width() / 2.0f, rect.height() / 2.0f);
            matrix.postTranslate(f10, fC);
            paint.getShader().setLocalMatrix(matrix);
            canvas.drawRect(rect, paint);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        c cVar = this.f14083f;
        return (cVar == null || !(cVar.f14071n || cVar.f14073p)) ? -1 : -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.f14080c.set(0, 0, rect.width(), rect.height());
        b();
        a();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
    }
}
