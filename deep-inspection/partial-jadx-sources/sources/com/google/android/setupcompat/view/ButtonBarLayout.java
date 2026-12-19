package com.google.android.setupcompat.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import com.google.android.setupcompat.template.FooterActionButton;
import com.sec.android.app.launcher.R;
import h7.c;

/* JADX INFO: loaded from: classes.dex */
public class ButtonBarLayout extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5460e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5461h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5462i;

    public ButtonBarLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5460e = false;
    }

    private void setStacked(boolean z2) {
        if (this.f5460e == z2) {
            return;
        }
        this.f5460e = z2;
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) childAt.getLayoutParams();
            if (z2) {
                childAt.setTag(R.id.suc_customization_original_weight, Float.valueOf(layoutParams.weight));
                layoutParams.weight = 0.0f;
                layoutParams.leftMargin = 0;
            } else {
                Float f10 = (Float) childAt.getTag(R.id.suc_customization_original_weight);
                if (f10 != null) {
                    layoutParams.weight = f10.floatValue();
                }
            }
            childAt.setLayoutParams(layoutParams);
        }
        setOrientation(z2 ? 1 : 0);
        for (int i10 = childCount - 1; i10 >= 0; i10--) {
            bringChildToFront(getChildAt(i10));
        }
        if (!z2) {
            setPadding(this.f5461h, getPaddingTop(), this.f5462i, getPaddingBottom());
            return;
        }
        setHorizontalGravity(17);
        this.f5461h = getPaddingLeft();
        int paddingRight = getPaddingRight();
        this.f5462i = paddingRight;
        int iMax = Math.max(this.f5461h, paddingRight);
        setPadding(iMax, getPaddingTop(), iMax, getPaddingBottom());
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iMakeMeasureSpec;
        boolean z2;
        int size = View.MeasureSpec.getSize(i6);
        boolean z3 = false;
        setStacked(false);
        boolean z9 = true;
        if (View.MeasureSpec.getMode(i6) == 1073741824) {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
            z2 = true;
        } else {
            iMakeMeasureSpec = i6;
            z2 = false;
        }
        super.onMeasure(iMakeMeasureSpec, i10);
        Context context = getContext();
        int childCount = getChildCount();
        int i11 = 0;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if ((childAt instanceof FooterActionButton) && ((FooterActionButton) childAt).f5459h) {
                i11++;
            }
        }
        if (i11 == 2 && context.getResources().getConfiguration().smallestScreenWidthDp >= 600 && c.p(context)) {
            z3 = true;
        }
        if (z3 || getMeasuredWidth() <= size) {
            z9 = z2;
        } else {
            setStacked(true);
        }
        if (z9) {
            super.onMeasure(i6, i10);
        }
    }
}
