package com.honeyspace.gesture.session;

import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class Session$id$2 extends k implements um.a {
    final /* synthetic */ Session this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public Session$id$2(Session session) {
        super(0);
        this.this$0 = session;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        return Integer.valueOf(this.this$0.generateLogId());
    }
}
