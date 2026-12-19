package com.google.android.material.timepicker;

import android.content.Context;
import android.util.AttributeSet;
import android.view.GestureDetector;
import android.view.LayoutInflater;
import android.view.View;
import androidx.constraintlayout.widget.ConstraintLayout;
import com.google.android.material.button.MaterialButtonToggleGroup;
import com.google.android.material.chip.Chip;
import com.sec.android.app.launcher.R;
import java.util.HashMap;
import java.util.WeakHashMap;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
class TimePickerView extends ConstraintLayout {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f5379o = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Chip f5380e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Chip f5381h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ClockHandView f5382i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ClockFaceView f5383j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MaterialButtonToggleGroup f5384k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public y f5385l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public z f5386m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public x f5387n;

    public TimePickerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        u uVar = new u(0, this);
        LayoutInflater.from(context).inflate(R.layout.material_timepicker, this);
        this.f5383j = (ClockFaceView) findViewById(R.id.material_clock_face);
        MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) findViewById(R.id.material_clock_period_toggle);
        this.f5384k = materialButtonToggleGroup;
        materialButtonToggleGroup.f5074i.add(new t(0, this));
        Chip chip = (Chip) findViewById(R.id.material_minute_tv);
        this.f5380e = chip;
        Chip chip2 = (Chip) findViewById(R.id.material_hour_tv);
        this.f5381h = chip2;
        this.f5382i = (ClockHandView) findViewById(R.id.material_clock_hand);
        w wVar = new w(new GestureDetector(getContext(), new v(this)));
        chip.setOnTouchListener(wVar);
        chip2.setOnTouchListener(wVar);
        chip.setTag(R.id.selection_type, 12);
        chip2.setTag(R.id.selection_type, 10);
        chip.setOnClickListener(uVar);
        chip2.setOnClickListener(uVar);
        chip.setAccessibilityClassName("android.view.View");
        chip2.setAccessibilityClassName("android.view.View");
    }

    public final void j() {
        androidx.constraintlayout.widget.j jVar;
        if (this.f5384k.getVisibility() == 0) {
            androidx.constraintlayout.widget.o oVar = new androidx.constraintlayout.widget.o();
            oVar.d(this);
            WeakHashMap weakHashMap = y0.f25901a;
            char c3 = l0.d(this) == 0 ? (char) 2 : (char) 1;
            HashMap map = oVar.f1634c;
            if (map.containsKey(Integer.valueOf(R.id.material_clock_display)) && (jVar = (androidx.constraintlayout.widget.j) map.get(Integer.valueOf(R.id.material_clock_display))) != null) {
                androidx.constraintlayout.widget.k kVar = jVar.f1558d;
                switch (c3) {
                    case 1:
                        kVar.f1577i = -1;
                        kVar.f1575h = -1;
                        kVar.F = -1;
                        kVar.M = Integer.MIN_VALUE;
                        break;
                    case 2:
                        kVar.f1581k = -1;
                        kVar.f1579j = -1;
                        kVar.G = -1;
                        kVar.O = Integer.MIN_VALUE;
                        break;
                    case 3:
                        kVar.f1585m = -1;
                        kVar.f1583l = -1;
                        kVar.H = 0;
                        kVar.N = Integer.MIN_VALUE;
                        break;
                    case 4:
                        kVar.f1587n = -1;
                        kVar.f1589o = -1;
                        kVar.I = 0;
                        kVar.P = Integer.MIN_VALUE;
                        break;
                    case 5:
                        kVar.f1591p = -1;
                        kVar.f1592q = -1;
                        kVar.f1593r = -1;
                        kVar.L = 0;
                        kVar.S = Integer.MIN_VALUE;
                        break;
                    case 6:
                        kVar.f1594s = -1;
                        kVar.f1595t = -1;
                        kVar.K = 0;
                        kVar.R = Integer.MIN_VALUE;
                        break;
                    case 7:
                        kVar.f1596u = -1;
                        kVar.f1597v = -1;
                        kVar.J = 0;
                        kVar.Q = Integer.MIN_VALUE;
                        break;
                    case '\b':
                        kVar.B = -1.0f;
                        kVar.A = -1;
                        kVar.f1600z = -1;
                        break;
                    default:
                        throw new IllegalArgumentException("unknown constraint");
                }
            }
            oVar.a(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        j();
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i6) {
        super.onVisibilityChanged(view, i6);
        if (view == this && i6 == 0) {
            j();
        }
    }
}
