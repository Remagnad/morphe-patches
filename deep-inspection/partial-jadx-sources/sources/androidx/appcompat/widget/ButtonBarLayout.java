package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ButtonBarLayout extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f806e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f807h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f808i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f809j;

    public ButtonBarLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f808i = -1;
        int[] iArr = d.a.f8215k;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, 0, 0);
        this.f806e = typedArrayObtainStyledAttributes.getBoolean(0, true);
        typedArrayObtainStyledAttributes.recycle();
        if (getOrientation() == 1) {
            setStacked(this.f806e);
        }
        this.f809j = (int) getResources().getDimension(R.dimen.sesl_dialog_button_bar_margin_bottom);
    }

    private void setDividerInvisible(int i6) {
        int childCount = getChildCount();
        while (i6 < childCount) {
            if (!(getChildAt(i6) instanceof Button)) {
                getChildAt(i6).setVisibility(8);
            }
            i6++;
        }
    }

    private void setDividerVisible(int i6) {
        int i10;
        int childCount = getChildCount();
        while (i6 < childCount) {
            if (!(getChildAt(i6) instanceof Button) && (i10 = i6 + 1) < childCount && (getChildAt(i10) instanceof Button) && getChildAt(i10).getVisibility() == 0) {
                getChildAt(i6).setVisibility(0);
            }
            i6++;
        }
    }

    private void setStacked(boolean z2) {
        if (this.f807h != z2) {
            if (!z2 || this.f806e) {
                this.f807h = z2;
                setOrientation(z2 ? 1 : 0);
                setGravity(z2 ? 8388613 : 80);
            }
        }
    }

    public final int a(int i6) {
        int childCount = getChildCount();
        while (i6 < childCount) {
            if (getChildAt(i6).getVisibility() == 0 && (getChildAt(i6) instanceof Button)) {
                return i6;
            }
            i6++;
        }
        return -1;
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iMakeMeasureSpec;
        boolean z2;
        int size = View.MeasureSpec.getSize(i6);
        int paddingBottom = 0;
        if (this.f806e) {
            if (size > this.f808i && this.f807h) {
                setStacked(false);
                setDividerVisible(a(0));
            }
            this.f808i = size;
        }
        if (this.f807h || View.MeasureSpec.getMode(i6) != 1073741824) {
            iMakeMeasureSpec = i6;
            z2 = false;
        } else {
            iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(size, Integer.MIN_VALUE);
            z2 = true;
        }
        super.onMeasure(iMakeMeasureSpec, i10);
        if (this.f806e && !this.f807h) {
            boolean z3 = (getMeasuredWidthAndState() & TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR) == 16777216;
            if (z3) {
                setStacked(true);
                setDividerInvisible(0);
                setGravity(17);
                z2 = true;
            }
            if (z3) {
                int childCount = getChildCount();
                for (int i11 = 0; i11 < childCount - 1; i11++) {
                    View childAt = getChildAt(i11);
                    if (childAt instanceof Button) {
                        ViewGroup.LayoutParams layoutParams = childAt.getLayoutParams();
                        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                            marginLayoutParams.setMargins(0, 0, 0, this.f809j);
                            childAt.setLayoutParams(marginLayoutParams);
                        }
                    }
                }
            } else {
                int childCount2 = getChildCount();
                for (int i12 = 0; i12 < childCount2 - 1; i12++) {
                    View childAt2 = getChildAt(i12);
                    if (childAt2 instanceof Button) {
                        ViewGroup.LayoutParams layoutParams2 = childAt2.getLayoutParams();
                        if (layoutParams2 instanceof ViewGroup.MarginLayoutParams) {
                            ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) layoutParams2;
                            marginLayoutParams2.setMargins(0, 0, 0, 0);
                            childAt2.setLayoutParams(marginLayoutParams2);
                        }
                    }
                }
            }
        }
        if (z2) {
            super.onMeasure(i6, i10);
        }
        int iA = a(0);
        if (iA >= 0) {
            View childAt3 = getChildAt(iA);
            LinearLayout.LayoutParams layoutParams3 = (LinearLayout.LayoutParams) childAt3.getLayoutParams();
            int measuredHeight = childAt3.getMeasuredHeight() + getPaddingTop() + layoutParams3.topMargin + layoutParams3.bottomMargin + 0;
            if (this.f807h) {
                int iA2 = a(iA + 1);
                paddingBottom = iA2 >= 0 ? getChildAt(iA2).getPaddingTop() + ((int) (getResources().getDisplayMetrics().density * 16.0f)) + measuredHeight : measuredHeight;
            } else {
                paddingBottom = getPaddingBottom() + measuredHeight;
            }
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (y0.k0.d(this) != paddingBottom) {
            setMinimumHeight(paddingBottom);
            if (i10 == 0) {
                super.onMeasure(i6, i10);
            }
        }
    }

    public void setAllowStacking(boolean z2) {
        if (this.f806e != z2) {
            this.f806e = z2;
            if (!z2 && this.f807h) {
                setStacked(false);
            }
            requestLayout();
        }
    }
}
