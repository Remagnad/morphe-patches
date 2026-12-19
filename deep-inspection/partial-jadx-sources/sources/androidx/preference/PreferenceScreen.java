package androidx.preference;

import android.content.Context;
import android.util.AttributeSet;
import com.sec.android.app.launcher.R;
import k9.c;
import s2.x;

/* JADX INFO: loaded from: classes.dex */
public final class PreferenceScreen extends PreferenceGroup {

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final boolean f3048l0;

    public PreferenceScreen(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, c.v(context, R.attr.preferenceScreenStyle, android.R.attr.preferenceScreenStyle), 0);
        this.f3048l0 = true;
    }

    @Override // androidx.preference.Preference
    public final void v() {
        x xVar;
        if (this.f2985t != null || this.f2986u != null || a0() == 0 || (xVar = this.f2973h.f21925j) == null) {
            return;
        }
        xVar.a();
    }
}
