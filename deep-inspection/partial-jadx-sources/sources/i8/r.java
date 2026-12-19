package i8;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.util.Log;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyBackground;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class r extends View implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final BackgroundUtils f14181e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14182h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f14183i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f14184j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f14185k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f14186l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(Context context, BackgroundUtils backgroundUtils) {
        super(context, null);
        gi.k.m(context, "context");
        this.f14181e = backgroundUtils;
        this.f14182h = "ScrimView";
        this.f14183i = new HashMap();
        this.f14184j = 1.0f;
    }

    private final int getCalculatedEndScrim() {
        return GraphicsUtils.INSTANCE.getColorAlphaBound(this.f14185k, tm.a.m0(this.f14184j * ScoverState.TYPE_NFC_SMART_COVER));
    }

    public final boolean a() {
        return this.f14186l != getCalculatedEndScrim();
    }

    public final void b() {
        this.f14186l = getCalculatedEndScrim();
        String tag = getTag();
        String str = String.format("%.3f", Arrays.copyOf(new Object[]{Float.valueOf(this.f14184j)}, 1));
        gi.k.l(str, "format(format, *args)");
        Log.i(tag, "setCurrentFlatColor alphaProgress = " + str + ", currentFlatColor = " + Integer.toHexString(this.f14186l));
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f14182h;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        b();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        super.onDraw(canvas);
        canvas.drawColor(this.f14186l);
    }

    public final void setAlphaProgress(float f10) {
        if (!(this.f14184j == f10) || a()) {
            this.f14184j = f10;
            b();
            invalidate();
        }
    }

    public final void setEndColor(HoneyBackground honeyBackground) {
        gi.k.m(honeyBackground, "honeyBackground");
        BackgroundUtils backgroundUtils = this.f14181e;
        if (backgroundUtils.useHomeUpDimFactor() && honeyBackground.supportHomeUpDim()) {
            this.f14185k = honeyBackground.getDimColor(backgroundUtils);
            return;
        }
        int dimColorResourceId = honeyBackground.getDimColorResourceId(backgroundUtils);
        HashMap map = this.f14183i;
        if (!map.containsKey(Integer.valueOf(dimColorResourceId))) {
            this.f14185k = getContext().getResources().getColor(dimColorResourceId, null);
            map.put(Integer.valueOf(dimColorResourceId), Integer.valueOf(this.f14185k));
        } else {
            Object obj = map.get(Integer.valueOf(dimColorResourceId));
            if (obj == null) {
                throw new IllegalStateException("End color was not contained in map".toString());
            }
            this.f14185k = ((Number) obj).intValue();
        }
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " ScrimView - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
