package p3;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.animation.LinearInterpolator;
import android.view.animation.PathInterpolator;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class f extends Drawable implements Animatable {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final LinearInterpolator f19615m = new LinearInterpolator();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final PathInterpolator f19616n;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e f19617e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f19618h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f19619i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ValueAnimator f19620j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ValueAnimator f19621k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Drawable f19622l;

    static {
        new o1.b();
        f19616n = new PathInterpolator(0.17f, 0.17f, 0.4f, 1.0f);
    }

    public f(Context context) {
        context.getClass();
        Resources resources = context.getResources();
        e eVar = new e();
        this.f19617e = eVar;
        TypedValue typedValue = new TypedValue();
        int i6 = 1;
        context.getTheme().resolveAttribute(R.attr.swipeRefreshLayoutTheme, typedValue, true);
        int i10 = typedValue.resourceId;
        ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, i10 == 0 ? R.style.SwipeRefreshLayoutThemeOverlay : i10);
        TypedArray typedArrayObtainStyledAttributes = contextThemeWrapper.obtainStyledAttributes((AttributeSet) null, o3.a.f18544b);
        eVar.f19609f = new int[]{typedArrayObtainStyledAttributes.getColor(0, context.getResources().getColor(R.color.sesl_swipe_refresh_color1)), typedArrayObtainStyledAttributes.getColor(1, context.getResources().getColor(R.color.sesl_swipe_refresh_color2))};
        Drawable drawable = contextThemeWrapper.getResources().getDrawable(R.drawable.sesl_swipe_refresh_animated, contextThemeWrapper.getTheme());
        this.f19622l = drawable;
        this.f19619i = resources.getDisplayMetrics().density;
        drawable.setAlpha(0);
        eVar.f19607d = drawable;
        ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(0, 90);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 10.0f);
        valueAnimatorOfFloat.addUpdateListener(new b(this, eVar, 0));
        valueAnimatorOfInt.addUpdateListener(new b(this, eVar, 1));
        valueAnimatorOfInt.addListener(new c(this, eVar, 0));
        valueAnimatorOfFloat.setInterpolator(f19616n);
        valueAnimatorOfFloat.setDuration(200L);
        valueAnimatorOfInt.setInterpolator(f19615m);
        valueAnimatorOfInt.setDuration(200L);
        valueAnimatorOfFloat.addListener(new c(this, eVar, i6));
        this.f19620j = valueAnimatorOfFloat;
        this.f19621k = valueAnimatorOfInt;
    }

    public final void a(float f10) {
        e eVar = this.f19617e;
        if (f10 != 0.0f) {
            float f11 = this.f19619i;
            float fMin = Math.min(f10 * 11.0f * f11, f11 * 11.0f);
            if (fMin != eVar.f19610g) {
                eVar.f19610g = fMin;
            }
        } else if (0.0f != eVar.f19610g) {
            eVar.f19610g = 0.0f;
        }
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        Rect bounds = getBounds();
        canvas.save();
        canvas.rotate(this.f19618h, bounds.exactCenterX(), bounds.exactCenterY());
        e eVar = this.f19617e;
        eVar.getClass();
        RectF rectF = new RectF();
        float f10 = eVar.f19611h;
        rectF.set(bounds.centerX() - f10, bounds.centerY() - f10, bounds.centerX() + f10, bounds.centerY() + f10);
        Paint paint = eVar.f19604a;
        paint.setColor(eVar.f19609f[0]);
        Paint paint2 = eVar.f19605b;
        paint2.setColor(eVar.f19609f[1]);
        paint.setAlpha(eVar.f19613j);
        paint2.setAlpha(eVar.f19613j);
        float f11 = f10 - eVar.f19610g;
        canvas.rotate(eVar.f19606c, rectF.centerX(), rectF.centerY());
        if (eVar.f19610g != 0.0f) {
            canvas.drawCircle(rectF.centerX(), rectF.centerY() + eVar.f19608e, eVar.f19612i, paint2);
            canvas.drawCircle(rectF.centerX() - eVar.f19608e, rectF.centerY(), eVar.f19612i, paint2);
            canvas.drawCircle(rectF.centerX() + eVar.f19608e, rectF.centerY(), eVar.f19612i, paint2);
        }
        canvas.drawCircle(rectF.centerX(), rectF.centerY() - eVar.f19608e, f11, paint);
        if (eVar.f19614k) {
            eVar.f19607d.setBounds((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
            eVar.f19607d.draw(canvas);
        }
        canvas.restore();
    }

    @Override // android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f19617e.f19613j;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Animatable
    public final boolean isRunning() {
        return this.f19620j.isRunning() || ((AnimatedVectorDrawable) this.f19622l).isRunning();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        this.f19617e.f19613j = i6;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.f19617e.f19604a.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Animatable
    public final void start() {
        this.f19620j.cancel();
        this.f19621k.cancel();
        this.f19620j.start();
        this.f19621k.start();
    }

    @Override // android.graphics.drawable.Animatable
    public final void stop() {
        Drawable drawable = this.f19622l;
        AnimatedVectorDrawable animatedVectorDrawable = (AnimatedVectorDrawable) drawable;
        animatedVectorDrawable.stop();
        animatedVectorDrawable.clearAnimationCallbacks();
        drawable.setAlpha(0);
        e eVar = this.f19617e;
        eVar.f19608e = 0.0f;
        eVar.f19614k = false;
        this.f19620j.cancel();
        this.f19621k.cancel();
        this.f19618h = 0.0f;
        invalidateSelf();
    }
}
