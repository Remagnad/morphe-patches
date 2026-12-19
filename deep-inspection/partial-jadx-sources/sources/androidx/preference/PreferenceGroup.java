package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.AbsSavedState;
import androidx.activity.e;
import androidx.collection.k;
import java.util.ArrayList;
import java.util.Collections;
import s2.d0;
import s2.q;
import s2.z;

/* JADX INFO: loaded from: classes.dex */
public abstract class PreferenceGroup extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final k f3039d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final Handler f3040e0;
    public final ArrayList f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f3041g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f3042h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f3043i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f3044j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final e f3045k0;

    public PreferenceGroup(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.f3039d0 = new k();
        this.f3040e0 = new Handler(Looper.getMainLooper());
        this.f3041g0 = true;
        this.f3042h0 = 0;
        this.f3043i0 = false;
        this.f3044j0 = Integer.MAX_VALUE;
        this.f3045k0 = new e(14, this);
        this.f0 = new ArrayList();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21878i, i6, i10);
        this.f3041g0 = typedArrayObtainStyledAttributes.getBoolean(2, typedArrayObtainStyledAttributes.getBoolean(2, true));
        if (typedArrayObtainStyledAttributes.hasValue(1)) {
            e0(typedArrayObtainStyledAttributes.getInt(1, typedArrayObtainStyledAttributes.getInt(1, Integer.MAX_VALUE)));
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void X(Preference preference) {
        long jLongValue;
        if (this.f0.contains(preference)) {
            return;
        }
        if (preference.f2984s != null) {
            PreferenceGroup preferenceGroup = this;
            while (true) {
                PreferenceGroup preferenceGroup2 = preferenceGroup.R;
                if (preferenceGroup2 == null) {
                    break;
                } else {
                    preferenceGroup = preferenceGroup2;
                }
            }
            String str = preference.f2984s;
            if (preferenceGroup.Y(str) != null) {
                Log.e("PreferenceGroup", "Found duplicated key: \"" + str + "\". This can cause unintended behaviour, please use unique keys for every preference.");
            }
        }
        if (preference.f2978m == Integer.MAX_VALUE) {
            if (this.f3041g0) {
                int i6 = this.f3042h0;
                this.f3042h0 = i6 + 1;
                preference.O(i6);
            }
            if (preference instanceof PreferenceGroup) {
                ((PreferenceGroup) preference).f3041g0 = this.f3041g0;
            }
        }
        int iBinarySearch = Collections.binarySearch(this.f0, preference);
        if (iBinarySearch < 0) {
            iBinarySearch = (iBinarySearch * (-1)) - 1;
        }
        boolean zU = U();
        if (preference.D == zU) {
            preference.D = !zU;
            preference.r(preference.U());
            preference.q();
        }
        synchronized (this) {
            this.f0.add(iBinarySearch, preference);
        }
        z zVar = this.f2973h;
        String str2 = preference.f2984s;
        if (str2 == null || !this.f3039d0.containsKey(str2)) {
            synchronized (zVar) {
                jLongValue = zVar.f21917b;
                zVar.f21917b = 1 + jLongValue;
            }
        } else {
            jLongValue = ((Long) this.f3039d0.get(str2)).longValue();
            this.f3039d0.remove(str2);
        }
        preference.f2974i = jLongValue;
        preference.f2975j = true;
        try {
            preference.t(zVar);
            preference.f2975j = false;
            if (preference.R != null) {
                throw new IllegalStateException("This preference already has a parent. You must remove the existing parent before assigning a new one.");
            }
            preference.R = this;
            if (this.f3043i0) {
                preference.s();
            }
            b bVar = this.P;
            if (bVar != null) {
                Handler handler = bVar.f3081l;
                e eVar = bVar.f3082m;
                handler.removeCallbacks(eVar);
                handler.post(eVar);
            }
        } catch (Throwable th2) {
            preference.f2975j = false;
            throw th2;
        }
    }

    public final Preference Y(CharSequence charSequence) {
        Preference preferenceY;
        if (charSequence == null) {
            throw new IllegalArgumentException("Key cannot be null");
        }
        if (TextUtils.equals(this.f2984s, charSequence)) {
            return this;
        }
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Preference preferenceZ = Z(i6);
            if (TextUtils.equals(preferenceZ.f2984s, charSequence)) {
                return preferenceZ;
            }
            if ((preferenceZ instanceof PreferenceGroup) && (preferenceY = ((PreferenceGroup) preferenceZ).Y(charSequence)) != null) {
                return preferenceY;
            }
        }
        return null;
    }

    public final Preference Z(int i6) {
        return (Preference) this.f0.get(i6);
    }

    public final int a0() {
        return this.f0.size();
    }

    public final void b0() {
        synchronized (this) {
            ArrayList arrayList = this.f0;
            int size = arrayList.size();
            while (true) {
                size--;
                if (size < 0) {
                    break;
                } else {
                    d0((Preference) arrayList.get(0));
                }
            }
        }
        b bVar = this.P;
        if (bVar != null) {
            Handler handler = bVar.f3081l;
            e eVar = bVar.f3082m;
            handler.removeCallbacks(eVar);
            handler.post(eVar);
        }
    }

    @Override // androidx.preference.Preference
    public final void c(Bundle bundle) {
        super.c(bundle);
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Z(i6).c(bundle);
        }
    }

    public final void c0(Preference preference) {
        d0(preference);
        b bVar = this.P;
        if (bVar != null) {
            Handler handler = bVar.f3081l;
            e eVar = bVar.f3082m;
            handler.removeCallbacks(eVar);
            handler.post(eVar);
        }
    }

    public final boolean d0(Preference preference) {
        boolean zRemove;
        synchronized (this) {
            try {
                preference.W();
                if (preference.R == this) {
                    preference.R = null;
                }
                zRemove = this.f0.remove(preference);
                if (zRemove) {
                    String str = preference.f2984s;
                    if (str != null) {
                        this.f3039d0.put(str, Long.valueOf(preference.h()));
                        this.f3040e0.removeCallbacks(this.f3045k0);
                        this.f3040e0.post(this.f3045k0);
                    }
                    if (this.f3043i0) {
                        preference.w();
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return zRemove;
    }

    public final void e0(int i6) {
        if (i6 != Integer.MAX_VALUE && !n()) {
            Log.e("PreferenceGroup", getClass().getSimpleName().concat(" should have a key defined if it contains an expandable preference"));
        }
        this.f3044j0 = i6;
    }

    @Override // androidx.preference.Preference
    public final void f(Bundle bundle) {
        super.f(bundle);
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Z(i6).f(bundle);
        }
    }

    @Override // androidx.preference.Preference
    public final void r(boolean z2) {
        super.r(z2);
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Preference preferenceZ = Z(i6);
            if (preferenceZ.D == z2) {
                preferenceZ.D = !z2;
                preferenceZ.r(preferenceZ.U());
                preferenceZ.q();
            }
        }
    }

    @Override // androidx.preference.Preference
    public final void s() {
        super.s();
        this.f3043i0 = true;
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Z(i6).s();
        }
    }

    @Override // androidx.preference.Preference
    public final void w() {
        W();
        this.f3043i0 = false;
        int iA0 = a0();
        for (int i6 = 0; i6 < iA0; i6++) {
            Z(i6).w();
        }
    }

    @Override // androidx.preference.Preference
    public final void y(Parcelable parcelable) {
        if (!parcelable.getClass().equals(q.class)) {
            super.y(parcelable);
            return;
        }
        q qVar = (q) parcelable;
        this.f3044j0 = qVar.f21901e;
        super.y(qVar.getSuperState());
    }

    @Override // androidx.preference.Preference
    public final Parcelable z() {
        this.S = true;
        return new q(AbsSavedState.EMPTY_STATE, this.f3044j0);
    }

    public PreferenceGroup(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 0);
    }
}
