package com.google.android.material.timepicker;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import java.util.Arrays;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
class ClockFaceView extends k implements g {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ClockHandView f5330j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Rect f5331k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final RectF f5332l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final SparseArray f5333m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final c f5334n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int[] f5335o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final float[] f5336p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f5337q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f5338r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final int f5339s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f5340t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String[] f5341u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f5342v;
    public final ColorStateList w;

    public ClockFaceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5331k = new Rect();
        this.f5332l = new RectF();
        this.f5333m = new SparseArray();
        this.f5336p = new float[]{0.0f, 0.9f, 1.0f};
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8341g, R.attr.materialClockStyle, 2132018693);
        Resources resources = getResources();
        ColorStateList colorStateListE = k9.a.E(context, typedArrayObtainStyledAttributes, 1);
        this.w = colorStateListE;
        LayoutInflater.from(context).inflate(R.layout.material_clockface_view, (ViewGroup) this, true);
        ClockHandView clockHandView = (ClockHandView) findViewById(R.id.material_clock_hand);
        this.f5330j = clockHandView;
        this.f5337q = resources.getDimensionPixelSize(R.dimen.material_clock_hand_padding);
        int colorForState = colorStateListE.getColorForState(new int[]{android.R.attr.state_selected}, colorStateListE.getDefaultColor());
        this.f5335o = new int[]{colorForState, colorForState, colorStateListE.getDefaultColor()};
        clockHandView.f5350m.add(this);
        int defaultColor = n0.g.c(context, R.color.material_timepicker_clockface).getDefaultColor();
        ColorStateList colorStateListE2 = k9.a.E(context, typedArrayObtainStyledAttributes, 0);
        setBackgroundColor(colorStateListE2 != null ? colorStateListE2.getDefaultColor() : defaultColor);
        getViewTreeObserver().addOnPreDrawListener(new b(this));
        setFocusable(true);
        typedArrayObtainStyledAttributes.recycle();
        this.f5334n = new c(this);
        String[] strArr = new String[12];
        Arrays.fill(strArr, "");
        l(strArr, 0);
        this.f5338r = resources.getDimensionPixelSize(R.dimen.material_time_picker_minimum_screen_height);
        this.f5339s = resources.getDimensionPixelSize(R.dimen.material_time_picker_minimum_screen_width);
        this.f5340t = resources.getDimensionPixelSize(R.dimen.material_clock_size);
    }

    @Override // com.google.android.material.timepicker.g
    public final void a(float f10, boolean z2) {
        if (Math.abs(this.f5342v - f10) > 0.001f) {
            this.f5342v = f10;
            k();
        }
    }

    public final void k() {
        RectF rectF = this.f5330j.f5354q;
        int i6 = 0;
        while (true) {
            SparseArray sparseArray = this.f5333m;
            if (i6 >= sparseArray.size()) {
                return;
            }
            TextView textView = (TextView) sparseArray.get(i6);
            if (textView != null) {
                Rect rect = this.f5331k;
                textView.getDrawingRect(rect);
                offsetDescendantRectToMyCoords(textView, rect);
                textView.setSelected(rectF.contains(rect.centerX(), rect.centerY()));
                RectF rectF2 = this.f5332l;
                rectF2.set(rect);
                rectF2.offset(textView.getPaddingLeft(), textView.getPaddingTop());
                textView.getPaint().setShader(!RectF.intersects(rectF, rectF2) ? null : new RadialGradient(rectF.centerX() - rectF2.left, rectF.centerY() - rectF2.top, 0.5f * rectF.width(), this.f5335o, this.f5336p, Shader.TileMode.CLAMP));
                textView.invalidate();
            }
            i6++;
        }
    }

    public final void l(String[] strArr, int i6) {
        this.f5341u = strArr;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        SparseArray sparseArray = this.f5333m;
        int size = sparseArray.size();
        for (int i10 = 0; i10 < Math.max(this.f5341u.length, size); i10++) {
            TextView textView = (TextView) sparseArray.get(i10);
            if (i10 >= this.f5341u.length) {
                removeView(textView);
                sparseArray.remove(i10);
            } else {
                if (textView == null) {
                    textView = (TextView) layoutInflaterFrom.inflate(R.layout.material_clockface_textview, (ViewGroup) this, false);
                    sparseArray.put(i10, textView);
                    addView(textView);
                }
                textView.setVisibility(0);
                textView.setText(this.f5341u[i10]);
                textView.setTag(R.id.material_value_index, Integer.valueOf(i10));
                y0.j(textView, this.f5334n);
                textView.setTextColor(this.w);
                if (i6 != 0) {
                    textView.setContentDescription(getResources().getString(i6, this.f5341u[i10]));
                }
            }
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) androidx.recyclerview.widget.y0.b(1, this.f5341u.length, 1).f3551e);
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        k();
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        int iMax = (int) (this.f5340t / Math.max(Math.max(this.f5338r / displayMetrics.heightPixels, this.f5339s / displayMetrics.widthPixels), 1.0f));
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMax, 1073741824);
        setMeasuredDimension(iMax, iMax);
        super.onMeasure(iMakeMeasureSpec, iMakeMeasureSpec);
    }
}
