package com.honeyspace.ui.common;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class MultiSelectPanel$saLogging$2 extends k implements um.a {
    final /* synthetic */ MultiSelectPanel this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public MultiSelectPanel$saLogging$2(MultiSelectPanel multiSelectPanel) {
        super(0);
        this.this$0 = multiSelectPanel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SALogging mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), SingletonEntryPoint.class)).getSALoggingHelper();
    }
}
