package androidx.picker.widget;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.widget.SeekBar;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.samsung.android.sdk.cover.ScoverState;

/* JADX INFO: loaded from: classes.dex */
class SeslOpacitySeekBar extends SeekBar {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public GradientDrawable f2488e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f2489h;

    public SeslOpacitySeekBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f2489h = new int[]{-1, TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR};
    }

    public final void a(int i6) {
        float[] fArr = new float[3];
        Color.colorToHSV(i6, fArr);
        int iAlpha = Color.alpha(i6);
        int iHSVToColor = Color.HSVToColor(0, fArr);
        int[] iArr = this.f2489h;
        iArr[0] = iHSVToColor;
        iArr[1] = Color.HSVToColor(ScoverState.TYPE_NFC_SMART_COVER, fArr);
        setProgress(iAlpha);
    }
}
