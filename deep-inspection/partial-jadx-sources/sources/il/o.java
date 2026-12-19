package il;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.sec.android.app.launcher.bnr.SmartSwitchReceiver;
import dagger.hilt.EntryPoints;
import gl.q;
import j8.u;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ SmartSwitchReceiver f14588e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(SmartSwitchReceiver smartSwitchReceiver) {
        super(0);
        this.f14588e = smartSwitchReceiver;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.f14588e.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return ((q) ((u) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), u.class))).f12337a;
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }
}
