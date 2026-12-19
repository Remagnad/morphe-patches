package com.android.systemui.unfold.progress;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldRemoteFilter$processedProgress$1 extends k implements a {
    public static final UnfoldRemoteFilter$processedProgress$1 INSTANCE = new UnfoldRemoteFilter$processedProgress$1();

    public UnfoldRemoteFilter$processedProgress$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final String mo181invoke() {
        return UnfoldRemoteFilterKt.TAG + "#filtered_progress";
    }
}
