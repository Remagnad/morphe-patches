package androidx.picker3.widget;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.widget.Button;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class m extends androidx.customview.widget.b {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f2921l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[][] f2922e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f2923h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2924i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f2925j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ SeslColorSwatchView f2926k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(SeslColorSwatchView seslColorSwatchView, View view) {
        super(view);
        this.f2926k = seslColorSwatchView;
        this.f2922e = new String[][]{new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_white), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_gray), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_gray), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_gray), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_black)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_red), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_red), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_red)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_orange), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_orange), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_orange)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_yellow), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_yellow), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_yellow)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_green), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_green), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_green)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_spring_green), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_spring_green), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_spring_green)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_cyan), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_cyan), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_cyan)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_azure), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_azure), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_azure)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_blue), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_blue), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_blue)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_violet), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_violet), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_violet)}, new String[]{seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_light_magenta), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_magenta), seslColorSwatchView.f2871l.getString(R.string.sesl_color_picker_dark_magenta)}};
        this.f2923h = new Rect();
    }

    public final StringBuilder d(int i6) {
        int i10 = i6 % 11;
        this.f2924i = i10;
        int i11 = i6 / 11;
        this.f2925j = i11;
        SeslColorSwatchView seslColorSwatchView = this.f2926k;
        StringBuilder sb2 = seslColorSwatchView.E[i10][i11];
        StringBuilder[][] sbArr = seslColorSwatchView.E;
        if (sb2 == null) {
            StringBuilder sb3 = new StringBuilder();
            int i12 = this.f2924i;
            String[][] strArr = this.f2922e;
            if (i12 == 0) {
                int i13 = this.f2925j;
                if (i13 == 0) {
                    sb3.append(strArr[i12][0]);
                } else if (i13 < 3) {
                    sb3.append(strArr[i12][1]);
                } else if (i13 < 6) {
                    sb3.append(strArr[i12][2]);
                } else if (i13 < 9) {
                    sb3.append(strArr[i12][3]);
                } else {
                    sb3.append(strArr[i12][4]);
                }
            } else {
                int i14 = this.f2925j;
                if (i14 < 3) {
                    sb3.append(strArr[i12][0]);
                } else if (i14 < 6) {
                    sb3.append(strArr[i12][1]);
                } else {
                    sb3.append(strArr[i12][2]);
                }
            }
            int i15 = this.f2924i;
            if (i15 != 3 || this.f2925j != 3) {
                int[][] iArr = seslColorSwatchView.C;
                if ((i15 == 0 && this.f2925j == 4) || this.f2925j != 4) {
                    sb3.append(", ");
                    sb3.append(iArr[this.f2924i][this.f2925j]);
                }
            }
            sbArr[this.f2924i][this.f2925j] = sb3;
        }
        return sbArr[this.f2924i][this.f2925j];
    }

    @Override // androidx.customview.widget.b
    public final int getVirtualViewAt(float f10, float f11) {
        SeslColorSwatchView seslColorSwatchView = this.f2926k;
        float f12 = f10 - seslColorSwatchView.f2876q;
        float f13 = f11 - seslColorSwatchView.f2877r;
        float f14 = seslColorSwatchView.f2873n;
        float f15 = 11.0f * f14;
        float f16 = seslColorSwatchView.f2872m;
        float f17 = 10.0f * f16;
        if (f12 >= f15) {
            f12 = f15 - 1.0f;
        } else if (f12 < 0.0f) {
            f12 = 0.0f;
        }
        if (f13 >= f17) {
            f13 = f17 - 1.0f;
        } else if (f13 < 0.0f) {
            f13 = 0.0f;
        }
        int i6 = (int) (f12 / f14);
        this.f2924i = i6;
        int i10 = (int) (f13 / f16);
        this.f2925j = i10;
        return (i10 * 11) + i6;
    }

    @Override // androidx.customview.widget.b
    public final void getVisibleVirtualViews(List list) {
        for (int i6 = 0; i6 < 110; i6++) {
            ((ArrayList) list).add(Integer.valueOf(i6));
        }
    }

    @Override // androidx.customview.widget.b
    public final boolean onPerformActionForVirtualView(int i6, int i10, Bundle bundle) {
        if (i10 != 16) {
            return false;
        }
        int i11 = i6 % 11;
        this.f2924i = i11;
        int i12 = i6 / 11;
        this.f2925j = i12;
        SeslColorSwatchView seslColorSwatchView = this.f2926k;
        int i13 = seslColorSwatchView.B[i11][i12];
        i iVar = seslColorSwatchView.f2867h;
        if (iVar != null) {
            iVar.a(i13);
        }
        seslColorSwatchView.f2884z.sendEventForVirtualView(seslColorSwatchView.f2875p, 1);
        return false;
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateEventForVirtualView(int i6, AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setContentDescription(d(i6));
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateNodeForVirtualView(int i6, z0.g gVar) {
        int i10 = i6 % 11;
        this.f2924i = i10;
        int i11 = i6 / 11;
        this.f2925j = i11;
        SeslColorSwatchView seslColorSwatchView = this.f2926k;
        float f10 = seslColorSwatchView.f2873n;
        float f11 = seslColorSwatchView.f2876q;
        int i12 = (int) ((i10 * f10) + 4.5f + f11);
        float f12 = seslColorSwatchView.f2872m;
        float f13 = seslColorSwatchView.f2877r;
        int i13 = (int) ((i11 * f12) + 4.5f + f13);
        int iF = (int) android.support.v4.media.e.f(i10 + 1, f10, 4.5f, f11);
        int iF2 = (int) android.support.v4.media.e.f(i11 + 1, f12, 4.5f, f13);
        Rect rect = this.f2923h;
        rect.set(i12, i13, iF, iF2);
        gVar.k(d(i6));
        gVar.f(rect);
        gVar.a(16);
        gVar.h(Button.class.getName());
        int i14 = seslColorSwatchView.f2875p;
        if (i14 == -1 || i6 != i14) {
            return;
        }
        gVar.a(4);
        gVar.i(true);
        gVar.g(true);
        gVar.f26202a.setChecked(true);
    }
}
