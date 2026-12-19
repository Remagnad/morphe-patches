package q4;

import com.android.homescreen.settings.BnrSetupActivity;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes.dex */
public final class l extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ BnrSetupActivity f20553e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(BnrSetupActivity bnrSetupActivity) {
        super(0);
        this.f20553e = bnrSetupActivity;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.f20553e.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return ((gl.q) ((j8.u) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), j8.u.class))).f12337a;
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }
}
