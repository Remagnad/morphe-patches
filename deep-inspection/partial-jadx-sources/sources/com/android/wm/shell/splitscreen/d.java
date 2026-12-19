package com.android.wm.shell.splitscreen;

import android.app.PendingIntent;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.os.Bundle;
import android.os.IInterface;
import android.os.UserHandle;
import android.view.RemoteAnimationAdapter;
import android.view.RemoteAnimationTarget;
import android.window.RemoteTransition;
import com.android.internal.logging.InstanceId;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {
    void G(PendingIntent pendingIntent, int i6, Intent intent, int i10, Bundle bundle, InstanceId instanceId);

    void K(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId);

    void L(boolean z2);

    void O(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId);

    void T(int i6);

    void U(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId);

    void W(PendingIntent pendingIntent, int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId);

    void X(int i6);

    RemoteAnimationTarget[] h(RemoteAnimationTarget[] remoteAnimationTargetArr);

    void j(int i6);

    void k(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId);

    void l(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, float f10, RemoteAnimationAdapter remoteAnimationAdapter, InstanceId instanceId);

    void n(PendingIntent pendingIntent, int i6, ShortcutInfo shortcutInfo, Bundle bundle, PendingIntent pendingIntent2, int i10, ShortcutInfo shortcutInfo2, Bundle bundle2, int i11, float f10, RemoteTransition remoteTransition, InstanceId instanceId);

    RemoteAnimationTarget[] o(RemoteAnimationTarget[] remoteAnimationTargetArr);

    void p(String str, String str2, int i6, Bundle bundle, UserHandle userHandle, InstanceId instanceId);

    void q(int i6, Bundle bundle, int i10, Bundle bundle2, int i11, Bundle bundle3, int i12, float f10, int i13, float f11, boolean z2, RemoteTransition remoteTransition, InstanceId instanceId);

    void r(ShortcutInfo shortcutInfo, Bundle bundle, int i6, Bundle bundle2, int i10, float f10, RemoteTransition remoteTransition, InstanceId instanceId);

    void s(g gVar);

    void t(int i6, int i10, Bundle bundle);

    void z(g gVar);
}
