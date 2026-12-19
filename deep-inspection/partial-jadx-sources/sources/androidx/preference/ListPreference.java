package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.AbsSavedState;
import com.sec.android.app.launcher.R;
import k9.c;
import s2.d;
import s2.d0;
import s2.l;

/* JADX INFO: loaded from: classes.dex */
public class ListPreference extends DialogPreference {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public CharSequence[] f2947j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public CharSequence[] f2948k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public String f2949l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public String f2950m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public boolean f2951n0;

    public ListPreference(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21873d, i6, i10);
        CharSequence[] textArray = typedArrayObtainStyledAttributes.getTextArray(2);
        this.f2947j0 = textArray == null ? typedArrayObtainStyledAttributes.getTextArray(0) : textArray;
        CharSequence[] textArray2 = typedArrayObtainStyledAttributes.getTextArray(3);
        this.f2948k0 = textArray2 == null ? typedArrayObtainStyledAttributes.getTextArray(1) : textArray2;
        int i11 = 4;
        if (typedArrayObtainStyledAttributes.getBoolean(4, typedArrayObtainStyledAttributes.getBoolean(4, false))) {
            if (e2.b.f9185i == null) {
                e2.b.f9185i = new e2.b(i11);
            }
            this.U = e2.b.f9185i;
            q();
        }
        typedArrayObtainStyledAttributes.recycle();
        TypedArray typedArrayObtainStyledAttributes2 = context.obtainStyledAttributes(attributeSet, d0.f21875f, i6, i10);
        this.f2950m0 = c.e0(typedArrayObtainStyledAttributes2, 35, 7);
        typedArrayObtainStyledAttributes2.recycle();
    }

    @Override // androidx.preference.Preference
    public final void A(Object obj) {
        a0(l((String) obj));
    }

    @Override // androidx.preference.Preference
    public final void Q(CharSequence charSequence) {
        super.Q(charSequence);
        if (charSequence == null) {
            this.f2950m0 = null;
        } else {
            this.f2950m0 = ((String) charSequence).toString();
        }
    }

    public final int X(String str) {
        CharSequence[] charSequenceArr;
        if (str == null || (charSequenceArr = this.f2948k0) == null) {
            return -1;
        }
        for (int length = charSequenceArr.length - 1; length >= 0; length--) {
            if (TextUtils.equals(this.f2948k0[length].toString(), str)) {
                return length;
            }
        }
        return -1;
    }

    public final CharSequence Y() {
        CharSequence[] charSequenceArr;
        int iX = X(this.f2949l0);
        if (iX < 0 || (charSequenceArr = this.f2947j0) == null) {
            return null;
        }
        return charSequenceArr[iX];
    }

    public final void Z(CharSequence[] charSequenceArr) {
        this.f2948k0 = charSequenceArr;
    }

    public final void a0(String str) {
        boolean z2 = !TextUtils.equals(this.f2949l0, str);
        if (z2 || !this.f2951n0) {
            this.f2949l0 = str;
            this.f2951n0 = true;
            E(str);
            if (z2) {
                q();
            }
        }
    }

    @Override // androidx.preference.Preference
    public final CharSequence m() {
        l lVar = this.U;
        if (lVar != null) {
            return ((e2.b) lVar).h(this);
        }
        CharSequence charSequenceY = Y();
        CharSequence charSequenceM = super.m();
        String str = this.f2950m0;
        if (str == null) {
            return charSequenceM;
        }
        Object[] objArr = new Object[1];
        if (charSequenceY == null) {
            charSequenceY = "";
        }
        objArr[0] = charSequenceY;
        String str2 = String.format(str, objArr);
        if (TextUtils.equals(str2, charSequenceM)) {
            return charSequenceM;
        }
        Log.w("ListPreference", "Setting a summary with a String formatting marker is no longer supported. You should use a SummaryProvider instead.");
        return str2;
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return typedArray.getString(i6);
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(d.class)) {
            super.y(parcelable);
            return;
        }
        d dVar = (d) parcelable;
        super.y(dVar.getSuperState());
        a0(dVar.f21869e);
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        d dVar = new d(absSavedState);
        dVar.f21869e = this.f2949l0;
        return dVar;
    }

    public ListPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.v(context, R.attr.dialogPreferenceStyle, android.R.attr.dialogPreferenceStyle), 0);
    }
}
