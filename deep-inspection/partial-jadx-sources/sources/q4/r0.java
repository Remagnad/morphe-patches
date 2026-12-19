package q4;

import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class r0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20580e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(SettingsFragment settingsFragment) {
        super(0);
        this.f20580e = settingsFragment;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.f20580e.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return (z) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), z.class);
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }
}
