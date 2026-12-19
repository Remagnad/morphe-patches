package androidx.picker.widget;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.widget.Button;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends androidx.customview.widget.b {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f2535l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String[][] f2536e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f2537h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f2538i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f2539j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ SeslColorSwatchView f2540k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(SeslColorSwatchView seslColorSwatchView, View view) {
        super(view);
        this.f2540k = seslColorSwatchView;
        this.f2536e = new String[][]{new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_white), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_gray), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_gray), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_gray), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_black)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_red), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_red), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_red)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_orange), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_orange), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_orange)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_yellow), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_yellow), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_yellow)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_green), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_green), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_green)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_spring_green), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_spring_green), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_spring_green)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_cyan), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_cyan), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_cyan)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_azure), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_azure), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_azure)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_blue), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_blue), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_blue)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_violet), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_violet), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_violet)}, new String[]{seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_light_magenta), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_magenta), seslColorSwatchView.f2412j.getString(R.string.sesl_color_picker_dark_magenta)}};
        this.f2537h = new Rect();
    }

    public final StringBuilder d(int i6) {
        int i10 = i6 % 11;
        this.f2538i = i10;
        int i11 = i6 / 11;
        this.f2539j = i11;
        SeslColorSwatchView seslColorSwatchView = this.f2540k;
        StringBuilder sb2 = seslColorSwatchView.f2422t[i10][i11];
        StringBuilder[][] sbArr = seslColorSwatchView.f2422t;
        if (sb2 == null) {
            StringBuilder sb3 = new StringBuilder();
            int i12 = this.f2538i;
            String[][] strArr = this.f2536e;
            if (i12 == 0) {
                int i13 = this.f2539j;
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
                int i14 = this.f2539j;
                if (i14 < 3) {
                    sb3.append(strArr[i12][0]);
                } else if (i14 < 6) {
                    sb3.append(strArr[i12][1]);
                } else {
                    sb3.append(strArr[i12][2]);
                }
            }
            sb3.append(", ");
            sb3.append(seslColorSwatchView.f2421s[this.f2538i][this.f2539j]);
            sbArr[this.f2538i][this.f2539j] = sb3;
        }
        return sbArr[this.f2538i][this.f2539j];
    }

    @Override // androidx.customview.widget.b
    public final int getVirtualViewAt(float f10, float f11) {
        SeslColorSwatchView seslColorSwatchView = this.f2540k;
        float f12 = seslColorSwatchView.f2414l;
        float f13 = 11.0f * f12;
        float f14 = seslColorSwatchView.f2413k;
        float f15 = 10.0f * f14;
        if (f10 >= f13) {
            f10 = f13 - 1.0f;
        } else if (f10 < 0.0f) {
            f10 = 0.0f;
        }
        if (f11 >= f15) {
            f11 = f15 - 1.0f;
        } else if (f11 < 0.0f) {
            f11 = 0.0f;
        }
        int i6 = (int) (f10 / f12);
        this.f2538i = i6;
        int i10 = (int) (f11 / f14);
        this.f2539j = i10;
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
        this.f2538i = i11;
        int i12 = i6 / 11;
        this.f2539j = i12;
        SeslColorSwatchView seslColorSwatchView = this.f2540k;
        int i13 = seslColorSwatchView.f2420r[i11][i12];
        f0 f0Var = seslColorSwatchView.f2409e;
        if (f0Var != null) {
            SeslColorPicker seslColorPicker = (SeslColorPicker) f0Var.f2600e;
            seslColorPicker.getClass();
            seslColorPicker.f2392i.c(i13);
            seslColorPicker.d();
        }
        seslColorSwatchView.f2419q.sendEventForVirtualView(seslColorSwatchView.f2416n, 1);
        return false;
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateEventForVirtualView(int i6, AccessibilityEvent accessibilityEvent) {
        accessibilityEvent.setContentDescription(d(i6));
    }

    @Override // androidx.customview.widget.b
    public final void onPopulateNodeForVirtualView(int i6, z0.g gVar) {
        int i10 = i6 % 11;
        this.f2538i = i10;
        int i11 = i6 / 11;
        this.f2539j = i11;
        SeslColorSwatchView seslColorSwatchView = this.f2540k;
        float f10 = seslColorSwatchView.f2414l;
        float f11 = seslColorSwatchView.f2413k;
        Rect rect = this.f2537h;
        rect.set((int) ((i10 * f10) + 0.5f), (int) ((i11 * f11) + 0.5f), (int) (((i10 + 1) * f10) + 0.5f), (int) (((i11 + 1) * f11) + 0.5f));
        gVar.k(d(i6));
        gVar.f(rect);
        gVar.a(16);
        gVar.h(Button.class.getName());
        int i12 = seslColorSwatchView.f2416n;
        if (i12 == -1 || i6 != i12) {
            return;
        }
        gVar.a(4);
        gVar.i(true);
        gVar.g(true);
        gVar.f26202a.setChecked(true);
    }
}
