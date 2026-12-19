package com.honeyspace.gesture.datasource;

import com.android.systemui.shared.system.ActivityManagerWrapper;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class TopTaskSource$am$2 extends k implements um.a {
    public static final TopTaskSource$am$2 INSTANCE = new TopTaskSource$am$2();

    public TopTaskSource$am$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ActivityManagerWrapper mo181invoke() {
        return ActivityManagerWrapper.getInstance();
    }
}
