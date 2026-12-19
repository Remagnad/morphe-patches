package com.samsung.android.rubin.sdk.common.servicelocator;

import java.util.HashMap;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneSdkSL$inject$1$invoke$$inlined$get$1 extends k implements a {
    public static final RunestoneSdkSL$inject$1$invoke$$inlined$get$1 INSTANCE = new RunestoneSdkSL$inject$1$invoke$$inlined$get$1();

    public RunestoneSdkSL$inject$1$invoke$$inlined$get$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final T mo181invoke() throws NotRegisteredException {
        try {
            HashMap unused = RunestoneSdkSL.moduleMap;
            gi.k.Y();
            throw null;
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
