package com.honeyspace.gesture.utils;

import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.HoneySystemController;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchTaskHelper$honeySystemController$2 extends k implements a {
    final /* synthetic */ LaunchTaskHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchTaskHelper$honeySystemController$2(LaunchTaskHelper launchTaskHelper) {
        super(0);
        this.this$0 = launchTaskHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final HoneySystemController mo181invoke() {
        return HoneySpaceUtility.DefaultImpls.getHoneySystemController$default(this.this$0.getHoneySpaceManagerContainer(), 0, 1, null);
    }
}
