package com.honeyspace.common.utils;

import android.content.res.Resources;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class NavigationSizeSource$androidResource$2 extends k implements um.a {
    final /* synthetic */ NavigationSizeSource this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NavigationSizeSource$androidResource$2(NavigationSizeSource navigationSizeSource) {
        super(0);
        this.this$0 = navigationSizeSource;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Resources mo181invoke() {
        return this.this$0.getWindowContext().createPackageContext("android", 0).getResources();
    }
}
