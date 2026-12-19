package s2;

import android.os.Handler;
import androidx.preference.Preference;
import androidx.preference.PreferenceGroup;

/* JADX INFO: loaded from: classes.dex */
public final class r implements j {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PreferenceGroup f21902e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ androidx.preference.b f21903h;

    public r(androidx.preference.b bVar, PreferenceGroup preferenceGroup) {
        this.f21903h = bVar;
        this.f21902e = preferenceGroup;
    }

    @Override // s2.j
    public final boolean d(Preference preference) {
        this.f21902e.e0(Integer.MAX_VALUE);
        androidx.preference.b bVar = this.f21903h;
        Handler handler = bVar.f3081l;
        androidx.activity.e eVar = bVar.f3082m;
        handler.removeCallbacks(eVar);
        handler.post(eVar);
        return true;
    }
}
