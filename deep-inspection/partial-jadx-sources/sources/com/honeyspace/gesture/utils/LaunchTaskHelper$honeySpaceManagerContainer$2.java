package com.honeyspace.gesture.utils;

import h8.y2;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class LaunchTaskHelper$honeySpaceManagerContainer$2 extends k implements a {
    final /* synthetic */ LaunchTaskHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LaunchTaskHelper$honeySpaceManagerContainer$2(LaunchTaskHelper launchTaskHelper) {
        super(0);
        this.this$0 = launchTaskHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final y2 mo181invoke() {
        return (y2) this.this$0.honeySpaceManagerContainerProvider.get();
    }
}
