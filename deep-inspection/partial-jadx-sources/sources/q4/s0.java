package q4;

import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.sdk.HoneySpaceManager;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20584e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20585h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ s0(SettingsFragment settingsFragment, int i6) {
        super(0);
        this.f20584e = i6;
        this.f20585h = settingsFragment;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f20584e;
        SettingsFragment settingsFragment = this.f20585h;
        switch (i6) {
            case 0:
                return ((HoneySpaceManager) ((gl.q) ((z) settingsFragment.K.getValue())).f12438w1.get()).getHoneySharedData();
            default:
                return settingsFragment.requireContext().getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        }
    }
}
