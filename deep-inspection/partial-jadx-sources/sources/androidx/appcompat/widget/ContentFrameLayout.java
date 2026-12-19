package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.View;
import android.widget.FrameLayout;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public class ContentFrameLayout extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public TypedValue f810e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TypedValue f811h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TypedValue f812i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TypedValue f813j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public TypedValue f814k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TypedValue f815l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Rect f816m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d1 f817n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f818o;

    public ContentFrameLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f816m = new Rect();
        a();
    }

    public final void a() {
        Resources resources = getResources();
        this.f818o = TypedValue.applyDimension(1, resources.getConfiguration().screenWidthDp, resources.getDisplayMetrics());
    }

    public TypedValue getFixedHeightMajor() {
        if (this.f814k == null) {
            this.f814k = new TypedValue();
        }
        return this.f814k;
    }

    public TypedValue getFixedHeightMinor() {
        if (this.f815l == null) {
            this.f815l = new TypedValue();
        }
        return this.f815l;
    }

    public TypedValue getFixedWidthMajor() {
        if (this.f812i == null) {
            this.f812i = new TypedValue();
        }
        return this.f812i;
    }

    public TypedValue getFixedWidthMinor() {
        if (this.f813j == null) {
            this.f813j = new TypedValue();
        }
        return this.f813j;
    }

    public TypedValue getMinWidthMajor() {
        if (this.f810e == null) {
            this.f810e = new TypedValue();
        }
        return this.f810e;
    }

    public TypedValue getMinWidthMinor() {
        if (this.f811h == null) {
            this.f811h = new TypedValue();
        }
        return this.f811h;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        d1 d1Var = this.f817n;
        if (d1Var != null) {
            d1Var.getClass();
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        if (this.f811h == null) {
            this.f811h = new TypedValue();
        }
        getContext().getTheme().resolveAttribute(R.attr.windowMinWidthMinor, this.f811h, true);
        if (this.f810e == null) {
            this.f810e = new TypedValue();
        }
        getContext().getTheme().resolveAttribute(R.attr.windowMinWidthMajor, this.f810e, true);
        a();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        n nVar;
        super.onDetachedFromWindow();
        d1 d1Var = this.f817n;
        if (d1Var != null) {
            f.l0 l0Var = ((f.y) d1Var).f10131e;
            e1 e1Var = l0Var.f10050x;
            if (e1Var != null) {
                ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) e1Var;
                actionBarOverlayLayout.k();
                ActionMenuView actionMenuView = ((s4) actionBarOverlayLayout.f759k).f1291a.f919e;
                if (actionMenuView != null && (nVar = actionMenuView.f777z) != null) {
                    nVar.h();
                    i iVar = nVar.f1186z;
                    if (iVar != null && iVar.b()) {
                        iVar.f15993j.dismiss();
                    }
                }
            }
            if (l0Var.C != null) {
                l0Var.f10045r.getDecorView().removeCallbacks(l0Var.D);
                if (l0Var.C.isShowing()) {
                    try {
                        l0Var.C.dismiss();
                    } catch (IllegalArgumentException unused) {
                    }
                }
                l0Var.C = null;
            }
            y0.j1 j1Var = l0Var.E;
            if (j1Var != null) {
                j1Var.b();
            }
            k.l lVar = l0Var.C(0).f10015h;
            if (lVar != null) {
                lVar.c(true);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:21:0x004e  */
    /* JADX WARN: Code duplicated, block: B:22:0x0062  */
    /* JADX WARN: Code duplicated, block: B:37:0x008a  */
    /* JADX WARN: Code duplicated, block: B:38:0x009d  */
    /* JADX WARN: Code duplicated, block: B:54:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:56:0x00dc  */
    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iMakeMeasureSpec;
        boolean z2;
        int iMakeMeasureSpec2;
        int i11;
        float fraction;
        int i12;
        int i13;
        float fraction2;
        int i14;
        int i15;
        float fraction3;
        DisplayMetrics displayMetrics = getContext().getResources().getDisplayMetrics();
        boolean z3 = true;
        int i16 = 0;
        boolean z9 = displayMetrics.widthPixels < displayMetrics.heightPixels;
        int mode = View.MeasureSpec.getMode(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        Rect rect = this.f816m;
        if (mode != Integer.MIN_VALUE) {
            iMakeMeasureSpec = i6;
            z2 = false;
        } else {
            TypedValue typedValue = z9 ? this.f813j : this.f812i;
            if (typedValue == null || (i14 = typedValue.type) == 0) {
                iMakeMeasureSpec = i6;
                z2 = false;
            } else {
                if (i14 == 5) {
                    fraction3 = typedValue.getDimension(displayMetrics);
                } else {
                    if (i14 == 6) {
                        int i17 = displayMetrics.widthPixels;
                        fraction3 = typedValue.getFraction(i17, i17);
                    } else {
                        i15 = 0;
                    }
                    if (i15 > 0) {
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(Math.min(i15 - (rect.left + rect.right), View.MeasureSpec.getSize(i6)), 1073741824);
                        z2 = true;
                    } else {
                        iMakeMeasureSpec = i6;
                        z2 = false;
                    }
                }
                i15 = (int) fraction3;
                if (i15 > 0) {
                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(Math.min(i15 - (rect.left + rect.right), View.MeasureSpec.getSize(i6)), 1073741824);
                    z2 = true;
                } else {
                    iMakeMeasureSpec = i6;
                    z2 = false;
                }
            }
        }
        if (mode2 != Integer.MIN_VALUE) {
            iMakeMeasureSpec2 = i10;
        } else {
            TypedValue typedValue2 = z9 ? this.f814k : this.f815l;
            if (typedValue2 == null || (i12 = typedValue2.type) == 0) {
                iMakeMeasureSpec2 = i10;
            } else {
                if (i12 == 5) {
                    fraction2 = typedValue2.getDimension(displayMetrics);
                } else {
                    if (i12 == 6) {
                        int i18 = displayMetrics.heightPixels;
                        fraction2 = typedValue2.getFraction(i18, i18);
                    } else {
                        i13 = 0;
                    }
                    if (i13 > 0) {
                        iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(Math.min(i13 - (rect.top + rect.bottom), View.MeasureSpec.getSize(i10)), 1073741824);
                    } else {
                        iMakeMeasureSpec2 = i10;
                    }
                }
                i13 = (int) fraction2;
                if (i13 > 0) {
                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(Math.min(i13 - (rect.top + rect.bottom), View.MeasureSpec.getSize(i10)), 1073741824);
                } else {
                    iMakeMeasureSpec2 = i10;
                }
            }
        }
        super.onMeasure(iMakeMeasureSpec, iMakeMeasureSpec2);
        int iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
        if (z2 || mode != Integer.MIN_VALUE) {
            z3 = false;
        } else {
            TypedValue typedValue3 = z9 ? this.f811h : this.f810e;
            if (typedValue3 == null || (i11 = typedValue3.type) == 0) {
                z3 = false;
            } else {
                if (i11 == 5) {
                    fraction = typedValue3.getDimension(displayMetrics);
                } else {
                    if (i11 == 6) {
                        a();
                        float f10 = this.f818o;
                        fraction = typedValue3.getFraction(f10, f10);
                    }
                    if (i16 > 0) {
                        i16 -= rect.left + rect.right;
                    }
                    iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(i16, 1073741824);
                }
                i16 = (int) fraction;
                if (i16 > 0) {
                    i16 -= rect.left + rect.right;
                }
                iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(i16, 1073741824);
            }
        }
        if (z3) {
            super.onMeasure(iMakeMeasureSpec3, iMakeMeasureSpec2);
        }
    }

    public void setAttachListener(d1 d1Var) {
        this.f817n = d1Var;
    }
}
