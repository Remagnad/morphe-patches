package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.widget.LinearLayout;
import androidx.appcompat.view.menu.ActionMenuItemView;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ActionMenuView extends q1 implements k.k, k.b0 {
    public static final /* synthetic */ int P = 0;
    public k.y A;
    public k.j B;
    public boolean C;
    public int D;
    public final int E;
    public final int F;
    public q G;
    public int H;
    public int I;
    public int J;
    public int K;
    public int L;
    public int M;
    public final String N;
    public final boolean O;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public k.l f774v;
    public Context w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f775x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f776y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public n f777z;

    public ActionMenuView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        setBaselineAligned(false);
        float f10 = context.getResources().getDisplayMetrics().density;
        this.E = (int) (56.0f * f10);
        this.F = (int) (f10 * 4.0f);
        this.w = context;
        this.f775x = 0;
        boolean z2 = zl.b.I() >= 130100;
        this.O = z2;
        int[] iArr = d.a.B;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, R.attr.actionButtonStyle, 0);
        this.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, 0);
        this.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 0);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr, R.attr.actionOverflowButtonStyle, 0);
        this.J = typedArrayObtainStyledAttributes2.getDimensionPixelSize(7, 0);
        this.K = typedArrayObtainStyledAttributes2.getDimensionPixelSize(6, 0);
        this.M = typedArrayObtainStyledAttributes2.getDimensionPixelSize(3, 0);
        typedArrayObtainStyledAttributes2.recycle();
        this.N = context.getResources().getString(R.string.sesl_action_menu_overflow_badge_text_n);
        if (z2) {
            this.H = getResources().getDimensionPixelSize(R.dimen.sesl_action_button_side_padding);
            this.I = getResources().getDimensionPixelSize(R.dimen.sesl_action_button_side_padding);
            this.J = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_overflow_side_padding);
            this.K = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_overflow_padding_end);
        }
        this.L = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_last_padding);
    }

    public static p l(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams == null) {
            p pVar = new p();
            ((LinearLayout.LayoutParams) pVar).gravity = 16;
            return pVar;
        }
        p pVar2 = layoutParams instanceof p ? new p((p) layoutParams) : new p(layoutParams);
        if (((LinearLayout.LayoutParams) pVar2).gravity <= 0) {
            ((LinearLayout.LayoutParams) pVar2).gravity = 16;
        }
        return pVar2;
    }

    @Override // k.k
    public final boolean a(k.n nVar) {
        k.l lVar = this.f774v;
        if (lVar != null) {
            return lVar.q(nVar, null, 0);
        }
        return false;
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof p;
    }

    @Override // k.b0
    public final void d(k.l lVar) {
        this.f774v = lVar;
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        return false;
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        p pVar = new p();
        ((LinearLayout.LayoutParams) pVar).gravity = 16;
        return pVar;
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return l(layoutParams);
    }

    public Menu getMenu() {
        if (this.f774v == null) {
            Context context = getContext();
            k.l lVar = new k.l(context);
            this.f774v = lVar;
            int i6 = 3;
            lVar.f15924e = new j4.c(i6, this);
            n nVar = new n(context);
            this.f777z = nVar;
            nVar.f1179r = true;
            nVar.f1180s = true;
            k.y eVar = this.A;
            if (eVar == null) {
                eVar = new w6.e(i6);
            }
            nVar.f1172k = eVar;
            this.f774v.b(nVar, this.w);
            n nVar2 = this.f777z;
            nVar2.f1175n = this;
            this.f774v = nVar2.f1170i;
        }
        return this.f774v;
    }

    public String getOverflowBadgeText() {
        return this.N;
    }

    public Drawable getOverflowIcon() {
        getMenu();
        n nVar = this.f777z;
        if (nVar.D) {
            return null;
        }
        l lVar = nVar.f1176o;
        if (lVar != null) {
            return ((AppCompatImageView) lVar.f1129i).getDrawable();
        }
        if (nVar.f1178q) {
            return nVar.f1177p;
        }
        return null;
    }

    public int getPopupTheme() {
        return this.f775x;
    }

    public int getSumOfDigitsInBadges() {
        if (this.f774v == null) {
            return 0;
        }
        for (int i6 = 0; i6 < this.f774v.size(); i6++) {
            ((k.n) this.f774v.getItem(i6)).isVisible();
        }
        return 0;
    }

    public int getWindowAnimations() {
        return 0;
    }

    @Override // androidx.appcompat.widget.q1
    /* JADX INFO: renamed from: h */
    public final p1 generateDefaultLayoutParams() {
        p pVar = new p();
        ((LinearLayout.LayoutParams) pVar).gravity = 16;
        return pVar;
    }

    @Override // androidx.appcompat.widget.q1
    /* JADX INFO: renamed from: i */
    public final p1 generateLayoutParams(AttributeSet attributeSet) {
        return new p(getContext(), attributeSet);
    }

    @Override // androidx.appcompat.widget.q1
    /* JADX INFO: renamed from: j */
    public final /* bridge */ /* synthetic */ p1 generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return l(layoutParams);
    }

    public final boolean m(int i6) {
        boolean zA = false;
        if (i6 == 0) {
            return false;
        }
        KeyEvent.Callback childAt = getChildAt(i6 - 1);
        KeyEvent.Callback childAt2 = getChildAt(i6);
        if (i6 < getChildCount() && (childAt instanceof o)) {
            zA = false | ((o) childAt).a();
        }
        return (i6 <= 0 || !(childAt2 instanceof o)) ? zA : zA | ((o) childAt2).b();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        n nVar = this.f777z;
        if (nVar != null) {
            nVar.k();
            this.f777z.g();
            if (this.f777z.j()) {
                this.f777z.h();
                this.f777z.l();
            }
        }
        Context context = getContext();
        int[] iArr = d.a.B;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, iArr, R.attr.actionButtonStyle, 0);
        this.H = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, 0);
        this.I = typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 0);
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(null, iArr, R.attr.actionOverflowButtonStyle, 0);
        this.J = typedArrayObtainStyledAttributes2.getDimensionPixelSize(7, 0);
        this.K = typedArrayObtainStyledAttributes2.getDimensionPixelSize(6, 0);
        this.M = typedArrayObtainStyledAttributes2.getDimensionPixelSize(3, 0);
        typedArrayObtainStyledAttributes2.recycle();
        if (this.O) {
            this.H = getResources().getDimensionPixelSize(R.dimen.sesl_action_button_side_padding);
            this.I = getResources().getDimensionPixelSize(R.dimen.sesl_action_button_side_padding);
            this.J = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_overflow_side_padding);
            this.K = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_overflow_padding_end);
        }
        this.L = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_last_padding);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        n nVar = this.f777z;
        if (nVar != null) {
            nVar.h();
            i iVar = nVar.f1186z;
            if (iVar == null || !iVar.b()) {
                return;
            }
            iVar.f15993j.dismiss();
        }
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int width;
        int paddingLeft;
        if (!this.C) {
            super.onLayout(z2, i6, i10, i11, i12);
            return;
        }
        int childCount = getChildCount();
        int i13 = (i12 - i10) / 2;
        int dividerWidth = getDividerWidth();
        int i14 = i11 - i6;
        int paddingRight = (i14 - getPaddingRight()) - getPaddingLeft();
        boolean zA = y4.a(this);
        int i15 = 0;
        int i16 = 0;
        for (int i17 = 0; i17 < childCount; i17++) {
            View childAt = getChildAt(i17);
            if (childAt.getVisibility() != 8) {
                p pVar = (p) childAt.getLayoutParams();
                if (pVar.f1207a) {
                    int measuredWidth = childAt.getMeasuredWidth();
                    if (m(i17)) {
                        measuredWidth += dividerWidth;
                    }
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (zA) {
                        paddingLeft = getPaddingLeft() + ((LinearLayout.LayoutParams) pVar).leftMargin;
                        width = paddingLeft + measuredWidth;
                    } else {
                        width = (getWidth() - getPaddingRight()) - ((LinearLayout.LayoutParams) pVar).rightMargin;
                        paddingLeft = width - measuredWidth;
                    }
                    int i18 = i13 - (measuredHeight / 2);
                    childAt.layout(paddingLeft, i18, width, measuredHeight + i18);
                    paddingRight -= measuredWidth;
                    i15 = 1;
                } else {
                    paddingRight -= (childAt.getMeasuredWidth() + ((LinearLayout.LayoutParams) pVar).leftMargin) + ((LinearLayout.LayoutParams) pVar).rightMargin;
                    m(i17);
                    i16++;
                }
            }
        }
        if (childCount == 1 && i15 == 0) {
            View childAt2 = getChildAt(0);
            int measuredWidth2 = childAt2.getMeasuredWidth();
            int measuredHeight2 = childAt2.getMeasuredHeight();
            int i19 = (i14 / 2) - (measuredWidth2 / 2);
            int i20 = i13 - (measuredHeight2 / 2);
            childAt2.layout(i19, i20, measuredWidth2 + i19, measuredHeight2 + i20);
            return;
        }
        int i21 = i16 - (i15 ^ 1);
        int iMax = Math.max(0, i21 > 0 ? paddingRight / i21 : 0);
        if (zA) {
            int width2 = getWidth() - getPaddingRight();
            for (int i22 = 0; i22 < childCount; i22++) {
                View childAt3 = getChildAt(i22);
                p pVar2 = (p) childAt3.getLayoutParams();
                if (childAt3.getVisibility() != 8 && !pVar2.f1207a) {
                    int i23 = width2 - ((LinearLayout.LayoutParams) pVar2).rightMargin;
                    int measuredWidth3 = childAt3.getMeasuredWidth();
                    int measuredHeight3 = childAt3.getMeasuredHeight();
                    int i24 = i13 - (measuredHeight3 / 2);
                    childAt3.layout(i23 - measuredWidth3, i24, i23, measuredHeight3 + i24);
                    width2 = i23 - ((measuredWidth3 + ((LinearLayout.LayoutParams) pVar2).leftMargin) + iMax);
                }
            }
            return;
        }
        int paddingLeft2 = getPaddingLeft();
        for (int i25 = 0; i25 < childCount; i25++) {
            View childAt4 = getChildAt(i25);
            p pVar3 = (p) childAt4.getLayoutParams();
            if (childAt4.getVisibility() != 8 && !pVar3.f1207a) {
                int i26 = paddingLeft2 + ((LinearLayout.LayoutParams) pVar3).leftMargin;
                int measuredWidth4 = childAt4.getMeasuredWidth();
                int measuredHeight4 = childAt4.getMeasuredHeight();
                int i27 = i13 - (measuredHeight4 / 2);
                childAt4.layout(i26, i27, i26 + measuredWidth4, measuredHeight4 + i27);
                paddingLeft2 = measuredWidth4 + ((LinearLayout.LayoutParams) pVar3).rightMargin + iMax + i26;
            }
        }
    }

    /* JADX WARN: Type inference failed for: r4v46 */
    /* JADX WARN: Type inference failed for: r4v47, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v49 */
    /* JADX WARN: Type inference failed for: r4v54 */
    @Override // androidx.appcompat.widget.q1, android.view.View
    public final void onMeasure(int i6, int i10) {
        int i11;
        boolean z2;
        int i12;
        int i13;
        ?? r10;
        int i14;
        k.l lVar;
        boolean z3 = this.C;
        boolean z9 = View.MeasureSpec.getMode(i6) == 1073741824;
        this.C = z9;
        if (z3 != z9) {
            this.D = 0;
        }
        int size = View.MeasureSpec.getSize(i6);
        if (this.C && (lVar = this.f774v) != null && size != this.D) {
            this.D = size;
            lVar.p(true);
        }
        int childCount = getChildCount();
        if (!this.C || childCount <= 0) {
            for (int i15 = 0; i15 < childCount; i15++) {
                View childAt = getChildAt(i15);
                p pVar = (p) childAt.getLayoutParams();
                ((LinearLayout.LayoutParams) pVar).rightMargin = 0;
                ((LinearLayout.LayoutParams) pVar).leftMargin = 0;
                if (childAt instanceof ActionMenuItemView) {
                    int i16 = this.H;
                    int i17 = this.I;
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.l0.k(childAt, i16, 0, i17, 0);
                    int i18 = childCount - 1;
                    if (i15 == i18) {
                        ActionMenuItemView actionMenuItemView = (ActionMenuItemView) childAt;
                        if (actionMenuItemView.d()) {
                            if (y0.l0.d(this) == 0) {
                                ((LinearLayout.LayoutParams) pVar).rightMargin = this.L;
                                childAt.setLayoutParams(pVar);
                            } else {
                                ((LinearLayout.LayoutParams) pVar).leftMargin = this.L;
                                childAt.setLayoutParams(pVar);
                            }
                        } else if (this.O) {
                            actionMenuItemView.setIsLastItem(true);
                            childAt.setLayoutParams(pVar);
                            y0.l0.k(childAt, this.H, 0, this.K, 0);
                        } else {
                            actionMenuItemView.setIsLastItem(true);
                            actionMenuItemView.setMinWidth(this.M);
                            childAt.setLayoutParams(pVar);
                            y0.l0.k(childAt, this.J, 0, this.K, 0);
                        }
                    } else if (i15 < i18) {
                        ActionMenuItemView actionMenuItemView2 = (ActionMenuItemView) childAt;
                        if (!actionMenuItemView2.d()) {
                            actionMenuItemView2.setIsLastItem(false);
                        }
                    }
                } else if (pVar.f1207a) {
                    if (childAt instanceof l) {
                        ViewGroup viewGroup = (ViewGroup) childAt;
                        viewGroup.getChildAt(0).setPaddingRelative(this.J, 0, this.K, 0);
                        viewGroup.getChildAt(0).setMinimumWidth(this.M);
                    } else {
                        int i19 = this.J;
                        int i20 = this.K;
                        WeakHashMap weakHashMap2 = y0.y0.f25901a;
                        y0.l0.k(childAt, i19, 0, i20, 0);
                        childAt.setMinimumWidth(this.M);
                    }
                }
            }
            super.onMeasure(i6, i10);
            return;
        }
        int mode = View.MeasureSpec.getMode(i10);
        int size2 = View.MeasureSpec.getSize(i6);
        int size3 = View.MeasureSpec.getSize(i10);
        int paddingRight = getPaddingRight() + getPaddingLeft();
        int paddingBottom = getPaddingBottom() + getPaddingTop();
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i10, paddingBottom, -2);
        int i21 = size2 - paddingRight;
        int i22 = this.E;
        int i23 = i21 / i22;
        int i24 = i21 % i22;
        if (i23 == 0) {
            setMeasuredDimension(i21, 0);
            return;
        }
        int i25 = (i24 / i23) + i22;
        int childCount2 = getChildCount();
        int iMax = 0;
        int i26 = 0;
        int iMax2 = 0;
        int i27 = 0;
        boolean z10 = false;
        int i28 = 0;
        long j10 = 0;
        while (true) {
            i11 = this.F;
            if (i27 >= childCount2) {
                break;
            }
            View childAt2 = getChildAt(i27);
            int i29 = size3;
            int i30 = i21;
            if (childAt2.getVisibility() != 8) {
                boolean z11 = childAt2 instanceof ActionMenuItemView;
                int i31 = i26 + 1;
                if (z11) {
                    childAt2.setPadding(i11, 0, i11, 0);
                }
                p pVar2 = (p) childAt2.getLayoutParams();
                pVar2.f1212f = false;
                pVar2.f1209c = 0;
                pVar2.f1208b = 0;
                pVar2.f1210d = false;
                ((LinearLayout.LayoutParams) pVar2).leftMargin = 0;
                ((LinearLayout.LayoutParams) pVar2).rightMargin = 0;
                pVar2.f1211e = z11 && ((ActionMenuItemView) childAt2).d();
                int i32 = pVar2.f1207a ? 1 : i23;
                p pVar3 = (p) childAt2.getLayoutParams();
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(View.MeasureSpec.getSize(childMeasureSpec) - paddingBottom, View.MeasureSpec.getMode(childMeasureSpec));
                ActionMenuItemView actionMenuItemView3 = z11 ? (ActionMenuItemView) childAt2 : null;
                boolean z12 = actionMenuItemView3 != null && actionMenuItemView3.d();
                if (i32 <= 0 || (z12 && i32 < 2)) {
                    i14 = 0;
                } else {
                    childAt2.measure(View.MeasureSpec.makeMeasureSpec(i32 * i25, Integer.MIN_VALUE), iMakeMeasureSpec);
                    int measuredWidth = childAt2.getMeasuredWidth();
                    i14 = measuredWidth / i25;
                    if (measuredWidth % i25 != 0) {
                        i14++;
                    }
                    if (z12 && i14 < 2) {
                        i14 = 2;
                    }
                }
                pVar3.f1210d = !pVar3.f1207a && z12;
                pVar3.f1208b = i14;
                childAt2.measure(View.MeasureSpec.makeMeasureSpec(i25 * i14, 1073741824), iMakeMeasureSpec);
                iMax2 = Math.max(iMax2, i14);
                if (pVar2.f1210d) {
                    i28++;
                }
                if (pVar2.f1207a) {
                    z10 = true;
                }
                i23 -= i14;
                iMax = Math.max(iMax, childAt2.getMeasuredHeight());
                if (i14 == 1) {
                    j10 |= (long) (1 << i27);
                }
                i26 = i31;
            }
            i27++;
            size3 = i29;
            i21 = i30;
            paddingBottom = paddingBottom;
            mode = mode;
        }
        int i33 = mode;
        int i34 = i21;
        int i35 = size3;
        boolean z13 = z10 && i26 == 2;
        boolean z14 = false;
        while (true) {
            if (i28 <= 0 || i23 <= 0) {
                z2 = z14;
                break;
            }
            int i36 = Integer.MAX_VALUE;
            int i37 = 0;
            int i38 = 0;
            long j11 = 0;
            while (i38 < childCount2) {
                p pVar4 = (p) getChildAt(i38).getLayoutParams();
                boolean z15 = z14;
                if (pVar4.f1210d) {
                    int i39 = pVar4.f1208b;
                    if (i39 < i36) {
                        j11 = 1 << i38;
                        i36 = i39;
                        i37 = 1;
                    } else if (i39 == i36) {
                        j11 |= 1 << i38;
                        i37++;
                    }
                }
                i38++;
                z14 = z15;
            }
            z2 = z14;
            j10 |= j11;
            if (i37 > i23) {
                break;
            }
            int i40 = i36 + 1;
            int i41 = 0;
            while (i41 < childCount2) {
                View childAt3 = getChildAt(i41);
                p pVar5 = (p) childAt3.getLayoutParams();
                int i42 = iMax;
                int i43 = childMeasureSpec;
                int i44 = childCount2;
                long j12 = 1 << i41;
                if ((j11 & j12) != 0) {
                    if (z13 && pVar5.f1211e) {
                        r10 = 1;
                        r10 = 1;
                        if (i23 == 1) {
                            childAt3.setPadding(i11 + i25, 0, i11, 0);
                        }
                    } else {
                        r10 = 1;
                    }
                    pVar5.f1208b += r10;
                    pVar5.f1212f = r10;
                    i23--;
                } else if (pVar5.f1208b == i40) {
                    j10 |= j12;
                }
                i41++;
                childMeasureSpec = i43;
                iMax = i42;
                childCount2 = i44;
            }
            z14 = true;
        }
        int i45 = iMax;
        int i46 = childMeasureSpec;
        int i47 = childCount2;
        boolean z16 = !z10 && i26 == 1;
        if (i23 <= 0 || j10 == 0 || (i23 >= i26 - 1 && !z16 && iMax2 <= 1)) {
            i12 = i47;
        } else {
            float fBitCount = Long.bitCount(j10);
            if (!z16) {
                if ((j10 & 1) != 0 && !((p) getChildAt(0).getLayoutParams()).f1211e) {
                    fBitCount -= 0.5f;
                }
                int i48 = i47 - 1;
                if ((j10 & ((long) (1 << i48))) != 0 && !((p) getChildAt(i48).getLayoutParams()).f1211e) {
                    fBitCount -= 0.5f;
                }
            }
            int i49 = fBitCount > 0.0f ? (int) ((i23 * i25) / fBitCount) : 0;
            i12 = i47;
            for (int i50 = 0; i50 < i12; i50++) {
                if ((j10 & ((long) (1 << i50))) != 0) {
                    View childAt4 = getChildAt(i50);
                    p pVar6 = (p) childAt4.getLayoutParams();
                    if (childAt4 instanceof ActionMenuItemView) {
                        pVar6.f1209c = i49;
                        pVar6.f1212f = true;
                        if (i50 == 0 && !pVar6.f1211e) {
                            ((LinearLayout.LayoutParams) pVar6).leftMargin = (-i49) / 2;
                        }
                        z2 = true;
                    } else if (pVar6.f1207a) {
                        pVar6.f1209c = i49;
                        pVar6.f1212f = true;
                        ((LinearLayout.LayoutParams) pVar6).rightMargin = (-i49) / 2;
                        z2 = true;
                    } else {
                        if (i50 != 0) {
                            ((LinearLayout.LayoutParams) pVar6).leftMargin = i49 / 2;
                        }
                        if (i50 != i12 - 1) {
                            ((LinearLayout.LayoutParams) pVar6).rightMargin = i49 / 2;
                        }
                    }
                }
            }
        }
        if (z2) {
            int i51 = 0;
            while (i51 < i12) {
                View childAt5 = getChildAt(i51);
                p pVar7 = (p) childAt5.getLayoutParams();
                if (pVar7.f1212f) {
                    i13 = i46;
                    childAt5.measure(View.MeasureSpec.makeMeasureSpec((pVar7.f1208b * i25) + pVar7.f1209c, 1073741824), i13);
                } else {
                    i13 = i46;
                }
                i51++;
                i46 = i13;
            }
        }
        setMeasuredDimension(i34, i33 != 1073741824 ? i45 : i35);
    }

    public void setExpandedActionViewsExclusive(boolean z2) {
        this.f777z.w = z2;
    }

    public void setOnMenuItemClickListener(q qVar) {
        this.G = qVar;
    }

    public void setOverflowIcon(Drawable drawable) {
        getMenu();
        n nVar = this.f777z;
        if (nVar.D) {
            return;
        }
        l lVar = nVar.f1176o;
        if (lVar != null) {
            ((AppCompatImageView) lVar.f1129i).setImageDrawable(drawable);
        } else {
            nVar.f1178q = true;
            nVar.f1177p = drawable;
        }
    }

    public void setOverflowReserved(boolean z2) {
        this.f776y = z2;
    }

    public void setPopupTheme(int i6) {
        if (this.f775x != i6) {
            this.f775x = i6;
            if (i6 == 0) {
                this.w = getContext();
            } else {
                this.w = new ContextThemeWrapper(getContext(), i6);
            }
        }
    }

    public void setPresenter(n nVar) {
        this.f777z = nVar;
        nVar.f1175n = this;
        this.f774v = nVar.f1170i;
    }

    @Override // androidx.appcompat.widget.q1, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new p(getContext(), attributeSet);
    }
}
