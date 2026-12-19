package com.google.android.material.snackbar;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.text.Layout;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import d6.a;
import java.lang.reflect.Method;
import java.util.WeakHashMap;
import k.e;
import k9.c;
import x6.n;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class SnackbarContentLayout extends LinearLayout implements n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TextView f5226e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Button f5227h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5228i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f5229j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SnackbarContentLayout f5230k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f5231l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final InputMethodManager f5232m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final WindowManager f5233n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f5234o;

    public SnackbarContentLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f5234o = false;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, a.D);
        this.f5229j = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
        this.f5228i = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, -1);
        typedArrayObtainStyledAttributes.recycle();
        Resources resources = context.getResources();
        int fraction = (int) resources.getFraction(R.dimen.sesl_config_prefSnackWidth, resources.getDisplayMetrics().widthPixels, resources.getDisplayMetrics().widthPixels);
        this.f5231l = fraction;
        this.f5229j = fraction;
        this.f5230k = (SnackbarContentLayout) findViewById(R.id.snackbar_content_layout);
        this.f5232m = (InputMethodManager) context.getSystemService(InputMethodManager.class);
        this.f5233n = (WindowManager) context.getSystemService("window");
        ViewTreeObserver viewTreeObserver = getViewTreeObserver();
        if (viewTreeObserver != null) {
            viewTreeObserver.addOnGlobalLayoutListener(new e(5, this));
        }
    }

    public final boolean a(int i6, int i10, int i11) {
        boolean z2;
        if (i6 != getOrientation()) {
            setOrientation(i6);
            z2 = true;
        } else {
            z2 = false;
        }
        if (this.f5226e.getPaddingTop() == i10 && this.f5226e.getPaddingBottom() == i11) {
            return z2;
        }
        TextView textView = this.f5226e;
        WeakHashMap weakHashMap = y0.f25901a;
        if (l0.g(textView)) {
            l0.k(textView, l0.f(textView), i10, l0.e(textView), i11);
            return true;
        }
        textView.setPadding(textView.getPaddingLeft(), i10, textView.getPaddingRight(), i11);
        return true;
    }

    public Button getActionView() {
        return this.f5227h;
    }

    public TextView getMessageView() {
        return this.f5226e;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        Resources resources = getContext().getResources();
        int fraction = (int) resources.getFraction(R.dimen.sesl_config_prefSnackWidth, resources.getDisplayMetrics().widthPixels, resources.getDisplayMetrics().widthPixels);
        this.f5231l = fraction;
        this.f5229j = fraction;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        this.f5226e = (TextView) findViewById(R.id.snackbar_text);
        this.f5227h = (Button) findViewById(R.id.snackbar_action);
    }

    /* JADX WARN: Code duplicated, block: B:48:0x011a  */
    /* JADX WARN: Code duplicated, block: B:88:0x01e3  */
    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        boolean z2;
        boolean z3;
        boolean zBooleanValue;
        int dimensionPixelOffset;
        int measuredWidth = getMeasuredWidth();
        super.onMeasure(i6, i10);
        if (this.f5227h.getVisibility() == 0) {
            i6 = View.MeasureSpec.makeMeasureSpec(this.f5231l, 1073741824);
            super.onMeasure(i6, i10);
        } else if (getMeasuredWidth() == 0) {
            i6 = View.MeasureSpec.makeMeasureSpec(measuredWidth, 1073741824);
            super.onMeasure(i6, i10);
        } else if (this.f5229j > 0) {
            int measuredWidth2 = getMeasuredWidth();
            int i11 = this.f5229j;
            if (measuredWidth2 > i11) {
                i6 = View.MeasureSpec.makeMeasureSpec(i11, 1073741824);
                super.onMeasure(i6, i10);
            }
        }
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.design_snackbar_padding_vertical_2lines);
        int dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.design_snackbar_padding_vertical);
        Layout layout = this.f5226e.getLayout();
        boolean z9 = false;
        boolean z10 = layout != null && layout.getLineCount() > 1;
        SnackbarContentLayout snackbarContentLayout = this.f5230k;
        if (snackbarContentLayout != null) {
            float measuredWidth3 = this.f5227h.getMeasuredWidth() + this.f5226e.getMeasuredWidth() + snackbarContentLayout.getPaddingRight() + snackbarContentLayout.getPaddingLeft();
            if (this.f5228i == -1 && this.f5227h.getVisibility() == 0) {
                if (measuredWidth3 > this.f5231l || z10) {
                    snackbarContentLayout.setOrientation(1);
                    this.f5227h.setPadding(getResources().getDimensionPixelSize(R.dimen.sesl_design_snackbar_action_padding_left), getResources().getDimensionPixelSize(R.dimen.sesl_design_snackbar_action_padding_top), getResources().getDimensionPixelSize(R.dimen.sesl_design_snackbar_action_padding_right), 0);
                } else {
                    snackbarContentLayout.setOrientation(0);
                    this.f5227h.setPadding(getResources().getDimensionPixelSize(R.dimen.sesl_design_snackbar_action_padding_left), 0, getResources().getDimensionPixelSize(R.dimen.sesl_design_snackbar_action_padding_right), 0);
                }
                z2 = true;
            } else {
                z2 = false;
            }
            WindowManager windowManager = this.f5233n;
            int rotation = windowManager.getDefaultDisplay().getRotation();
            boolean z11 = rotation == 1 || rotation == 3;
            InputMethodManager inputMethodManager = this.f5232m;
            if (inputMethodManager == null || !z11) {
                int i12 = (int) measuredWidth3;
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) snackbarContentLayout.getLayoutParams();
                ViewParent parent = snackbarContentLayout.getParent();
                if (this.f5234o && (parent instanceof ViewGroup)) {
                    ViewGroup viewGroup = (ViewGroup) parent;
                    int measuredWidth4 = ((viewGroup.getMeasuredWidth() - Math.min(this.f5231l, i12)) - viewGroup.getPaddingLeft()) - viewGroup.getPaddingRight();
                    if (measuredWidth4 > 0) {
                        int i13 = measuredWidth4 / 2;
                        marginLayoutParams.rightMargin = i13;
                        marginLayoutParams.leftMargin = i13;
                    } else {
                        marginLayoutParams.rightMargin = 0;
                        marginLayoutParams.leftMargin = 0;
                    }
                    snackbarContentLayout.setLayoutParams(marginLayoutParams);
                    z9 = true;
                }
                z3 = z2 | z9;
            } else {
                int i14 = (int) measuredWidth3;
                ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) snackbarContentLayout.getLayoutParams();
                Method methodT = c.T(InputMethodManager.class, "semIsInputMethodShown", new Class[0]);
                if (methodT != null) {
                    Object objM0 = c.m0(inputMethodManager, methodT, new Object[0]);
                    if (objM0 instanceof Boolean) {
                        zBooleanValue = ((Boolean) objM0).booleanValue();
                    } else {
                        zBooleanValue = false;
                    }
                } else {
                    zBooleanValue = false;
                }
                if (zBooleanValue) {
                    try {
                        dimensionPixelOffset = windowManager.getCurrentWindowMetrics().getWindowInsets().getInsets(WindowInsets.Type.navigationBars()).bottom;
                    } catch (Exception unused) {
                        dimensionPixelOffset = getResources().getDimensionPixelOffset(R.dimen.sesl_design_snackbar_layout_sip_padding_bottom);
                    }
                    marginLayoutParams2.bottomMargin = dimensionPixelOffset;
                } else {
                    marginLayoutParams2.bottomMargin = getResources().getDimensionPixelOffset(R.dimen.sesl_design_snackbar_layout_padding_bottom);
                }
                ViewParent parent2 = snackbarContentLayout.getParent();
                if (this.f5234o && (parent2 instanceof ViewGroup)) {
                    ViewGroup viewGroup2 = (ViewGroup) parent2;
                    int measuredWidth5 = ((viewGroup2.getMeasuredWidth() - Math.min(this.f5231l, i14)) - viewGroup2.getPaddingLeft()) - viewGroup2.getPaddingRight();
                    if (measuredWidth5 > 0) {
                        int i15 = measuredWidth5 / 2;
                        marginLayoutParams2.rightMargin = i15;
                        marginLayoutParams2.leftMargin = i15;
                    } else {
                        marginLayoutParams2.rightMargin = 0;
                        marginLayoutParams2.leftMargin = 0;
                    }
                }
                snackbarContentLayout.setLayoutParams(marginLayoutParams2);
                z3 = z2 | true;
            }
            z9 = z3;
        } else if (!z10 || this.f5228i <= 0 || this.f5227h.getMeasuredWidth() <= this.f5228i) {
            if (!z10) {
                dimensionPixelSize = dimensionPixelSize2;
            }
            if (a(0, dimensionPixelSize, dimensionPixelSize)) {
                z9 = true;
            }
        } else if (a(1, dimensionPixelSize, dimensionPixelSize - dimensionPixelSize2)) {
            z9 = true;
        }
        if (z9) {
            super.onMeasure(i6, i10);
        }
    }

    public void setIsCoordinatorLayoutParent(boolean z2) {
        this.f5234o = z2;
    }

    public void setMaxInlineActionWidth(int i6) {
        this.f5228i = i6;
    }
}
