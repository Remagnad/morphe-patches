package com.honeyspace.gesture.presentation;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListView$windowBounds$2 extends k implements um.a {
    final /* synthetic */ Context $context;
    final /* synthetic */ GestureTaskListView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GestureTaskListView$windowBounds$2(Context context, GestureTaskListView gestureTaskListView) {
        super(0);
        this.$context = context;
        this.this$0 = gestureTaskListView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(this.this$0.getWindowContext());
    }
}
