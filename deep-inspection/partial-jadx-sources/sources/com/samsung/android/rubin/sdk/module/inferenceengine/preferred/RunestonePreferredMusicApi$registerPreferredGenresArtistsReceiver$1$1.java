package com.samsung.android.rubin.sdk.module.inferenceengine.preferred;

import com.samsung.android.rubin.sdk.common.OnRunestoneEventReceiver;
import kotlin.jvm.internal.j;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public /* synthetic */ class RunestonePreferredMusicApi$registerPreferredGenresArtistsReceiver$1$1 extends j implements a {
    public RunestonePreferredMusicApi$registerPreferredGenresArtistsReceiver$1$1(Object obj) {
        super(0, obj, OnRunestoneEventReceiver.class, "onReceived", "onReceived()V");
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        invoke();
        return n.f17980a;
    }

    public final void invoke() {
        ((OnRunestoneEventReceiver) this.receiver).onReceived();
    }
}
