package com.honeyspace.ui.common.pageindicator;

import kotlin.jvm.internal.k;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class PageIndicatorView$updateState$1$1 extends k implements a {
    final /* synthetic */ PageIndicatorView this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageIndicatorView$updateState$1$1(PageIndicatorView pageIndicatorView) {
        super(0);
        this.this$0 = pageIndicatorView;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public /* bridge */ /* synthetic */ Object mo181invoke() {
        m166invoke();
        return n.f17980a;
    }

    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m166invoke() {
        this.this$0.drawLayoutWithMarkers();
        if (this.this$0.currentIndex == this.this$0.homeIndex) {
            PageIndicatorView pageIndicatorView = this.this$0;
            pageIndicatorView.setHomeMarker(pageIndicatorView.currentIndex);
        }
        PageIndicatorView pageIndicatorView2 = this.this$0;
        pageIndicatorView2.setActiveMarker(pageIndicatorView2.currentIndex);
    }
}
