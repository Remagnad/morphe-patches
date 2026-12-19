package androidx.appcompat.widget;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
public final class p3 extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f1218a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f1219b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1220c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f1221d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1222e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final RectF f1223f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1224g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final f3 f1225h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final o3 f1226i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ SeslProgressBar f1227j;

    public p3(SeslProgressBar seslProgressBar, boolean z2, ColorStateList colorStateList) {
        this.f1227j = seslProgressBar;
        Paint paint = new Paint();
        this.f1218a = paint;
        this.f1220c = ScoverState.TYPE_NFC_SMART_COVER;
        this.f1223f = new RectF();
        this.f1225h = new f3(this);
        this.f1226i = new o3(this);
        this.f1221d = z2;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeCap(Paint.Cap.ROUND);
        this.f1219b = colorStateList;
        int defaultColor = colorStateList.getDefaultColor();
        this.f1224g = defaultColor;
        paint.setColor(defaultColor);
        this.f1222e = 0;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Paint paint = this.f1218a;
        SeslProgressBar seslProgressBar = this.f1227j;
        paint.setStrokeWidth(seslProgressBar.f858i);
        int alpha = paint.getAlpha();
        int i6 = this.f1220c;
        paint.setAlpha(((i6 + (i6 >>> 7)) * alpha) >>> 8);
        paint.setAntiAlias(true);
        RectF rectF = this.f1223f;
        int i10 = seslProgressBar.f858i;
        int i11 = seslProgressBar.f859j;
        rectF.set((i10 / 2.0f) + i11, (i10 / 2.0f) + i11, (seslProgressBar.getWidth() - (seslProgressBar.f858i / 2.0f)) - seslProgressBar.f859j, (seslProgressBar.getWidth() - (seslProgressBar.f858i / 2.0f)) - seslProgressBar.f859j);
        int i12 = seslProgressBar.f874z;
        int i13 = seslProgressBar.f872x;
        int i14 = i12 - i13;
        float f10 = i14 > 0 ? (this.f1222e - i13) / i14 : 0.0f;
        canvas.save();
        if (this.f1221d) {
            canvas.drawArc(rectF, 270.0f, 360.0f, false, paint);
        } else {
            canvas.drawArc(rectF, 270.0f, f10 * 360.0f, false, paint);
        }
        canvas.restore();
        paint.setAlpha(alpha);
    }

    @Override // android.graphics.drawable.Drawable
    public final Drawable.ConstantState getConstantState() {
        return this.f1225h;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Paint paint = this.f1218a;
        if (paint.getXfermode() != null) {
            return -3;
        }
        int alpha = paint.getAlpha();
        if (alpha == 0) {
            return -2;
        }
        return alpha == 255 ? -1 : -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        boolean zOnStateChange = super.onStateChange(iArr);
        int colorForState = this.f1219b.getColorForState(iArr, this.f1224g);
        if (this.f1224g != colorForState) {
            this.f1224g = colorForState;
            this.f1218a.setColor(colorForState);
            invalidateSelf();
        }
        return zOnStateChange;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f1220c = i6;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f1218a.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        super.setTintList(colorStateList);
        if (colorStateList != null) {
            this.f1219b = colorStateList;
            int defaultColor = colorStateList.getDefaultColor();
            this.f1224g = defaultColor;
            this.f1218a.setColor(defaultColor);
            invalidateSelf();
        }
    }
}
