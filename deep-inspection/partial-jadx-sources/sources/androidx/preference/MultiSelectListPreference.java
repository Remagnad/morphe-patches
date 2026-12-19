package androidx.preference;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.AbsSavedState;
import com.sec.android.app.launcher.R;
import java.util.HashSet;
import java.util.Set;
import k9.c;
import s2.d0;
import s2.f;

/* JADX INFO: loaded from: classes.dex */
public class MultiSelectListPreference extends DialogPreference {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final CharSequence[] f2958j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final CharSequence[] f2959k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final HashSet f2960l0;

    public MultiSelectListPreference(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6, 0);
        this.f2960l0 = new HashSet();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21874e, i6, 0);
        CharSequence[] textArray = typedArrayObtainStyledAttributes.getTextArray(2);
        this.f2958j0 = textArray == null ? typedArrayObtainStyledAttributes.getTextArray(0) : textArray;
        CharSequence[] textArray2 = typedArrayObtainStyledAttributes.getTextArray(3);
        this.f2959k0 = textArray2 == null ? typedArrayObtainStyledAttributes.getTextArray(1) : textArray2;
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void A(Object obj) {
        Set<String> stringSet = (Set) obj;
        if (V()) {
            stringSet = this.f2973h.c().getStringSet(this.f2984s, stringSet);
        }
        X(stringSet);
    }

    public final void X(Set set) {
        HashSet hashSet = this.f2960l0;
        hashSet.clear();
        hashSet.addAll(set);
        if (V()) {
            if (!set.equals(V() ? this.f2973h.c().getStringSet(this.f2984s, null) : null)) {
                SharedPreferences.Editor editorB = this.f2973h.b();
                editorB.putStringSet(this.f2984s, set);
                if (!this.f2973h.f21920e) {
                    editorB.apply();
                }
            }
        }
        q();
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        CharSequence[] textArray = typedArray.getTextArray(i6);
        HashSet hashSet = new HashSet();
        for (CharSequence charSequence : textArray) {
            hashSet.add(charSequence.toString());
        }
        return hashSet;
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(f.class)) {
            super.y(parcelable);
            return;
        }
        f fVar = (f) parcelable;
        super.y(fVar.getSuperState());
        X(fVar.f21888e);
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        AbsSavedState absSavedState = AbsSavedState.EMPTY_STATE;
        if (this.f2990z) {
            return absSavedState;
        }
        f fVar = new f(absSavedState);
        fVar.f21888e = this.f2960l0;
        return fVar;
    }

    public MultiSelectListPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.v(context, R.attr.dialogPreferenceStyle, android.R.attr.dialogPreferenceStyle));
    }
}
