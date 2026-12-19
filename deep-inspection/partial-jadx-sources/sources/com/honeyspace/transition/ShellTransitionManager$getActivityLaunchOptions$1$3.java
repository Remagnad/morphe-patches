package com.honeyspace.transition;

import kotlin.jvm.internal.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class ShellTransitionManager$getActivityLaunchOptions$1$3 extends k implements um.a {
    final /* synthetic */ ShellTransitionManager this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ShellTransitionManager$getActivityLaunchOptions$1$3(ShellTransitionManager shellTransitionManager) {
        super(0);
        this.this$0 = shellTransitionManager;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m126invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m126invoke() {
        ShellTransitionManager.OpeningTransitionInfo openTransitionInfo = this.this$0.getOpenTransitionInfo();
        MutableStateFlow<Boolean> animationOngoing = openTransitionInfo != null ? openTransitionInfo.getAnimationOngoing() : null;
        if (animationOngoing == null) {
            return;
        }
        animationOngoing.setValue(Boolean.FALSE);
    }
}
