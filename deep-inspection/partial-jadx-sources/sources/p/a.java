package p;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f19562a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final RectF f19564c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f19565d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f19566e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f19569h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PorterDuffColorFilter f19570i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f19571j;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f19567f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f19568g = true;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PorterDuff.Mode f19572k = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f19563b = new Paint(5);

    public a(float f10, ColorStateList colorStateList) {
        this.f19562a = f10;
        b(colorStateList);
        this.f19564c = new RectF();
        this.f19565d = new Rect();
    }

    public final PorterDuffColorFilter a(ColorStateList colorStateList, PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    public final void b(ColorStateList colorStateList) {
        if (colorStateList == null) {
            colorStateList = ColorStateList.valueOf(0);
        }
        this.f19569h = colorStateList;
        this.f19563b.setColor(colorStateList.getColorForState(getState(), this.f19569h.getDefaultColor()));
    }

    public final void c(Rect rect) {
        if (rect == null) {
            rect = getBounds();
        }
        RectF rectF = this.f19564c;
        rectF.set(rect.left, rect.top, rect.right, rect.bottom);
        Rect rect2 = this.f19565d;
        rect2.set(rect);
        if (this.f19567f) {
            float fA = b.a(this.f19566e, this.f19562a, this.f19568g);
            float f10 = this.f19566e;
            float f11 = this.f19562a;
            if (this.f19568g) {
                f10 = (float) (((1.0d - b.f19573a) * ((double) f11)) + ((double) f10));
            }
            rect2.inset((int) Math.ceil(f10), (int) Math.ceil(fA));
            rectF.set(rect2);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        boolean z2;
        Paint paint = this.f19563b;
        if (this.f19570i == null || paint.getColorFilter() != null) {
            z2 = false;
        } else {
            paint.setColorFilter(this.f19570i);
            z2 = true;
        }
        RectF rectF = this.f19564c;
        float f10 = this.f19562a;
        canvas.drawRoundRect(rectF, f10, f10, paint);
        if (z2) {
            paint.setColorFilter(null);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void getOutline(Outline outline) {
        outline.setRoundRect(this.f19565d, this.f19562a);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean isStateful() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2 = this.f19571j;
        return (colorStateList2 != null && colorStateList2.isStateful()) || ((colorStateList = this.f19569h) != null && colorStateList.isStateful()) || super.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    public final void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        c(rect);
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onStateChange(int[] iArr) {
        PorterDuff.Mode mode;
        ColorStateList colorStateList = this.f19569h;
        int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
        Paint paint = this.f19563b;
        boolean z2 = colorForState != paint.getColor();
        if (z2) {
            paint.setColor(colorForState);
        }
        ColorStateList colorStateList2 = this.f19571j;
        if (colorStateList2 == null || (mode = this.f19572k) == null) {
            return z2;
        }
        this.f19570i = a(colorStateList2, mode);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f19563b.setAlpha(i6);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f19563b.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        this.f19571j = colorStateList;
        this.f19570i = a(colorStateList, this.f19572k);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        this.f19572k = mode;
        this.f19570i = a(this.f19571j, mode);
        invalidateSelf();
    }
}
