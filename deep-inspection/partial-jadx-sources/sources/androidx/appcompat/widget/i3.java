package androidx.appcompat.widget;

import android.animation.ValueAnimator;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.view.animation.LinearInterpolator;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class i3 extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Paint f1070a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Paint f1071b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f1072c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1073d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1074e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ValueAnimator f1075f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ValueAnimator f1076g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1077h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1078i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f1079j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1080k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ j3 f1081l;

    public i3(j3 j3Var, int i6, ColorStateList colorStateList, boolean z2) {
        this.f1081l = j3Var;
        Paint paint = new Paint(1);
        this.f1070a = paint;
        Paint paint2 = new Paint(1);
        this.f1071b = paint2;
        this.f1077h = false;
        this.f1078i = ScoverState.TYPE_NFC_SMART_COVER;
        this.f1079j = false;
        this.f1074e = i6;
        this.f1073d = i6;
        this.f1072c = colorStateList;
        this.f1080k = colorStateList.getDefaultColor();
        paint.setStyle(Paint.Style.STROKE);
        paint2.setStyle(Paint.Style.FILL);
        paint.setColor(this.f1080k);
        paint.setStrokeWidth(j3Var.getContext().getResources().getDimension(R.dimen.sesl_seekbar_thumb_stroke));
        paint2.setColor(j3Var.getContext().getResources().getColor(R.color.sesl_thumb_control_fill_color_activated));
        this.f1079j = z2;
        float f10 = i6;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f10, 0.0f);
        this.f1075f = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(100L);
        this.f1075f.setInterpolator(new LinearInterpolator());
        this.f1075f.addUpdateListener(new h3(this, 0));
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(0.0f, f10);
        this.f1076g = valueAnimatorOfFloat2;
        valueAnimatorOfFloat2.setDuration(300L);
        this.f1076g.setInterpolator(e.a.f9126c);
        this.f1076g.addUpdateListener(new h3(this, 1));
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Paint paint = this.f1070a;
        int alpha = paint.getAlpha();
        int i6 = this.f1078i;
        paint.setAlpha(((i6 + (i6 >>> 7)) * alpha) >>> 8);
        Paint paint2 = this.f1071b;
        int i10 = this.f1078i;
        paint2.setAlpha(((i10 + (i10 >>> 7)) * alpha) >>> 8);
        canvas.save();
        boolean z2 = this.f1079j;
        j3 j3Var = this.f1081l;
        if (z2) {
            float width = ((j3Var.getWidth() - j3Var.getPaddingLeft()) - j3Var.getPaddingRight()) / 2.0f;
            canvas.drawCircle(width, j3Var.D0 - j3Var.getPaddingLeft(), this.f1074e, paint2);
            canvas.drawCircle(width, j3Var.D0 - j3Var.getPaddingLeft(), this.f1074e, paint);
        } else {
            canvas.drawCircle(j3Var.D0, j3Var.getHeight() / 2.0f, this.f1074e, paint2);
            canvas.drawCircle(j3Var.D0, j3Var.getHeight() / 2.0f, this.f1074e, paint);
        }
        canvas.restore();
        paint.setAlpha(alpha);
        paint2.setAlpha(alpha);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return this.f1073d * 2;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return this.f1073d * 2;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        Paint paint = this.f1070a;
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
        int colorForState = this.f1072c.getColorForState(iArr, this.f1080k);
        if (this.f1080k != colorForState) {
            this.f1080k = colorForState;
            this.f1070a.setColor(colorForState);
            invalidateSelf();
        }
        boolean z2 = false;
        boolean z3 = false;
        boolean z9 = false;
        for (int i6 : iArr) {
            if (i6 == 16842910) {
                z3 = true;
            } else if (i6 == 16842919) {
                z9 = true;
            }
        }
        if (z3 && z9) {
            z2 = true;
        }
        if (this.f1077h != z2) {
            if (z2) {
                if (!this.f1075f.isRunning()) {
                    if (this.f1076g.isRunning()) {
                        this.f1076g.cancel();
                    }
                    this.f1075f.start();
                }
            } else if (!this.f1076g.isRunning()) {
                if (this.f1075f.isRunning()) {
                    this.f1075f.cancel();
                }
                this.f1076g.start();
            }
            this.f1077h = z2;
        }
        return zOnStateChange;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f1078i = i6;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f1070a.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        super.setTintList(colorStateList);
        if (colorStateList != null) {
            this.f1072c = colorStateList;
            int colorForState = colorStateList.getColorForState(this.f1081l.getDrawableState(), this.f1080k);
            this.f1080k = colorForState;
            this.f1070a.setColor(colorForState);
            invalidateSelf();
        }
    }
}
