package a7;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityManager;
import android.widget.AdapterView;
import android.widget.Filterable;
import android.widget.ListAdapter;
import androidx.appcompat.widget.b0;
import androidx.appcompat.widget.s2;
import androidx.appcompat.widget.y1;
import com.google.android.material.textfield.TextInputLayout;
import com.sec.android.app.launcher.R;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class q extends androidx.appcompat.widget.r {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y1 f238j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final AccessibilityManager f239k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Rect f240l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f241m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float f242n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f243o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ColorStateList f244p;

    public q(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, R.attr.autoCompleteTextViewStyle, 0), attributeSet);
        this.f240l = new Rect();
        Context context2 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context2, attributeSet, d6.a.f8350p, R.attr.autoCompleteTextViewStyle, 2132018294, new int[0]);
        if (typedArrayC0.hasValue(0) && typedArrayC0.getInt(0, 0) == 0) {
            setKeyListener(null);
        }
        this.f241m = typedArrayC0.getResourceId(2, R.layout.mtrl_auto_complete_simple_item);
        this.f242n = typedArrayC0.getDimensionPixelOffset(1, R.dimen.mtrl_exposed_dropdown_menu_popup_elevation);
        this.f243o = typedArrayC0.getColor(3, 0);
        this.f244p = k9.a.E(context2, typedArrayC0, 4);
        this.f239k = (AccessibilityManager) context2.getSystemService("accessibility");
        y1 y1Var = new y1(context2, null, R.attr.listPopupWindowStyle, 0);
        this.f238j = y1Var;
        y1Var.C = true;
        b0 b0Var = y1Var.D;
        b0Var.setFocusable(true);
        y1Var.f1373s = this;
        b0Var.setInputMethodMode(2);
        y1Var.n(getAdapter());
        y1Var.f1374t = new s2(this, 1);
        if (typedArrayC0.hasValue(5)) {
            setSimpleItems(typedArrayC0.getResourceId(5, 0));
        }
        typedArrayC0.recycle();
    }

    public static void a(q qVar, Object obj) {
        qVar.setText(qVar.convertSelectionToString(obj), false);
    }

    public final TextInputLayout b() {
        for (ViewParent parent = getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof TextInputLayout) {
                return (TextInputLayout) parent;
            }
        }
        return null;
    }

    @Override // android.widget.TextView
    public CharSequence getHint() {
        TextInputLayout textInputLayoutB = b();
        return (textInputLayoutB == null || !textInputLayoutB.I) ? super.getHint() : textInputLayoutB.getHint();
    }

    public float getPopupElevation() {
        return this.f242n;
    }

    public int getSimpleItemSelectedColor() {
        return this.f243o;
    }

    public ColorStateList getSimpleItemSelectedRippleColor() {
        return this.f244p;
    }

    @Override // android.widget.AutoCompleteTextView, android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        TextInputLayout textInputLayoutB = b();
        if (textInputLayoutB != null && textInputLayoutB.I && super.getHint() == null && Build.MANUFACTURER.toLowerCase(Locale.ENGLISH).equals("meizu")) {
            setHint("");
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (View.MeasureSpec.getMode(i6) == Integer.MIN_VALUE) {
            int measuredWidth = getMeasuredWidth();
            ListAdapter adapter = getAdapter();
            TextInputLayout textInputLayoutB = b();
            int measuredWidth2 = 0;
            if (adapter != null && textInputLayoutB != null) {
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
                int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
                y1 y1Var = this.f238j;
                int iMin = Math.min(adapter.getCount(), Math.max(0, !y1Var.a() ? -1 : y1Var.f1363i.getSelectedItemPosition()) + 15);
                View view = null;
                int iMax = 0;
                for (int iMax2 = Math.max(0, iMin - 15); iMax2 < iMin; iMax2++) {
                    int itemViewType = adapter.getItemViewType(iMax2);
                    if (itemViewType != measuredWidth2) {
                        view = null;
                        measuredWidth2 = itemViewType;
                    }
                    view = adapter.getView(iMax2, view, textInputLayoutB);
                    if (view.getLayoutParams() == null) {
                        view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
                    }
                    view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                    iMax = Math.max(iMax, view.getMeasuredWidth());
                }
                Drawable background = y1Var.getBackground();
                if (background != null) {
                    Rect rect = this.f240l;
                    background.getPadding(rect);
                    iMax += rect.left + rect.right;
                }
                measuredWidth2 = textInputLayoutB.getEndIconView().getMeasuredWidth() + iMax;
            }
            setMeasuredDimension(Math.min(Math.max(measuredWidth, measuredWidth2), View.MeasureSpec.getSize(i6)), getMeasuredHeight());
        }
    }

    @Override // android.widget.AutoCompleteTextView
    public <T extends ListAdapter & Filterable> void setAdapter(T t10) {
        super.setAdapter(t10);
        this.f238j.n(getAdapter());
    }

    @Override // android.widget.AutoCompleteTextView
    public void setOnItemSelectedListener(AdapterView.OnItemSelectedListener onItemSelectedListener) {
        super.setOnItemSelectedListener(onItemSelectedListener);
        this.f238j.f1375u = getOnItemSelectedListener();
    }

    @Override // android.widget.TextView
    public void setRawInputType(int i6) {
        super.setRawInputType(i6);
        TextInputLayout textInputLayoutB = b();
        if (textInputLayoutB != null) {
            textInputLayoutB.q();
        }
    }

    public void setSimpleItemSelectedColor(int i6) {
        this.f243o = i6;
        if (getAdapter() instanceof p) {
            ((p) getAdapter()).a();
        }
    }

    public void setSimpleItemSelectedRippleColor(ColorStateList colorStateList) {
        this.f244p = colorStateList;
        if (getAdapter() instanceof p) {
            ((p) getAdapter()).a();
        }
    }

    public void setSimpleItems(int i6) {
        setSimpleItems(getResources().getStringArray(i6));
    }

    @Override // android.widget.AutoCompleteTextView
    public final void showDropDown() {
        AccessibilityManager accessibilityManager = this.f239k;
        if (accessibilityManager == null || !accessibilityManager.isTouchExplorationEnabled()) {
            super.showDropDown();
        } else {
            this.f238j.q();
        }
    }

    public void setSimpleItems(String[] strArr) {
        setAdapter(new p(this, getContext(), this.f241m, strArr));
    }
}
