package androidx.preference;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.accessibility.AccessibilityManager;
import android.widget.Checkable;
import androidx.appcompat.widget.SwitchCompat;
import f.f;
import java.util.WeakHashMap;
import k9.c;
import s2.c0;
import s2.d0;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class SwitchPreferenceCompat extends TwoStatePreference {

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final s2.a f3065i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public CharSequence f3066j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public CharSequence f3067k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f3068l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f3069m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final f f3070n0;

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.f3065i0 = new s2.a(this, 2);
        this.f3069m0 = 0;
        this.f3070n0 = new f(this);
        this.f3068l0 = 0;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21883n, i6, i10);
        this.f3072e0 = c.e0(typedArrayObtainStyledAttributes, 7, 0);
        if (this.f3071d0) {
            q();
        }
        this.f0 = c.e0(typedArrayObtainStyledAttributes, 6, 1);
        if (!this.f3071d0) {
            q();
        }
        this.f3066j0 = c.e0(typedArrayObtainStyledAttributes, 9, 3);
        q();
        this.f3067k0 = c.e0(typedArrayObtainStyledAttributes, 8, 4);
        q();
        this.f3074h0 = typedArrayObtainStyledAttributes.getBoolean(5, typedArrayObtainStyledAttributes.getBoolean(2, false));
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void C(View view) {
        super.C(view);
        AccessibilityManager accessibilityManager = (AccessibilityManager) this.f2972e.getSystemService("accessibility");
        if (accessibilityManager == null || accessibilityManager.isEnabled()) {
            if (this.f3068l0 != 1) {
                a0(view.findViewById(R.id.switch_widget));
            }
            if (p()) {
                return;
            }
            Y(view.findViewById(R.id.summary));
        }
    }

    public final boolean Z(boolean z2, View view, SwitchCompat switchCompat) {
        return z2 != switchCompat.isChecked() && view.hasWindowFocus() && zn.a.N(null, view) && !view.isTemporarilyDetached();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void a0(View view) {
        boolean z2 = view instanceof SwitchCompat;
        if (z2) {
            ((SwitchCompat) view).setOnCheckedChangeListener(null);
        }
        if (view instanceof Checkable) {
            ((Checkable) view).setChecked(this.f3071d0);
        }
        if (z2) {
            SwitchCompat switchCompat = (SwitchCompat) view;
            switchCompat.setTextOn(this.f3066j0);
            switchCompat.setTextOff(this.f3067k0);
            switchCompat.setOnCheckedChangeListener(this.f3065i0);
            if (switchCompat.isClickable()) {
                switchCompat.setOnClickListener(this.f3070n0);
            }
            if (!p() || (this instanceof SeslSwitchPreferenceScreen)) {
                return;
            }
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(switchCompat, null);
            switchCompat.setClickable(false);
        }
    }

    @Override // androidx.preference.Preference
    public void u(c0 c0Var) {
        super.u(c0Var);
        if (this.f3068l0 != 1) {
            a0(c0Var.q(R.id.switch_widget));
        }
        Y(c0Var.q(R.id.summary));
    }

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet, int i6) {
        this(context, attributeSet, i6, 0);
    }

    public SwitchPreferenceCompat(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, com.sec.android.app.launcher.R.attr.switchPreferenceCompatStyle);
    }

    public SwitchPreferenceCompat(Context context) {
        this(context, null);
    }
}
