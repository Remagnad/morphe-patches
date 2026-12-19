package o6;

import android.content.Context;
import android.graphics.Color;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f18595f = (int) Math.round(5.1000000000000005d);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f18596a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f18597b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f18598c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f18599d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f18600e;

    public a(Context context) {
        boolean zB0 = s.b0(context, R.attr.elevationOverlayEnabled, false);
        int iD = k9.a.D(context, R.attr.elevationOverlayColor, 0);
        int iD2 = k9.a.D(context, R.attr.elevationOverlayAccentColor, 0);
        int iD3 = k9.a.D(context, R.attr.colorSurface, 0);
        float f10 = context.getResources().getDisplayMetrics().density;
        this.f18596a = zB0;
        this.f18597b = iD;
        this.f18598c = iD2;
        this.f18599d = iD3;
        this.f18600e = f10;
    }

    public final int a(float f10, int i6) {
        int i10;
        if (this.f18596a) {
            if (r0.a.j(i6, ScoverState.TYPE_NFC_SMART_COVER) == this.f18599d) {
                float f11 = this.f18600e;
                float fMin = (f11 <= 0.0f || f10 <= 0.0f) ? 0.0f : Math.min(((((float) Math.log1p(f10 / f11)) * 4.5f) + 2.0f) / 100.0f, 1.0f);
                int iAlpha = Color.alpha(i6);
                int iC0 = k9.a.c0(fMin, r0.a.j(i6, ScoverState.TYPE_NFC_SMART_COVER), this.f18597b);
                if (fMin > 0.0f && (i10 = this.f18598c) != 0) {
                    iC0 = r0.a.h(r0.a.j(i10, f18595f), iC0);
                }
                return r0.a.j(iC0, iAlpha);
            }
        }
        return i6;
    }
}
