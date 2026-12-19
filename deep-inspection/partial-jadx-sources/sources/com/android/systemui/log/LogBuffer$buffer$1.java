package com.android.systemui.log;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class LogBuffer$buffer$1 extends k implements a {
    public static final LogBuffer$buffer$1 INSTANCE = new LogBuffer$buffer$1();

    public LogBuffer$buffer$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final LogMessageImpl mo181invoke() {
        return LogMessageImpl.Factory.create();
    }
}
