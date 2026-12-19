package com.honeyspace.gesture.recentsanimation;

import android.view.RemoteAnimationTarget;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class LeashInfoManager$getLeashController$1$1$1 extends k implements um.c {
    final /* synthetic */ RemoteAnimationTarget $target;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LeashInfoManager$getLeashController$1$1$1(RemoteAnimationTarget remoteAnimationTarget) {
        super(1);
        this.$target = remoteAnimationTarget;
    }

    @Override // um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((LeashInfo) obj);
        return n.f17980a;
    }

    public final void invoke(LeashInfo leashInfo) {
        gi.k.m(leashInfo, "info");
        LeashInfoManagerKt.setLeashInfo(this.$target, leashInfo);
    }
}
