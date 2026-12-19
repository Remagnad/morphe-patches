package f9;

import android.content.Context;
import android.hardware.devicestate.DeviceStateManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Runnable f10697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10698b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final DeviceStateManager f10699c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SharedFlow f10700d;

    @Inject
    public s(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "spaceScope");
        this.f10698b = "FoldStateManager";
        this.f10699c = new DeviceStateManager();
        this.f10700d = FlowKt.shareIn(FlowKt.callbackFlow(new r(context, this, null)), coroutineScope, SharingStarted.Companion.getEagerly(), 1);
    }
}
