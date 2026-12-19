package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContextView extends b {
    public boolean A;
    public boolean B;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public CharSequence f744o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence f745p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public View f746q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public View f747r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public View f748s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public LinearLayout f749t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public TextView f750u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TextView f751v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f752x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f753y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f754z;

    public ActionBarContextView(Context context, AttributeSet attributeSet) {
        int resourceId;
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.f8208d, R.attr.actionModeStyle, 0);
        Drawable drawable = (!typedArrayObtainStyledAttributes.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0)) == 0) ? typedArrayObtainStyledAttributes.getDrawable(0) : k9.c.E(context, resourceId);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.q(this, drawable);
        this.w = typedArrayObtainStyledAttributes.getResourceId(5, 0);
        this.f752x = typedArrayObtainStyledAttributes.getResourceId(4, 0);
        this.f956k = typedArrayObtainStyledAttributes.getLayoutDimension(3, 0);
        this.f754z = typedArrayObtainStyledAttributes.getResourceId(2, R.layout.sesl_action_mode_close_item);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void f(j.c cVar) {
        this.B = true;
        View view = this.f746q;
        if (view == null) {
            View viewInflate = LayoutInflater.from(getContext()).inflate(this.f754z, (ViewGroup) this, false);
            this.f746q = viewInflate;
            addView(viewInflate);
        } else if (view.getParent() == null) {
            addView(this.f746q);
        }
        View viewFindViewById = this.f746q.findViewById(R.id.action_mode_close_button);
        this.f747r = viewFindViewById;
        viewFindViewById.setOnClickListener(new d(this, cVar));
        k.l lVarC = cVar.c();
        n nVar = this.f955j;
        if (nVar != null) {
            nVar.h();
            i iVar = nVar.f1186z;
            if (iVar != null && iVar.b()) {
                iVar.f15993j.dismiss();
            }
        }
        n nVar2 = new n(getContext());
        this.f955j = nVar2;
        nVar2.f1179r = true;
        nVar2.f1180s = true;
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-2, -1);
        lVarC.b(this.f955j, this.f953h);
        n nVar3 = this.f955j;
        k.b0 b0Var = nVar3.f1175n;
        if (b0Var == null) {
            k.b0 b0Var2 = (k.b0) nVar3.f1171j.inflate(nVar3.f1173l, (ViewGroup) this, false);
            nVar3.f1175n = b0Var2;
            b0Var2.d(nVar3.f1170i);
            nVar3.g();
        }
        k.b0 b0Var3 = nVar3.f1175n;
        if (b0Var != b0Var3) {
            ((ActionMenuView) b0Var3).setPresenter(nVar3);
        }
        ActionMenuView actionMenuView = (ActionMenuView) b0Var3;
        this.f954i = actionMenuView;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.q(actionMenuView, null);
        addView(this.f954i, layoutParams);
    }

    public final void g() {
        if (this.f749t == null) {
            LayoutInflater.from(getContext()).inflate(R.layout.sesl_action_bar_title_item, this);
            LinearLayout linearLayout = (LinearLayout) getChildAt(getChildCount() - 1);
            this.f749t = linearLayout;
            this.f750u = (TextView) linearLayout.findViewById(R.id.action_bar_title);
            this.f751v = (TextView) this.f749t.findViewById(R.id.action_bar_subtitle);
            int i6 = this.w;
            if (i6 != 0) {
                this.f750u.setTextAppearance(getContext(), i6);
            }
            int i10 = this.f752x;
            if (i10 != 0) {
                this.f751v.setTextAppearance(getContext(), i10);
            }
        }
        this.f750u.setText(this.f744o);
        this.f751v.setText(this.f745p);
        boolean z2 = !TextUtils.isEmpty(this.f744o);
        boolean z3 = !TextUtils.isEmpty(this.f745p);
        int i11 = 0;
        this.f751v.setVisibility(z3 ? 0 : 8);
        LinearLayout linearLayout2 = this.f749t;
        if (!z2 && !z3) {
            i11 = 8;
        }
        linearLayout2.setVisibility(i11);
        if (this.f749t.getParent() == null) {
            addView(this.f749t);
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new ViewGroup.MarginLayoutParams(-1, -2);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new ViewGroup.MarginLayoutParams(getContext(), attributeSet);
    }

    public int getAnimatedVisibility() {
        return this.f957l != null ? this.f952e.f945b : getVisibility();
    }

    public int getContentHeight() {
        return this.f956k;
    }

    public boolean getIsActionModeAccessibilityOn() {
        return this.A;
    }

    public CharSequence getSubtitle() {
        return this.f745p;
    }

    public CharSequence getTitle() {
        return this.f744o;
    }

    public final void h() {
        removeAllViews();
        this.f748s = null;
        this.f954i = null;
        this.f955j = null;
        View view = this.f747r;
        if (view != null) {
            view.setOnClickListener(null);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding);
        setPadding(0, dimensionPixelSize, 0, 0);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, d.a.f8208d, android.R.attr.actionModeStyle, 0);
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, -1);
        typedArrayObtainStyledAttributes.recycle();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        layoutParams.height = dimensionPixelSize2 + dimensionPixelSize;
        setLayoutParams(layoutParams);
    }

    @Override // androidx.appcompat.widget.b, android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, d.a.f8208d, android.R.attr.actionModeStyle, 0);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, -1);
        if (dimensionPixelSize >= 0) {
            setContentHeight(dimensionPixelSize);
        }
        setPadding(0, getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding), 0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        n nVar = this.f955j;
        if (nVar != null) {
            nVar.h();
            i iVar = this.f955j.f1186z;
            if (iVar == null || !iVar.b()) {
                return;
            }
            iVar.f15993j.dismiss();
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        if (accessibilityEvent.getEventType() != 32) {
            super.onInitializeAccessibilityEvent(accessibilityEvent);
            return;
        }
        Log.d("ActionBarContextView", "onInitializeAccessibilityEvent Check ActionMode :" + this.B);
        if (this.B) {
            this.A = true;
            this.B = false;
        } else {
            this.A = false;
        }
        Log.d("ActionBarContextView", "onInitializeAccessibilityEvent mIsActionModeAccessibilityOn :" + this.A);
        accessibilityEvent.setSource(this);
        accessibilityEvent.setClassName(getClass().getName());
        accessibilityEvent.setPackageName(getContext().getPackageName());
        accessibilityEvent.setContentDescription(this.f744o);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean zA = y4.a(this);
        int paddingRight = zA ? (i11 - i6) - getPaddingRight() : getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingTop2 = ((i12 - i10) - getPaddingTop()) - getPaddingBottom();
        View view = this.f746q;
        if (view != null && view.getVisibility() != 8) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.f746q.getLayoutParams();
            int i13 = zA ? marginLayoutParams.rightMargin : marginLayoutParams.leftMargin;
            int i14 = zA ? marginLayoutParams.leftMargin : marginLayoutParams.rightMargin;
            int i15 = zA ? paddingRight - i13 : paddingRight + i13;
            int iD = b.d(i15, paddingTop, paddingTop2, this.f746q, zA) + i15;
            paddingRight = zA ? iD - i14 : iD + i14;
        }
        LinearLayout linearLayout = this.f749t;
        if (linearLayout != null && this.f748s == null && linearLayout.getVisibility() != 8) {
            paddingRight += b.d(paddingRight, paddingTop, paddingTop2, this.f749t, zA);
        }
        View view2 = this.f748s;
        if (view2 != null) {
            b.d(paddingRight, paddingTop, paddingTop2, view2, zA);
        }
        int paddingLeft = zA ? getPaddingLeft() : (i11 - i6) - getPaddingRight();
        ActionMenuView actionMenuView = this.f954i;
        if (actionMenuView != null) {
            b.d(paddingLeft, paddingTop, paddingTop2, actionMenuView, !zA);
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        if (View.MeasureSpec.getMode(i6) != 1073741824) {
            throw new IllegalStateException(getClass().getSimpleName().concat(" can only be used with android:layout_width=\"match_parent\" (or fill_parent)"));
        }
        if (View.MeasureSpec.getMode(i10) == 0) {
            throw new IllegalStateException(getClass().getSimpleName().concat(" can only be used with android:layout_height=\"wrap_content\""));
        }
        int size = View.MeasureSpec.getSize(i6);
        int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.sesl_action_bar_top_padding);
        int i11 = this.f956k;
        int size2 = i11 > 0 ? i11 + dimensionPixelSize : View.MeasureSpec.getSize(i10);
        int paddingBottom = getPaddingBottom() + getPaddingTop();
        int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
        int iMin = size2 - paddingBottom;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMin, Integer.MIN_VALUE);
        View view = this.f746q;
        if (view != null && view.getVisibility() == 0) {
            int iC = b.c(this.f746q, paddingLeft, iMakeMeasureSpec);
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.f746q.getLayoutParams();
            paddingLeft = iC - (marginLayoutParams.leftMargin + marginLayoutParams.rightMargin);
        }
        ActionMenuView actionMenuView = this.f954i;
        if (actionMenuView != null && actionMenuView.getParent() == this) {
            paddingLeft = b.c(this.f954i, paddingLeft, iMakeMeasureSpec);
        }
        if (this.f749t != null && this.f748s == null) {
            Context context = getContext();
            if (this.f750u != null) {
                TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(this.w, d.a.f8229z);
                TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(0);
                typedArrayObtainStyledAttributes.recycle();
                float fComplexToFloat = TypedValue.complexToFloat(typedValuePeekValue.data);
                if (TextUtils.isEmpty(this.f745p)) {
                    this.f750u.setTextSize(1, fComplexToFloat * Math.min(context.getResources().getConfiguration().fontScale, 1.2f));
                } else {
                    this.f750u.setTextSize(1, fComplexToFloat);
                }
            }
            View view2 = this.f746q;
            if (view2 == null || view2.getVisibility() == 8) {
                int dimension = (int) context.getResources().getDimension(R.dimen.sesl_toolbar_content_inset);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                boolean z2 = y0.l0.d(this) == 0;
                TextView textView = this.f750u;
                if (textView != null && textView.getVisibility() == 0) {
                    LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f750u.getLayoutParams();
                    if (z2) {
                        layoutParams.leftMargin = dimension;
                    } else {
                        layoutParams.rightMargin = dimension;
                    }
                    this.f750u.setLayoutParams(layoutParams);
                }
                TextView textView2 = this.f751v;
                if (textView2 != null && textView2.getVisibility() == 0) {
                    LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) this.f751v.getLayoutParams();
                    if (z2) {
                        layoutParams2.leftMargin = dimension;
                    } else {
                        layoutParams2.rightMargin = dimension;
                    }
                    this.f751v.setLayoutParams(layoutParams2);
                }
            }
            if (this.f753y) {
                this.f749t.measure(View.MeasureSpec.makeMeasureSpec(0, 0), iMakeMeasureSpec);
                int measuredWidth = this.f749t.getMeasuredWidth();
                boolean z3 = measuredWidth <= paddingLeft;
                if (z3) {
                    paddingLeft -= measuredWidth;
                }
                this.f749t.setVisibility(z3 ? 0 : 8);
            } else {
                paddingLeft = b.c(this.f749t, paddingLeft, iMakeMeasureSpec);
            }
        }
        View view3 = this.f748s;
        if (view3 != null) {
            ViewGroup.LayoutParams layoutParams3 = view3.getLayoutParams();
            int i12 = layoutParams3.width;
            int i13 = i12 != -2 ? 1073741824 : Integer.MIN_VALUE;
            if (i12 >= 0) {
                paddingLeft = Math.min(i12, paddingLeft);
            }
            int i14 = layoutParams3.height;
            int i15 = i14 == -2 ? Integer.MIN_VALUE : 1073741824;
            if (i14 >= 0) {
                iMin = Math.min(i14, iMin);
            }
            this.f748s.measure(View.MeasureSpec.makeMeasureSpec(paddingLeft, i13), View.MeasureSpec.makeMeasureSpec(iMin, i15));
        }
        if (this.f956k > 0) {
            setMeasuredDimension(size, size2);
            return;
        }
        int childCount = getChildCount();
        int i16 = 0;
        for (int i17 = 0; i17 < childCount; i17++) {
            int measuredHeight = getChildAt(i17).getMeasuredHeight() + paddingBottom;
            if (measuredHeight > i16) {
                i16 = measuredHeight;
            }
        }
        setMeasuredDimension(size, i16);
    }

    @Override // androidx.appcompat.widget.b
    public void setContentHeight(int i6) {
        this.f956k = i6;
    }

    public void setCustomView(View view) {
        LinearLayout linearLayout;
        View view2 = this.f748s;
        if (view2 != null) {
            removeView(view2);
        }
        this.f748s = view;
        if (view != null && (linearLayout = this.f749t) != null) {
            removeView(linearLayout);
            this.f749t = null;
        }
        if (view != null) {
            addView(view);
        }
        requestLayout();
    }

    public void setSubtitle(CharSequence charSequence) {
        this.f745p = charSequence;
        g();
    }

    public void setTitle(CharSequence charSequence) {
        this.f744o = charSequence;
        g();
        y0.y0.k(this, charSequence);
    }

    public void setTitleOptional(boolean z2) {
        if (z2 != this.f753y) {
            requestLayout();
        }
        this.f753y = z2;
    }

    @Override // androidx.appcompat.widget.b, android.view.View
    public /* bridge */ /* synthetic */ void setVisibility(int i6) {
        super.setVisibility(i6);
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }
}
