package s8;

import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.Bundle;
import android.os.IBinder;
import android.os.UserHandle;
import android.view.RemoteAnimationAdapter;
import android.view.RemoteAnimationTarget;
import android.window.RemoteTransition;
import com.android.internal.logging.InstanceId;
import com.honeyspace.common.log.LogTag;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class p extends com.android.wm.shell.splitscreen.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f22062e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public com.android.wm.shell.splitscreen.d f22063h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ com.android.wm.shell.splitscreen.d f22064i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f22065j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final o f22066k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f22067l;

    @Inject
    public p(CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "scope");
        com.android.wm.shell.splitscreen.a aVar = new com.android.wm.shell.splitscreen.a();
        this.f22062e = coroutineScope;
        this.f22063h = aVar;
        this.f22064i = aVar;
        this.f22065j = "SplitScreen";
        this.f22066k = new o(this);
        this.f22067l = new ArrayList();
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void G(PendingIntent pendingIntent, int i6, Intent intent, int i10, Bundle bundle, InstanceId instanceId) {
        this.f22064i.G(pendingIntent, i6, intent, i10, bundle, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void K(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        this.f22064i.K(pendingIntent, i6, bundle, i10, bundle2, i11, f10, remoteTransition, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void L(boolean z2) {
        this.f22064i.L(z2);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void O(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        this.f22064i.O(pendingIntent, i6, shortcutInfo, bundle, pendingIntent2, i10, shortcutInfo2, bundle2, i11, f10, remoteAnimationAdapter, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void T(int i6) {
        this.f22064i.T(i6);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void U(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        this.f22064i.U(shortcutInfo, bundle, i6, bundle2, i10, f10, remoteAnimationAdapter, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void W(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        this.f22064i.W(pendingIntent, i6, bundle, i10, bundle2, i11, f10, remoteAnimationAdapter, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void X(int i6) {
        this.f22064i.X(i6);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22064i.asBinder();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22065j;
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final RemoteAnimationTarget[] h(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        return this.f22064i.h(remoteAnimationTargetArr);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void j(int i6) {
        this.f22063h.j(i6);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void k(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        this.f22063h.k(i6, bundle, i10, bundle2, i11, f10, remoteTransition, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void l(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId) {
        this.f22064i.l(i6, bundle, i10, bundle2, i11, f10, remoteAnimationAdapter, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void n(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        this.f22064i.n(pendingIntent, i6, shortcutInfo, bundle, pendingIntent2, i10, shortcutInfo2, bundle2, i11, f10, remoteTransition, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final RemoteAnimationTarget[] o(RemoteAnimationTarget[] remoteAnimationTargetArr) {
        return this.f22064i.o(remoteAnimationTargetArr);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void p(String str, String str2, int i6, Bundle bundle, UserHandle userHandle, InstanceId instanceId) {
        this.f22064i.p(str, str2, i6, bundle, userHandle, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void q(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, Bundle bundle3, int i12, float f10, int i13, float f11, boolean z2, RemoteTransition remoteTransition, InstanceId instanceId) {
        this.f22063h.q(i6, bundle, i10, bundle2, i11, bundle3, i12, f10, i13, f11, z2, remoteTransition, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void r(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteTransition remoteTransition, InstanceId instanceId) {
        this.f22064i.r(shortcutInfo, bundle, i6, bundle2, i10, f10, remoteTransition, instanceId);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void s(com.android.wm.shell.splitscreen.g gVar) {
        gi.k.m(gVar, "listener");
        this.f22067l.remove(gVar);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void t(int i6, int i10, Bundle bundle) {
        this.f22064i.t(i6, i10, bundle);
    }

    @Override // com.android.wm.shell.splitscreen.d
    public final void z(com.android.wm.shell.splitscreen.g gVar) {
        gi.k.m(gVar, "listener");
        this.f22067l.add(gVar);
    }
}
