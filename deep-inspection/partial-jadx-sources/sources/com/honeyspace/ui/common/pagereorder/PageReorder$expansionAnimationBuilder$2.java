package com.honeyspace.ui.common.pagereorder;

import com.honeyspace.ui.common.animation.SpringAnimationBuilder;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PageReorder$expansionAnimationBuilder$2 extends k implements um.a {
    final /* synthetic */ PageReorder this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageReorder$expansionAnimationBuilder$2(PageReorder pageReorder) {
        super(0);
        this.this$0 = pageReorder;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final SpringAnimationBuilder mo181invoke() {
        return new SpringAnimationBuilder(this.this$0.getContext()).setStiffness(200.0f).setDampingRatio(0.5f).setMinimumVisibleChange(0.002f);
    }
}
