package com.google.android.material.internal;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.CheckedTextView;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.appcompat.widget.p1;
import androidx.appcompat.widget.t4;
import c1.q;
import com.android.systemui.shared.launcher.ViewCompat;
import java.util.WeakHashMap;
import k.a0;
import k.n;
import q0.i;
import q0.p;
import r6.g;
import s0.b;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class NavigationMenuItemView extends g implements a0 {
    public static final int[] L = {R.attr.state_checked};
    public int B;
    public boolean C;
    public boolean D;
    public final CheckedTextView E;
    public FrameLayout F;
    public n G;
    public ColorStateList H;
    public boolean I;
    public Drawable J;
    public final s2.a0 K;

    public NavigationMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        s2.a0 a0Var = new s2.a0(5, this);
        this.K = a0Var;
        setOrientation(0);
        LayoutInflater.from(context).inflate(com.sec.android.app.launcher.R.layout.design_navigation_menu_item, (ViewGroup) this, true);
        setIconSize(context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.design_navigation_icon_size));
        CheckedTextView checkedTextView = (CheckedTextView) findViewById(com.sec.android.app.launcher.R.id.design_menu_item_text);
        this.E = checkedTextView;
        checkedTextView.setDuplicateParentStateEnabled(true);
        y0.j(checkedTextView, a0Var);
    }

    private void setActionView(View view) {
        if (view != null) {
            if (this.F == null) {
                this.F = (FrameLayout) ((ViewStub) findViewById(com.sec.android.app.launcher.R.id.design_menu_item_action_area_stub)).inflate();
            }
            this.F.removeAllViews();
            this.F.addView(view);
        }
    }

    @Override // k.a0
    public final void c(n nVar) {
        StateListDrawable stateListDrawable;
        this.G = nVar;
        int i6 = nVar.f15946a;
        if (i6 > 0) {
            setId(i6);
        }
        setVisibility(nVar.isVisible() ? 0 : 8);
        if (getBackground() == null) {
            TypedValue typedValue = new TypedValue();
            if (getContext().getTheme().resolveAttribute(com.sec.android.app.launcher.R.attr.colorControlHighlight, typedValue, true)) {
                stateListDrawable = new StateListDrawable();
                stateListDrawable.addState(L, new ColorDrawable(typedValue.data));
                stateListDrawable.addState(ViewGroup.EMPTY_STATE_SET, new ColorDrawable(0));
            } else {
                stateListDrawable = null;
            }
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(this, stateListDrawable);
        }
        setCheckable(nVar.isCheckable());
        setChecked(nVar.isChecked());
        setEnabled(nVar.isEnabled());
        setTitle(nVar.f15950e);
        setIcon(nVar.getIcon());
        setActionView(nVar.getActionView());
        setContentDescription(nVar.f15962q);
        t4.a(this, nVar.f15963r);
        n nVar2 = this.G;
        boolean z2 = nVar2.f15950e == null && nVar2.getIcon() == null && this.G.getActionView() != null;
        CheckedTextView checkedTextView = this.E;
        if (z2) {
            checkedTextView.setVisibility(8);
            FrameLayout frameLayout = this.F;
            if (frameLayout != null) {
                p1 p1Var = (p1) frameLayout.getLayoutParams();
                ((LinearLayout.LayoutParams) p1Var).width = -1;
                this.F.setLayoutParams(p1Var);
                return;
            }
            return;
        }
        checkedTextView.setVisibility(0);
        FrameLayout frameLayout2 = this.F;
        if (frameLayout2 != null) {
            p1 p1Var2 = (p1) frameLayout2.getLayoutParams();
            ((LinearLayout.LayoutParams) p1Var2).width = -2;
            this.F.setLayoutParams(p1Var2);
        }
    }

    @Override // k.a0
    public n getItemData() {
        return this.G;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 1);
        n nVar = this.G;
        if (nVar != null && nVar.isCheckable() && this.G.isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, L);
        }
        return iArrOnCreateDrawableState;
    }

    public void setCheckable(boolean z2) {
        refreshDrawableState();
        if (this.D != z2) {
            this.D = z2;
            this.K.sendAccessibilityEvent(this.E, ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
        }
    }

    public void setChecked(boolean z2) {
        refreshDrawableState();
        this.E.setChecked(z2);
    }

    public void setHorizontalPadding(int i6) {
        setPadding(i6, getPaddingTop(), i6, getPaddingBottom());
    }

    public void setIcon(Drawable drawable) {
        if (drawable != null) {
            if (this.I) {
                Drawable.ConstantState constantState = drawable.getConstantState();
                if (constantState != null) {
                    drawable = constantState.newDrawable();
                }
                drawable = drawable.mutate();
                b.h(drawable, this.H);
            }
            int i6 = this.B;
            drawable.setBounds(0, 0, i6, i6);
        } else if (this.C) {
            if (this.J == null) {
                Resources resources = getResources();
                Resources.Theme theme = getContext().getTheme();
                ThreadLocal threadLocal = p.f20480a;
                Drawable drawableA = i.a(resources, com.sec.android.app.launcher.R.drawable.navigation_empty_icon, theme);
                this.J = drawableA;
                if (drawableA != null) {
                    int i10 = this.B;
                    drawableA.setBounds(0, 0, i10, i10);
                }
            }
            drawable = this.J;
        }
        q.e(this.E, drawable, null, null, null);
    }

    public void setIconPadding(int i6) {
        this.E.setCompoundDrawablePadding(i6);
    }

    public void setIconSize(int i6) {
        this.B = i6;
    }

    public void setIconTintList(ColorStateList colorStateList) {
        this.H = colorStateList;
        this.I = colorStateList != null;
        n nVar = this.G;
        if (nVar != null) {
            setIcon(nVar.getIcon());
        }
    }

    public void setMaxLines(int i6) {
        this.E.setMaxLines(i6);
    }

    public void setNeedsEmptyIcon(boolean z2) {
        this.C = z2;
    }

    public void setTextAppearance(int i6) {
        this.E.setTextAppearance(i6);
    }

    public void setTextColor(ColorStateList colorStateList) {
        this.E.setTextColor(colorStateList);
    }

    public void setTitle(CharSequence charSequence) {
        this.E.setText(charSequence);
    }
}
