package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.AbsSavedState;
import com.sec.android.app.launcher.R;
import s2.c;
import s2.d0;

/* JADX INFO: loaded from: classes.dex */
public class EditTextPreference extends DialogPreference {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public String f2940j0;

    public EditTextPreference(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6, 0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21872c, i6, 0);
        if (typedArrayObtainStyledAttributes.getBoolean(0, typedArrayObtainStyledAttributes.getBoolean(0, false))) {
            if (e2.b.f9184h == null) {
                e2.b.f9184h = new e2.b(3);
            }
            this.U = e2.b.f9184h;
            q();
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void A(Object obj) {
        X(l((String) obj));
    }

    @Override // androidx.preference.Preference
    public final boolean U() {
        return TextUtils.isEmpty(this.f2940j0) || super.U();
    }

    public final void X(String str) {
        boolean zU = U();
        this.f2940j0 = str;
        E(str);
        boolean zU2 = U();
        if (zU2 != zU) {
            r(zU2);
        }
        q();
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return typedArray.getString(i6);
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(c.class)) {
            super.y(parcelable);
            return;
        }
        c cVar = (c) parcelable;
        super.y(cVar.getSuperState());
        X(cVar.f21859e);
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        c cVar = new c(absSavedState);
        cVar.f21859e = this.f2940j0;
        return cVar;
    }

    public EditTextPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, k9.c.v(context, R.attr.editTextPreferenceStyle, android.R.attr.editTextPreferenceStyle));
    }
}
