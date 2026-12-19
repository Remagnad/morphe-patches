package androidx.preference;

import android.content.Context;
import android.text.TextUtils;
import com.honeyspace.common.performance.FrameChecker;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import k9.c;
import s2.c0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends Preference {

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final long f3075d0;

    public a(Context context, ArrayList arrayList, long j10) {
        super(context);
        this.M = R.layout.expand_button;
        J(c.E(this.f2972e, R.drawable.ic_arrow_down_24dp));
        this.f2982q = R.drawable.ic_arrow_down_24dp;
        R(R.string.expand_button_title);
        O(999);
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        CharSequence string = null;
        while (it.hasNext()) {
            Preference preference = (Preference) it.next();
            CharSequence charSequence = preference.f2980o;
            boolean z2 = preference instanceof PreferenceGroup;
            if (z2 && !TextUtils.isEmpty(charSequence)) {
                arrayList2.add((PreferenceGroup) preference);
            }
            if (arrayList2.contains(preference.R)) {
                if (z2) {
                    arrayList2.add((PreferenceGroup) preference);
                }
            } else if (!TextUtils.isEmpty(charSequence)) {
                string = string == null ? charSequence : this.f2972e.getString(R.string.summary_collapsed_preference_list, string, charSequence);
            }
        }
        Q(string);
        this.f3075d0 = j10 + FrameChecker.TIME_CONVERT_MS_TO_NS;
    }

    @Override // androidx.preference.Preference
    public final long h() {
        return this.f3075d0;
    }

    @Override // androidx.preference.Preference
    public final void u(c0 c0Var) {
        super.u(c0Var);
        c0Var.f21863j = false;
    }
}
