package androidx.picker3.widget;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class l extends androidx.customview.widget.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[] f2906e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Integer[] f2907h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Integer[] f2908i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Integer[] f2909j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String[][] f2910k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Rect f2911l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f2912m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f2913n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f2914o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f2915p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f2916q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public float f2917r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f2918s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f2919t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ SeslColorSpectrumView f2920u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(SeslColorSpectrumView seslColorSpectrumView, View view) {
        super(view);
        this.f2920u = seslColorSpectrumView;
        this.f2906e = new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_red), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_red_orange), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_orange), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_orange_yellow), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_yellow), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_yellow_green), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_green), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_emerald_green), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_cyan), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_cerulean_blue), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_blue), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_purple), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_magenta), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_crimson)};
        this.f2907h = new Integer[]{15, 27, 45, 54, 66, 84, 138, 171, 189, 216, Integer.valueOf(ScoverState.TYPE_NFC_SMART_COVER), 270, 318, 342};
        this.f2908i = new Integer[]{20, 40, 60, 80, 100};
        this.f2909j = new Integer[]{20, 40, 60, 80, 100};
        this.f2910k = new String[][]{new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish_light), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish_light)}, new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish_light), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_light)}, new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_grayish), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_light), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_light)}, new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_hue_name), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_hue_name)}, new String[]{seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_hue_name), seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_hue_name)}};
        this.f2911l = new Rect();
    }

    public static int d(Integer[] numArr, int i6) {
        int length = numArr.length - 1;
        int i10 = 0;
        int i11 = 0;
        while (i10 <= length) {
            int i12 = (i10 + length) / 2;
            if (numArr[i12].intValue() <= i6) {
                i10 = i12 + 1;
            } else {
                length = i12 - 1;
                i11 = i12;
            }
        }
        return i11;
    }

    public final StringBuilder e(int i6) {
        g(i6);
        StringBuilder sb2 = new StringBuilder();
        int i10 = (int) this.f2915p;
        int i11 = (int) this.f2916q;
        int i12 = (int) this.f2914o;
        int i13 = (int) this.f2917r;
        int iD = d(this.f2908i, i12);
        int iD2 = d(this.f2909j, i13);
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        String string = i10 >= 343 ? seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_red) : this.f2906e[d(this.f2907h, i10)];
        String string2 = Integer.toString(i11);
        String str = this.f2910k[iD][iD2];
        if (i11 == 0 || i11 == 1) {
            sb2.append(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_black) + " " + string2);
        } else if (i11 >= 95 && i11 <= 100) {
            sb2.append(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_white) + " " + string2);
        } else if (i12 <= 3) {
            if (i11 >= 2 && i11 <= 35) {
                sb2.append(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_dark_gray) + " " + string2);
            } else if (i11 >= 36 && i11 <= 80) {
                sb2.append(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_gray) + " " + string2);
            } else if (i11 >= 81 && i11 <= 98) {
                sb2.append(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_light_gray) + " " + string2);
            }
        } else if (i12 > 3) {
            if (str.equals(seslColorSpectrumView.f2847e.getString(R.string.sesl_color_picker_hue_name))) {
                sb2.append(string + " " + string2);
            } else {
                sb2.append(String.format(str, string) + " " + string2);
            }
        }
        return sb2;
    }

    public final void f(float f10, float f11) {
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        this.f2918s = k9.c.j(f10, 0.0f, seslColorSpectrumView.f2858r.width());
        Rect rect = seslColorSpectrumView.f2858r;
        float fJ = k9.c.j(f11, 0.0f, rect.height());
        this.f2919t = fJ;
        float f12 = this.f2918s;
        this.f2912m = (int) (f12 / seslColorSpectrumView.A);
        this.f2913n = (int) (fJ / seslColorSpectrumView.f2865z);
        float fWidth = (((f12 - rect.left) + seslColorSpectrumView.f2862v) / rect.width()) * 300.0f;
        float fHeight = ((this.f2919t - rect.top) + seslColorSpectrumView.w) / rect.height();
        this.f2915p = fWidth >= 0.0f ? fWidth : 0.0f;
        float f13 = seslColorSpectrumView.C;
        this.f2917r = f13;
        this.f2916q = f13 / (1.0f + fHeight);
        this.f2914o = fHeight * 100.0f;
    }

    public final void g(int i6) {
        int i10 = i6 % 30;
        this.f2912m = i10;
        int i11 = i6 / 30;
        this.f2913n = i11;
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        f(i10 * seslColorSpectrumView.A, i11 * seslColorSpectrumView.f2865z);
    }

    @Override // androidx.customview.widget.b
    public final int getVirtualViewAt(float f10, float f11) {
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        f(f10 - seslColorSpectrumView.f2862v, f11 - seslColorSpectrumView.w);
        return (this.f2913n * 30) + this.f2912m;
    }

    @Override // androidx.customview.widget.b
    public final void getVisibleVirtualViews(List list) {
        for (int i6 = 0; i6 < 750; i6++) {
            ((ArrayList) list).add(Integer.valueOf(i6));
        }
    }

    @Override // androidx.customview.widget.b
    public final boolean onPerformActionForVirtualView(int i6, int i10, Bundle bundle) {
        if (i10 != 16) {
            return false;
        }
        g(i6);
        float f10 = this.f2915p;
        float f11 = this.f2914o;
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        i iVar = seslColorSpectrumView.f2860t;
        if (iVar != null) {
            iVar.b(f10, f11);
        }
        seslColorSpectrumView.D.sendEventForVirtualView(seslColorSpectrumView.B, 1);
        return false;
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateEventForVirtualView(int i6, AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setContentDescription(e(i6));
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateNodeForVirtualView(int i6, z0.g gVar) {
        g(i6);
        int i10 = this.f2912m;
        SeslColorSpectrumView seslColorSpectrumView = this.f2920u;
        int i11 = seslColorSpectrumView.A;
        int i12 = seslColorSpectrumView.f2862v;
        int i13 = this.f2913n;
        int i14 = seslColorSpectrumView.f2865z;
        float f10 = seslColorSpectrumView.w;
        Rect rect = this.f2911l;
        rect.set((i10 * i11) + i12, (int) (((i13 * i14) - 4.5f) + f10), ((i10 + 1) * i11) + i12, (int) ((((i13 + 1) * i14) - 4.5f) + f10));
        gVar.k(e(i6));
        gVar.f(rect);
        gVar.a(16);
        int i15 = seslColorSpectrumView.B;
        if (i15 == -1 || i6 != i15) {
            return;
        }
        gVar.a(4);
        gVar.i(true);
        gVar.f26202a.setSelected(true);
    }
}
