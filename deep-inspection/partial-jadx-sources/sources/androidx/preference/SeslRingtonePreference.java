package androidx.preference;

import android.content.Context;
import android.content.Intent;
import android.content.res.TypedArray;
import android.net.Uri;
import android.text.TextUtils;
import android.util.AttributeSet;
import com.sec.android.app.launcher.R;
import gi.k;
import s2.d0;
import s2.z;

/* JADX INFO: loaded from: classes.dex */
public class SeslRingtonePreference extends Preference {
    public SeslRingtonePreference(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, R.attr.ringtonePreferenceStyle, 0);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d0.f21880k, R.attr.ringtonePreferenceStyle, 0);
        typedArrayObtainStyledAttributes.getInt(0, 1);
        typedArrayObtainStyledAttributes.getBoolean(1, true);
        typedArrayObtainStyledAttributes.getBoolean(2, true);
        this.f2985t = new Intent("android.intent.action.RINGTONE_PICKER");
        k.H();
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // androidx.preference.Preference
    public final void B(Object obj, boolean z2) {
        String str = (String) obj;
        if (z2 || TextUtils.isEmpty(str)) {
            return;
        }
        Uri uri = Uri.parse(str);
        E(uri != null ? uri.toString() : "");
    }

    @Override // androidx.preference.Preference
    public final void t(z zVar) {
        super.t(zVar);
    }

    @Override // androidx.preference.Preference
    public final Object x(TypedArray typedArray, int i6) {
        return typedArray.getString(i6);
    }

    public SeslRingtonePreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }
}
