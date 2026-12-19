package com.honeyspace.ui.common.entity;

import androidx.lifecycle.Lifecycle;
import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyPot$observeUiLifecycle$1$1 extends k implements a {
    final /* synthetic */ Lifecycle $lifecycle;
    final /* synthetic */ UiLifecycleObserver $observer;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyPot$observeUiLifecycle$1$1(Lifecycle lifecycle, UiLifecycleObserver uiLifecycleObserver) {
        super(0);
        this.$lifecycle = lifecycle;
        this.$observer = uiLifecycleObserver;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m157invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m157invoke() {
        this.$lifecycle.removeObserver(this.$observer);
    }
}
