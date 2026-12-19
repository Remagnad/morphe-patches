package p3;

import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;
import android.util.TypedValue;
import android.view.animation.Animation;
import android.widget.ImageView;
import java.util.WeakHashMap;
import y0.k0;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends ImageView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Animation.AnimationListener f19594e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19595h;

    public a(Context context) {
        super(context);
        float f10 = getContext().getResources().getDisplayMetrics().density;
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(o3.a.f18543a);
        Resources resources = getContext().getResources();
        TypedValue typedValue = new TypedValue();
        boolean z2 = true;
        if (context.getTheme().resolveAttribute(R.attr.isLightTheme, typedValue, true) && typedValue.data == 0) {
            z2 = false;
        }
        this.f19595h = typedArrayObtainStyledAttributes.getColor(0, resources.getColor(z2 ? com.sec.android.app.launcher.R.color.sesl_swipe_refresh_background_light : com.sec.android.app.launcher.R.color.sesl_swipe_refresh_background_dark, null));
        typedArrayObtainStyledAttributes.recycle();
        ShapeDrawable shapeDrawable = new ShapeDrawable(new OvalShape());
        WeakHashMap weakHashMap = y0.f25901a;
        q0.s(this, f10 * 8.0f);
        shapeDrawable.getPaint().setColor(this.f19595h);
        k0.q(this, shapeDrawable);
    }

    @Override // android.view.View
    public final void onAnimationEnd() {
        super.onAnimationEnd();
        Animation.AnimationListener animationListener = this.f19594e;
        if (animationListener != null) {
            animationListener.onAnimationEnd(getAnimation());
        }
    }

    @Override // android.view.View
    public final void onAnimationStart() {
        super.onAnimationStart();
        Animation.AnimationListener animationListener = this.f19594e;
        if (animationListener != null) {
            animationListener.onAnimationStart(getAnimation());
        }
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void setBackgroundColor(int i6) {
        if (getBackground() instanceof ShapeDrawable) {
            ((ShapeDrawable) getBackground()).getPaint().setColor(i6);
            this.f19595h = i6;
        }
    }
}
