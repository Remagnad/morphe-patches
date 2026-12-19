package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.Checkable;
import android.widget.CompoundButton;
import k9.c;
import s2.c0;
import s2.d0;

/* JADX INFO: loaded from: classes.dex */
public class CheckBoxPreference extends TwoStatePreference {

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final s2.a f2931i0;

    public CheckBoxPreference(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6, 0);
        this.f2931i0 = new s2.a(this, 0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21870a, i6, 0);
        this.f3072e0 = c.e0(typedArrayObtainStyledAttributes, 5, 0);
        if (this.f3071d0) {
            q();
        }
        this.f0 = c.e0(typedArrayObtainStyledAttributes, 4, 1);
        if (!this.f3071d0) {
            q();
        }
        this.f3074h0 = typedArrayObtainStyledAttributes.getBoolean(3, typedArrayObtainStyledAttributes.getBoolean(2, false));
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void C(View view) {
        super.C(view);
        if (((AccessibilityManager) this.f2972e.getSystemService("accessibility")).isEnabled()) {
            Z(view.findViewById(R.id.checkbox));
            if (p()) {
                return;
            }
            Y(view.findViewById(R.id.summary));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void Z(View view) {
        boolean z2 = view instanceof CompoundButton;
        if (z2) {
            ((CompoundButton) view).setOnCheckedChangeListener(null);
        }
        if (view instanceof Checkable) {
            ((Checkable) view).setChecked(this.f3071d0);
        }
        if (z2) {
            ((CompoundButton) view).setOnCheckedChangeListener(this.f2931i0);
        }
    }

    @Override // androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        Z(c0Var.q(R.id.checkbox));
        Y(c0Var.q(R.id.summary));
    }

    public CheckBoxPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.v(context, com.sec.android.app.launcher.R.attr.checkBoxPreferenceStyle, R.attr.checkBoxPreferenceStyle));
    }
}
