package q4;

import com.android.homescreen.settings.HomeScreenSettingsActivity;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class x extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HomeScreenSettingsActivity f20607e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(HomeScreenSettingsActivity homeScreenSettingsActivity) {
        super(0);
        this.f20607e = homeScreenSettingsActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.f20607e.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return (z) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), z.class);
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }
}
