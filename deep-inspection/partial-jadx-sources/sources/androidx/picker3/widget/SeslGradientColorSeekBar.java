package androidx.picker3.widget;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.widget.SeekBar;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
class SeslGradientColorSeekBar extends SeekBar {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GradientDrawable f2885e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f2886h;

    public SeslGradientColorSeekBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f2886h = new int[]{TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR, -1};
        context.getResources();
        this.f2885e = (GradientDrawable) getContext().getDrawable(R.drawable.sesl_color_picker_gradient_seekbar_drawable);
    }

    public final void a(int i6) {
        float[] fArr = {0.0f, 0.0f, 1.0f};
        Color.colorToHSV(i6, fArr);
        float f10 = fArr[2];
        this.f2886h[1] = Color.HSVToColor(fArr);
        setProgress(Math.round(f10 * getMax()));
    }
}
