package androidx.picker.widget;

import android.R;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.TimePicker;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class SeslTimePicker extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a2 f2493e;

    public SeslTimePicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.timePickerStyle, 0);
        this.f2493e = new a2(this, context, attributeSet);
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        this.f2493e.e(accessibilityEvent);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray sparseArray) {
        dispatchThawSelfOnly(sparseArray);
    }

    @Override // android.view.View
    public int getBaseline() {
        return this.f2493e.f2502h.getBaseline();
    }

    public int getHour() {
        return this.f2493e.c();
    }

    public int getMinute() {
        return this.f2493e.f2503i.getValue();
    }

    @Override // android.view.View
    public final boolean isEnabled() {
        return this.f2493e.f2514t;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        a2 a2Var = this.f2493e;
        a2Var.getClass();
        a2Var.a(configuration.locale);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        this.f2493e.getClass();
        accessibilityEvent.setClassName(TimePicker.class.getName());
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        this.f2493e.getClass();
        accessibilityNodeInfo.setClassName(TimePicker.class.getName());
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int mode = View.MeasureSpec.getMode(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        a2 a2Var = this.f2493e;
        if (mode == Integer.MIN_VALUE) {
            i6 = View.MeasureSpec.makeMeasureSpec(a2Var.A, 1073741824);
        }
        if (mode2 == Integer.MIN_VALUE) {
            i10 = View.MeasureSpec.makeMeasureSpec(a2Var.B, 1073741824);
        }
        super.onMeasure(i6, i10);
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        this.f2493e.e(accessibilityEvent);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        View.BaseSavedState baseSavedState = (View.BaseSavedState) parcelable;
        super.onRestoreInstanceState(baseSavedState.getSuperState());
        a2 a2Var = this.f2493e;
        a2Var.getClass();
        y1 y1Var = (y1) baseSavedState;
        a2Var.f(y1Var.f2807e);
        a2Var.h(y1Var.f2808h);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        a2 a2Var = this.f2493e;
        a2Var.getClass();
        return new y1(parcelableOnSaveInstanceState, a2Var.c(), a2Var.f2503i.getValue());
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        super.requestLayout();
        a2 a2Var = this.f2493e;
        if (a2Var != null) {
            SeslNumberPicker seslNumberPicker = a2Var.f2504j;
            if (seslNumberPicker != null) {
                seslNumberPicker.requestLayout();
            }
            SeslNumberPicker seslNumberPicker2 = a2Var.f2502h;
            if (seslNumberPicker2 != null) {
                seslNumberPicker2.requestLayout();
            }
            SeslNumberPicker seslNumberPicker3 = a2Var.f2503i;
            if (seslNumberPicker3 != null) {
                seslNumberPicker3.requestLayout();
            }
        }
    }

    public void set5MinuteInterval(boolean z2) {
        a2 a2Var = this.f2493e;
        SeslNumberPicker seslNumberPicker = a2Var.f2503i;
        if (!z2) {
            seslNumberPicker.setCustomIntervalValue(5);
            return;
        }
        if (seslNumberPicker.getValue() >= 58) {
            int iC = a2Var.c();
            a2Var.f(iC == 23 ? 0 : iC + 1);
        }
        seslNumberPicker.setCustomIntervalValue(5);
        seslNumberPicker.f2485e.b(true);
        a2Var.C = 5;
    }

    public void setCustomTimePickerIdleColor(int i6) {
        a2 a2Var = this.f2493e;
        a2Var.f2502h.setCustomNumberPickerIdleColor(i6);
        a2Var.f2503i.setCustomNumberPickerIdleColor(i6);
        a2Var.f2504j.setCustomNumberPickerIdleColor(i6);
        a2Var.f2507m.setTextColor(i6);
        a2Var.f2782a.invalidate();
    }

    public void setCustomTimePickerScrollColor(int i6) {
        a2 a2Var = this.f2493e;
        a2Var.f2502h.setCustomNumberPickerScrollColor(i6);
        a2Var.f2503i.setCustomNumberPickerScrollColor(i6);
        a2Var.f2504j.setCustomNumberPickerScrollColor(i6);
        a2Var.f2507m.setTextColor(a2Var.f2783b.getResources().getColor(com.sec.android.app.launcher.R.color.sesl_number_picker_text_color_appwidget));
        a2Var.f2782a.invalidate();
    }

    public void setEditTextMode(boolean z2) {
        this.f2493e.g(z2);
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        super.setEnabled(z2);
        a2 a2Var = this.f2493e;
        a2Var.f2503i.setEnabled(z2);
        TextView textView = a2Var.f2507m;
        if (textView != null) {
            textView.setEnabled(z2);
        }
        a2Var.f2502h.setEnabled(z2);
        a2Var.f2504j.setEnabled(z2);
        a2Var.f2514t = z2;
    }

    public void setHour(int i6) {
        this.f2493e.f(k9.c.k(i6, 0, 23));
    }

    public void setIs24HourView(Boolean bool) {
        if (bool == null) {
            return;
        }
        boolean zBooleanValue = bool.booleanValue();
        a2 a2Var = this.f2493e;
        if (a2Var.f2498d == zBooleanValue) {
            return;
        }
        int iC = a2Var.c();
        a2Var.f2498d = zBooleanValue;
        a2Var.d();
        a2Var.k();
        a2Var.f(iC);
        a2Var.j();
    }

    public void setLocale(Locale locale) {
        this.f2493e.a(locale);
    }

    public void setMinute(int i6) {
        this.f2493e.h(k9.c.k(i6, 0, 59));
    }

    public void setOnEditTextModeChangedListener(v1 v1Var) {
        this.f2493e.getClass();
    }

    public void setOnTimeChangedListener(w1 w1Var) {
        this.f2493e.getClass();
    }
}
