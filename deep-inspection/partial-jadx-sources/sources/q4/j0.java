package q4;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.ui.common.dump.SettingsDataSourceEntryPoint;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class j0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ k0 f20543e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(k0 k0Var) {
        super(0);
        this.f20543e = k0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return ((SettingsDataSourceEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.f20543e.f20551f, 0, 1, null), SettingsDataSourceEntryPoint.class)).getSettingsDataSource();
    }
}
