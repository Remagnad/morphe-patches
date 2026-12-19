package com.honeyspace.transition;

import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class ShellTransitionManager$factory$2 extends k implements um.a {
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$factory$2(ShellTransitionManager shellTransitionManager) {
        super(0);
        this.this$0 = shellTransitionManager;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ShellAnimationDelegateFactory mo181invoke() {
        return new ShellAnimationDelegateFactory(this.this$0.context, this.this$0.getScreenMgr(), this.this$0.getTransitionParams(), this.this$0.widgetConfigInfoHolder);
    }
}
