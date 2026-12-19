package androidx.preference;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.AbsSavedState;
import android.view.View;
import android.widget.TextView;
import s2.g0;

/* JADX INFO: loaded from: classes.dex */
public abstract class TwoStatePreference extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f3071d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public CharSequence f3072e0;
    public CharSequence f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f3073g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f3074h0;

    public TwoStatePreference(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0, 0);
    }

    @Override // androidx.preference.Preference
    public final void A(Object obj) {
        if (obj == null) {
            obj = Boolean.FALSE;
        }
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        if (V()) {
            zBooleanValue = this.f2973h.c().getBoolean(this.f2984s, zBooleanValue);
        }
        X(zBooleanValue);
    }

    @Override // androidx.preference.Preference
    public final boolean U() {
        boolean z2;
        if (this.f3074h0) {
            z2 = this.f3071d0;
        } else {
            z2 = !this.f3071d0;
        }
        return z2 || super.U();
    }

    public final void X(boolean z2) {
        boolean z3 = this.f3071d0 != z2;
        if (z3 || !this.f3073g0) {
            this.f3071d0 = z2;
            this.f3073g0 = true;
            if (V()) {
                boolean z9 = !z2;
                if (V()) {
                    z9 = this.f2973h.c().getBoolean(this.f2984s, z9);
                }
                if (z2 != z9) {
                    SharedPreferences.Editor editorB = this.f2973h.b();
                    editorB.putBoolean(this.f2984s, z2);
                    if (!this.f2973h.f21920e) {
                        editorB.apply();
                    }
                }
            }
            if (z3) {
                r(U());
                q();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0030  */
    /* JADX WARN: Code duplicated, block: B:20:0x003a  */
    /* JADX WARN: Code duplicated, block: B:23:0x0041  */
    /* JADX WARN: Code duplicated, block: B:26:0x0049  */
    /* JADX WARN: Code duplicated, block: B:28:? A[RETURN, SYNTHETIC] */
    public final void Y(View view) {
        boolean z2;
        int i6;
        CharSequence charSequenceM;
        if (view instanceof TextView) {
            TextView textView = (TextView) view;
            if (!this.f3071d0 || TextUtils.isEmpty(this.f3072e0)) {
                if (this.f3071d0 || TextUtils.isEmpty(this.f0)) {
                    z2 = true;
                } else {
                    textView.setText(this.f0);
                }
                if (z2) {
                    charSequenceM = m();
                    if (!TextUtils.isEmpty(charSequenceM)) {
                        textView.setText(charSequenceM);
                        z2 = false;
                    }
                }
                i6 = z2 ? 8 : 0;
                if (i6 != textView.getVisibility()) {
                    textView.setVisibility(i6);
                }
            }
            textView.setText(this.f3072e0);
            z2 = false;
            if (z2) {
                charSequenceM = m();
                if (!TextUtils.isEmpty(charSequenceM)) {
                    textView.setText(charSequenceM);
                    z2 = false;
                }
            }
            if (z2) {
            }
            if (i6 != textView.getVisibility()) {
                textView.setVisibility(i6);
            }
        }
    }

    @Override // androidx.preference.Preference
    public void v() {
        boolean z2 = !this.f3071d0;
        if (a(Boolean.valueOf(z2))) {
            X(z2);
        }
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return Boolean.valueOf(typedArray.getBoolean(i6, false));
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(g0.class)) {
            super.y(parcelable);
            return;
        }
        g0 g0Var = (g0) parcelable;
        super.y(g0Var.getSuperState());
        X(g0Var.f21894e);
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        g0 g0Var = new g0(absSavedState);
        g0Var.f21894e = this.f3071d0;
        return g0Var;
    }

    public TwoStatePreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
    }
}
