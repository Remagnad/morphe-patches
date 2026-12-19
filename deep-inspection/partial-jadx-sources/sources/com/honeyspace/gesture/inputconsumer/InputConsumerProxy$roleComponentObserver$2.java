package com.honeyspace.gesture.inputconsumer;

import com.honeyspace.gesture.utils.RoleComponentObserver;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class InputConsumerProxy$roleComponentObserver$2 extends k implements um.a {
    final /* synthetic */ InputConsumerProxy this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InputConsumerProxy$roleComponentObserver$2(InputConsumerProxy inputConsumerProxy) {
        super(0);
        this.this$0 = inputConsumerProxy;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final RoleComponentObserver mo181invoke() {
        return this.this$0.getRoleComponentObserverProvider().get();
    }
}
