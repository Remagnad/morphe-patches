package f9;

import android.hardware.devicestate.DeviceStateManager;

/* JADX INFO: loaded from: classes.dex */
public final class p extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ s f10671e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeviceStateManager.FoldStateListener f10672h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(s sVar, DeviceStateManager.FoldStateListener foldStateListener) {
        super(0);
        this.f10671e = sVar;
        this.f10672h = foldStateListener;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        invoke();
        return mm.n.f17980a;
    }

    public final void invoke() {
        this.f10671e.f10699c.unregisterCallback(this.f10672h);
    }
}
