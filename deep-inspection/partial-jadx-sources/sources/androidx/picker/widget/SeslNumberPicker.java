package androidx.picker.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.text.Editable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityNodeProvider;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public class SeslNumberPicker extends LinearLayout {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final w0 f2484h = new w0();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final e1 f2485e;

    public static class CustomEditText extends EditText {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f2486e;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f2487h;

        public CustomEditText(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.f2486e = "";
        }

        @Override // android.widget.TextView, android.view.View
        public final void onDraw(Canvas canvas) {
            canvas.translate(0.0f, this.f2487h);
            super.onDraw(canvas);
        }

        @Override // android.widget.TextView
        public final void onEditorAction(int i6) {
            super.onEditorAction(i6);
            if (i6 == 6) {
                clearFocus();
            }
        }

        @Override // android.view.View
        public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            AccessibilityManager accessibilityManager = (AccessibilityManager) getContext().getSystemService("accessibility");
            Method methodD = k9.c.D("android.view.accessibility.AccessibilityManager", "semIsScreenReaderEnabled", new Class[0]);
            if ((methodD == null || accessibilityManager == null) ? true : ((Boolean) k9.c.m0(accessibilityManager, methodD, new Object[0])).booleanValue()) {
                accessibilityNodeInfo.setText(getText());
                accessibilityNodeInfo.setTooltipText(this.f2486e);
                return;
            }
            CharSequence text = getText();
            if (!this.f2486e.equals("")) {
                if (TextUtils.isEmpty(text)) {
                    text = ", " + this.f2486e;
                } else {
                    text = text.toString() + ", " + this.f2486e;
                }
            }
            accessibilityNodeInfo.setText(text);
        }

        @Override // android.view.View
        public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
            int size = accessibilityEvent.getText().size();
            super.onPopulateAccessibilityEvent(accessibilityEvent);
            int size2 = accessibilityEvent.getText().size();
            if (size2 > size) {
                accessibilityEvent.getText().remove(size2 - 1);
            }
            Editable text = getText();
            if (!TextUtils.isEmpty(text)) {
                accessibilityEvent.getText().add(text);
            }
            accessibilityEvent.setContentDescription(this.f2486e);
        }
    }

    public SeslNumberPicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
        this.f2485e = new e1(this, context, attributeSet);
    }

    public static s0 getTwoDigitFormatter() {
        return f2484h;
    }

    public final void a(int i6, int i10) {
        setMeasuredDimension(i6, i10);
    }

    public final void b(int i6, int i10) {
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void computeScroll() {
        this.f2485e.d();
    }

    @Override // android.view.View
    public final int computeVerticalScrollExtent() {
        return this.f2485e.e();
    }

    @Override // android.view.View
    public final int computeVerticalScrollOffset() {
        return this.f2485e.B;
    }

    @Override // android.view.View
    public final int computeVerticalScrollRange() {
        return this.f2485e.f();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        e1 e1Var = this.f2485e;
        return e1Var.f2559g0 && !e1Var.f2556e0 ? super.dispatchHoverEvent(motionEvent) : e1Var.g(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.f2485e.h(keyEvent)) {
            return true;
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEventPreIme(KeyEvent keyEvent) {
        e1 e1Var = this.f2485e;
        boolean z2 = false;
        if (e1Var.f0) {
            EditText editText = e1Var.f2555e;
            boolean zHasFocus = editText.hasFocus();
            LinearLayout linearLayout = e1Var.f2662b;
            if ((zHasFocus || (!e1Var.f0 && ((SeslNumberPicker) linearLayout).hasFocus())) && keyEvent.getKeyCode() == 4 && keyEvent.getAction() == 0) {
                e1Var.f2580r = true;
                InputMethodManager inputMethodManager = (InputMethodManager) e1Var.f2661a.getSystemService("input_method");
                if (inputMethodManager != null && inputMethodManager.isActive(editText)) {
                    inputMethodManager.hideSoftInputFromWindow(((SeslNumberPicker) linearLayout).getWindowToken(), 0);
                    editText.setVisibility(4);
                }
                e1Var.W(false);
                z2 = true;
            } else {
                e1Var.f2580r = false;
            }
        }
        if (z2) {
            return true;
        }
        return super.dispatchKeyEventPreIme(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        this.f2485e.i(motionEvent);
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTrackballEvent(MotionEvent motionEvent) {
        this.f2485e.j(motionEvent);
        return super.dispatchTrackballEvent(motionEvent);
    }

    @Override // android.view.View
    public AccessibilityNodeProvider getAccessibilityNodeProvider() {
        e1 e1Var = this.f2485e;
        return e1Var.f2559g0 && !e1Var.f2556e0 ? super.getAccessibilityNodeProvider() : e1Var.n();
    }

    public String[] getDisplayedValues() {
        return this.f2485e.f2568l;
    }

    public EditText getEditText() {
        return this.f2485e.f2555e;
    }

    public int[] getEnableStateSet() {
        return LinearLayout.ENABLED_STATE_SET;
    }

    public int getMaxValue() {
        return this.f2485e.f2572n;
    }

    public int getMinValue() {
        return this.f2485e.f2570m;
    }

    public int getPaintFlags() {
        return this.f2485e.o();
    }

    public int getValue() {
        return this.f2485e.f2574o;
    }

    public boolean getWrapSelectorWheel() {
        return this.f2485e.P;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f2485e.x();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f2485e.y();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f2485e.z();
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onDraw(Canvas canvas) {
        e1 e1Var = this.f2485e;
        if (e1Var.f2559g0 && !e1Var.f2556e0) {
            super.onDraw(canvas);
        } else {
            e1Var.A(canvas);
        }
    }

    @Override // android.view.View
    public final void onFocusChanged(boolean z2, int i6, Rect rect) {
        this.f2485e.B(z2);
        super.onFocusChanged(z2, i6, rect);
    }

    @Override // android.view.View
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        if (this.f2485e.C(motionEvent)) {
            return true;
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        this.f2485e.D(accessibilityEvent);
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.f2485e.E(motionEvent);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        this.f2485e.F(z2);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        this.f2485e.G(i6, i10);
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        this.f2485e.H(accessibilityEvent);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        return this.f2485e.J(motionEvent);
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        super.onWindowFocusChanged(z2);
        this.f2485e.K(z2);
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i6) {
        this.f2485e.getClass();
        super.onWindowVisibilityChanged(i6);
    }

    @Override // android.view.View
    public final boolean performClick() {
        e1 e1Var = this.f2485e;
        if (e1Var.f2559g0 && !e1Var.f2556e0) {
            return super.performClick();
        }
        if (!super.performClick() && e1Var.f0) {
            e1Var.n0();
        }
        return true;
    }

    @Override // android.view.View
    public final boolean performLongClick() {
        if (super.performLongClick()) {
            return true;
        }
        this.f2485e.M();
        return true;
    }

    @Override // android.view.View
    public final void scrollBy(int i6, int i10) {
        this.f2485e.Q(i10);
    }

    public void setCustomIntervalValue(int i6) {
        this.f2485e.f2576p = i6;
    }

    public void setCustomNumberPickerIdleColor(int i6) {
        this.f2485e.S(i6);
    }

    public void setCustomNumberPickerScrollColor(int i6) {
        this.f2485e.T(i6);
    }

    public void setDateUnit(int i6) {
        this.f2485e.U(i6);
    }

    public void setDisplayedValues(String[] strArr) {
        this.f2485e.V(strArr);
    }

    public void setEditTextMode(boolean z2) {
        this.f2485e.W(z2);
    }

    public void setEditTextModeEnabled(boolean z2) {
        e1 e1Var = this.f2485e;
        if (e1Var.f0 == z2 || z2) {
            return;
        }
        if (e1Var.f2559g0) {
            e1Var.W(false);
        }
        e1Var.f2555e.setAccessibilityDelegate(null);
        e1Var.f0 = z2;
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        this.f2485e.X(z2);
    }

    public void setErrorToastMessage(String str) {
        this.f2485e.Y(str);
    }

    public void setFormatter(s0 s0Var) {
        e1 e1Var = this.f2485e;
        if (s0Var == e1Var.f2586u) {
            return;
        }
        e1Var.f2586u = s0Var;
        e1Var.s();
        e1Var.r0();
    }

    public void setMaxInputLength(int i6) {
        this.f2485e.a0(i6);
    }

    public void setMaxValue(int i6) {
        this.f2485e.b0(i6);
    }

    public void setMinValue(int i6) {
        this.f2485e.c0(i6);
    }

    public void setOnEditTextModeChangedListener(t0 t0Var) {
        this.f2485e.f2584t = t0Var;
    }

    public void setOnLongPressUpdateInterval(long j10) {
    }

    public void setOnScrollListener(u0 u0Var) {
        this.f2485e.getClass();
    }

    public void setOnValueChangedListener(v0 v0Var) {
        this.f2485e.f2582s = v0Var;
    }

    public void setPaintFlags(int i6) {
        this.f2485e.e0(i6);
    }

    public void setPickerContentDescription(String str) {
        this.f2485e.f0(str);
    }

    public void setSkipValuesOnLongPressEnabled(boolean z2) {
    }

    public void setSubTextSize(float f10) {
        this.f2485e.getClass();
    }

    public void setSubTextTypeface(Typeface typeface) {
        this.f2485e.g0(typeface);
    }

    public void setTextSize(float f10) {
        this.f2485e.h0(f10);
    }

    public void setTextTypeface(Typeface typeface) {
        this.f2485e.i0(typeface);
    }

    public void setValue(int i6) {
        this.f2485e.j0(i6);
    }

    public void setWrapSelectorWheel(boolean z2) {
        this.f2485e.l0(z2);
    }
}
