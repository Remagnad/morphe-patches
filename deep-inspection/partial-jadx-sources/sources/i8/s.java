package i8;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.SemBlurInfo;
import android.view.View;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.transition.utils.TransitionUtils;
import com.sec.android.app.launcher.R;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class s extends View implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final BackgroundUtils f14187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14188h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f14189i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f14190j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f14191k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f14192l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f14193m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f14194n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f14195o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    @Inject
    public s(Context context, BackgroundUtils backgroundUtils, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
        gi.k.m(backgroundUtils, "backgroundUtils");
        this.f14187e = backgroundUtils;
        this.f14188h = "WallpaperBlurView";
        c();
    }

    public final void a(float f10, float f11) {
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        float fBoundToRange = companion.boundToRange(f10, 0.0f, 1.0f);
        float fBoundToRange2 = companion.boundToRange(f11, this.f14195o, 255.0f);
        if (Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            BackgroundUtils backgroundUtils = this.f14187e;
            if (!backgroundUtils.isReduceTransparencyEnabled()) {
                if (!(fBoundToRange == 0.0f)) {
                    int i6 = (int) (fBoundToRange * this.f14189i);
                    LogTagBuildersKt.info(this, "apply(): radius = " + i6 + ", maxY = " + fBoundToRange2);
                    SemBlurInfo.Builder builder = new SemBlurInfo.Builder(0);
                    if (!backgroundUtils.isCurveEffectNeeded()) {
                        builder.setRadius(i6).setBackgroundColor(0);
                        semSetBlurInfo(builder.build());
                        setVisibility(0);
                        return;
                    } else {
                        builder.setRadius(i6).setBackgroundColor(0).setColorCurve(this.f14190j, this.f14191k, this.f14192l, this.f14193m, this.f14194n, fBoundToRange2);
                        semSetBlurInfo(builder.build());
                        Drawable background = getBackground();
                        if (background != null) {
                            background.setAlpha((int) (f10 * 765.0f));
                        }
                        setVisibility(0);
                        return;
                    }
                }
            }
        }
        LogTagBuildersKt.info(this, "clear view");
        setVisibility(8);
        semSetBlurInfo(null);
    }

    public final SemBlurInfo.Builder b(float f10) {
        int iBoundToRange = (int) (TransitionUtils.Companion.boundToRange(f10, 0.0f, 1.0f) * this.f14189i);
        if (this.f14187e.isCurveEffectNeeded()) {
            SemBlurInfo.Builder colorCurve = new SemBlurInfo.Builder(1).setRadius(iBoundToRange).setColorCurve(this.f14190j, this.f14191k, this.f14192l, this.f14193m, this.f14194n, this.f14195o);
            gi.k.l(colorCurve, "{\n            SemBlurInf…xX, minY, maxY)\n        }");
            return colorCurve;
        }
        SemBlurInfo.Builder radius = new SemBlurInfo.Builder(1).setRadius(iBoundToRange);
        gi.k.l(radius, "{\n            SemBlurInf…tRadius(radius)\n        }");
        return radius;
    }

    public final void c() {
        this.f14189i = getResources().getInteger(R.integer.max_blur_radius);
        this.f14190j = getResources().getInteger(R.integer.wallpaper_view_blur_saturation);
        this.f14191k = getResources().getInteger(R.integer.wallpaper_view_blur_curve);
        this.f14192l = getResources().getInteger(R.integer.wallpaper_view_blur_min_x);
        this.f14193m = getResources().getInteger(R.integer.wallpaper_view_blur_max_x);
        this.f14194n = getResources().getInteger(R.integer.wallpaper_view_blur_min_y);
        this.f14195o = getResources().getInteger(R.integer.wallpaper_view_blur_max_y);
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f14188h;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " WBlurView - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
