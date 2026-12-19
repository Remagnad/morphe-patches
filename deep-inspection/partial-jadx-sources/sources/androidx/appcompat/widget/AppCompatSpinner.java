package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.ArrayAdapter;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class AppCompatSpinner extends Spinner {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int[] f796p = {R.attr.spinnerMode};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s f797e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f798h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e0 f799i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public SpinnerAdapter f800j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f801k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final n0 f802l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f803m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f804n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Rect f805o;

    /* JADX WARN: Code duplicated, block: B:25:0x0062 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:27:0x0065  */
    /* JADX WARN: Code duplicated, block: B:28:0x0093  */
    /* JADX WARN: Code duplicated, block: B:31:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:34:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:38:0x00cd  */
    public AppCompatSpinner(Context context, AttributeSet attributeSet) throws Throwable {
        Exception e3;
        TypedArray typedArrayObtainStyledAttributes;
        CharSequence[] textArray;
        SpinnerAdapter spinnerAdapter;
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.spinnerStyle);
        this.f805o = new Rect();
        h4.a(getContext(), this);
        int[] iArr = d.a.f8227x;
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, iArr, com.sec.android.app.launcher.R.attr.spinnerStyle, 0);
        this.f797e = new s(this);
        int resourceId = typedArrayObtainStyledAttributes2.getResourceId(4, 0);
        if (resourceId != 0) {
            this.f798h = new j.f(context, resourceId);
        } else {
            this.f798h = context;
        }
        int i6 = -1;
        TypedArray typedArray = null;
        try {
            typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f796p, com.sec.android.app.launcher.R.attr.spinnerStyle, 0);
            try {
                try {
                    if (typedArrayObtainStyledAttributes.hasValue(0)) {
                        i6 = typedArrayObtainStyledAttributes.getInt(0, 0);
                    }
                } catch (Exception e10) {
                    e3 = e10;
                    Log.i("AppCompatSpinner", "Could not read android:spinnerMode", e3);
                    if (typedArrayObtainStyledAttributes != null) {
                    }
                    if (i6 != 0) {
                        i0 i0Var = new i0(this);
                        this.f802l = i0Var;
                        i0Var.f1068i = typedArrayObtainStyledAttributes2.getString(2);
                    } else if (i6 == 1) {
                        l0 l0Var = new l0(this, this.f798h, attributeSet);
                        x2 x2VarM = x2.m(this.f798h, attributeSet, iArr, com.sec.android.app.launcher.R.attr.spinnerStyle);
                        this.f803m = x2VarM.f1357b.getLayoutDimension(3, -2);
                        this.f804n = l0Var.f1366l;
                        l0Var.H = typedArrayObtainStyledAttributes2.getString(2);
                        x2VarM.n();
                        this.f802l = l0Var;
                        this.f799i = new e0(this, this, l0Var);
                    }
                    textArray = typedArrayObtainStyledAttributes2.getTextArray(0);
                    if (textArray != null) {
                        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, textArray);
                        arrayAdapter.setDropDownViewResource(com.sec.android.app.launcher.R.layout.support_simple_spinner_dropdown_item);
                        setAdapter((SpinnerAdapter) arrayAdapter);
                    }
                    typedArrayObtainStyledAttributes2.recycle();
                    this.f801k = true;
                    spinnerAdapter = this.f800j;
                    if (spinnerAdapter != null) {
                        setAdapter(spinnerAdapter);
                        this.f800j = null;
                    }
                    this.f797e.d(attributeSet, com.sec.android.app.launcher.R.attr.spinnerStyle);
                }
            } catch (Throwable th2) {
                th = th2;
                typedArray = typedArrayObtainStyledAttributes;
                if (typedArray != null) {
                    typedArray.recycle();
                }
                throw th;
            }
        } catch (Exception e11) {
            e3 = e11;
            typedArrayObtainStyledAttributes = null;
        } catch (Throwable th3) {
            th = th3;
            if (typedArray != null) {
                typedArray.recycle();
            }
            throw th;
        }
        typedArrayObtainStyledAttributes.recycle();
        if (i6 != 0) {
            i0 i0Var2 = new i0(this);
            this.f802l = i0Var2;
            i0Var2.f1068i = typedArrayObtainStyledAttributes2.getString(2);
        } else if (i6 == 1) {
            l0 l0Var2 = new l0(this, this.f798h, attributeSet);
            x2 x2VarM2 = x2.m(this.f798h, attributeSet, iArr, com.sec.android.app.launcher.R.attr.spinnerStyle);
            this.f803m = x2VarM2.f1357b.getLayoutDimension(3, -2);
            this.f804n = l0Var2.f1366l;
            l0Var2.H = typedArrayObtainStyledAttributes2.getString(2);
            x2VarM2.n();
            this.f802l = l0Var2;
            this.f799i = new e0(this, this, l0Var2);
        }
        textArray = typedArrayObtainStyledAttributes2.getTextArray(0);
        if (textArray != null) {
            ArrayAdapter arrayAdapter2 = new ArrayAdapter(context, R.layout.simple_spinner_item, textArray);
            arrayAdapter2.setDropDownViewResource(com.sec.android.app.launcher.R.layout.support_simple_spinner_dropdown_item);
            setAdapter((SpinnerAdapter) arrayAdapter2);
        }
        typedArrayObtainStyledAttributes2.recycle();
        this.f801k = true;
        spinnerAdapter = this.f800j;
        if (spinnerAdapter != null) {
            setAdapter(spinnerAdapter);
            this.f800j = null;
        }
        this.f797e.d(attributeSet, com.sec.android.app.launcher.R.attr.spinnerStyle);
    }

    public final int a(SpinnerAdapter spinnerAdapter, Drawable drawable) {
        int i6 = 0;
        if (spinnerAdapter == null) {
            return 0;
        }
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 0);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 0);
        int iMax = Math.max(0, getSelectedItemPosition());
        int iMin = Math.min(spinnerAdapter.getCount(), iMax + 15);
        View view = null;
        int iMax2 = 0;
        for (int iMax3 = Math.max(0, iMax - (15 - (iMin - iMax))); iMax3 < iMin; iMax3++) {
            int itemViewType = spinnerAdapter.getItemViewType(iMax3);
            if (itemViewType != i6) {
                view = null;
                i6 = itemViewType;
            }
            view = spinnerAdapter.getView(iMax3, view, this);
            if (view.getLayoutParams() == null) {
                view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
            }
            view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
            iMax2 = Math.max(iMax2, view.getMeasuredWidth());
        }
        if (drawable == null) {
            return iMax2;
        }
        Rect rect = this.f805o;
        drawable.getPadding(rect);
        return iMax2 + rect.left + rect.right;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        s sVar = this.f797e;
        if (sVar != null) {
            sVar.a();
        }
    }

    @Override // android.widget.Spinner
    public int getDropDownHorizontalOffset() {
        n0 n0Var = this.f802l;
        return n0Var != null ? n0Var.b() : super.getDropDownHorizontalOffset();
    }

    @Override // android.widget.Spinner
    public int getDropDownVerticalOffset() {
        n0 n0Var = this.f802l;
        return n0Var != null ? n0Var.k() : super.getDropDownVerticalOffset();
    }

    @Override // android.widget.Spinner
    public int getDropDownWidth() {
        return this.f802l != null ? this.f803m : super.getDropDownWidth();
    }

    public final n0 getInternalPopup() {
        return this.f802l;
    }

    @Override // android.widget.Spinner
    public Drawable getPopupBackground() {
        n0 n0Var = this.f802l;
        return n0Var != null ? n0Var.getBackground() : super.getPopupBackground();
    }

    @Override // android.widget.Spinner
    public Context getPopupContext() {
        return this.f798h;
    }

    @Override // android.widget.Spinner
    public CharSequence getPrompt() {
        n0 n0Var = this.f802l;
        return n0Var != null ? n0Var.d() : super.getPrompt();
    }

    public ColorStateList getSupportBackgroundTintList() {
        s sVar = this.f797e;
        if (sVar != null) {
            return sVar.b();
        }
        return null;
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        s sVar = this.f797e;
        if (sVar != null) {
            return sVar.c();
        }
        return null;
    }

    @Override // android.widget.Spinner, android.widget.AdapterView, android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        n0 n0Var = this.f802l;
        if (n0Var == null || !n0Var.a()) {
            return;
        }
        n0Var.dismiss();
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        View selectedView = getSelectedView();
        StringBuilder sb2 = new StringBuilder();
        if (selectedView instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) selectedView;
            for (int i6 = 0; i6 < viewGroup.getChildCount(); i6++) {
                View childAt = viewGroup.getChildAt(i6);
                if (childAt instanceof TextView) {
                    TextView textView = (TextView) childAt;
                    if (sb2.length() == 0) {
                        sb2 = new StringBuilder(textView.getText());
                    } else {
                        sb2.append(" ");
                        sb2.append(textView.getText());
                    }
                }
            }
        } else if (selectedView instanceof TextView) {
            sb2 = new StringBuilder(((TextView) selectedView).getText());
        }
        accessibilityNodeInfo.setContentDescription(sb2.toString());
        accessibilityNodeInfo.setClassName(Spinner.class.getName());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iA;
        super.onMeasure(i6, i10);
        if (this.f802l == null || View.MeasureSpec.getMode(i6) != Integer.MIN_VALUE) {
            return;
        }
        getMeasuredWidth();
        if (getSelectedItemPosition() <= -1 || getSelectedItemPosition() >= getAdapter().getCount()) {
            iA = a(getAdapter(), getBackground());
        } else {
            SpinnerAdapter adapter = getAdapter();
            Drawable background = getBackground();
            iA = 0;
            if (adapter != null) {
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(0, 0);
                View view = adapter.getView(getSelectedItemPosition(), null, this);
                if (view.getLayoutParams() == null) {
                    view.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
                }
                view.measure(iMakeMeasureSpec, iMakeMeasureSpec2);
                int measuredWidth = view.getMeasuredWidth();
                if (background != null) {
                    Rect rect = this.f805o;
                    background.getPadding(rect);
                    iA = rect.left + rect.right + measuredWidth;
                } else {
                    iA = measuredWidth;
                }
            }
        }
        setMeasuredDimension(Math.min(iA, View.MeasureSpec.getSize(i6)), getMeasuredHeight());
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        ViewTreeObserver viewTreeObserver;
        m0 m0Var = (m0) parcelable;
        super.onRestoreInstanceState(m0Var.getSuperState());
        if (!m0Var.f1163e || (viewTreeObserver = getViewTreeObserver()) == null) {
            return;
        }
        viewTreeObserver.addOnGlobalLayoutListener(new k.e(2, this));
    }

    @Override // android.widget.Spinner, android.widget.AbsSpinner, android.view.View
    public final Parcelable onSaveInstanceState() {
        m0 m0Var = new m0(super.onSaveInstanceState());
        n0 n0Var = this.f802l;
        m0Var.f1163e = n0Var != null && n0Var.a();
        return m0Var;
    }

    @Override // android.widget.Spinner, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        e0 e0Var = this.f799i;
        if (e0Var == null || !e0Var.onTouch(this, motionEvent)) {
            return super.onTouchEvent(motionEvent);
        }
        return true;
    }

    @Override // android.widget.Spinner, android.view.View
    public final boolean performClick() {
        n0 n0Var = this.f802l;
        if (n0Var == null) {
            return super.performClick();
        }
        playSoundEffect(0);
        if (n0Var.a()) {
            return true;
        }
        n0Var.j(g0.b(this), g0.a(this));
        return true;
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
        s sVar = this.f797e;
        if (sVar != null) {
            sVar.e();
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        super.setBackgroundResource(i6);
        s sVar = this.f797e;
        if (sVar != null) {
            sVar.f(i6);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownHorizontalOffset(int i6) {
        n0 n0Var = this.f802l;
        if (n0Var == null) {
            super.setDropDownHorizontalOffset(i6);
        } else {
            n0Var.i(i6);
            n0Var.c(i6);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownVerticalOffset(int i6) {
        n0 n0Var = this.f802l;
        if (n0Var != null) {
            n0Var.g(i6);
        } else {
            super.setDropDownVerticalOffset(i6);
        }
    }

    @Override // android.widget.Spinner
    public void setDropDownWidth(int i6) {
        if (this.f802l != null) {
            this.f803m = i6;
        } else {
            super.setDropDownWidth(i6);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundDrawable(Drawable drawable) {
        n0 n0Var = this.f802l;
        if (n0Var != null) {
            n0Var.f(drawable);
        } else {
            super.setPopupBackgroundDrawable(drawable);
        }
    }

    @Override // android.widget.Spinner
    public void setPopupBackgroundResource(int i6) {
        setPopupBackgroundDrawable(k9.c.E(getPopupContext(), i6));
    }

    @Override // android.widget.Spinner
    public void setPrompt(CharSequence charSequence) {
        n0 n0Var = this.f802l;
        if (n0Var != null) {
            n0Var.e(charSequence);
        } else {
            super.setPrompt(charSequence);
        }
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        s sVar = this.f797e;
        if (sVar != null) {
            sVar.h(colorStateList);
        }
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        s sVar = this.f797e;
        if (sVar != null) {
            sVar.i(mode);
        }
    }

    @Override // android.widget.AdapterView
    public void setAdapter(SpinnerAdapter spinnerAdapter) {
        if (!this.f801k) {
            this.f800j = spinnerAdapter;
            return;
        }
        super.setAdapter(spinnerAdapter);
        n0 n0Var = this.f802l;
        if (n0Var != null) {
            Context context = this.f798h;
            if (context == null) {
                context = getContext();
            }
            n0Var.n(new j0(spinnerAdapter, context.getTheme()));
        }
    }
}
