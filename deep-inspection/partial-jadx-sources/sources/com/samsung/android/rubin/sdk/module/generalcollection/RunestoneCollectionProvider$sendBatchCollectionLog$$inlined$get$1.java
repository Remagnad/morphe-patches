package com.samsung.android.rubin.sdk.module.generalcollection;

import android.content.Context;
import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1 extends k implements a {
    public static final RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1 INSTANCE = new RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1();

    public RunestoneCollectionProvider$sendBatchCollectionLog$$inlined$get$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Context mo181invoke() throws NotRegisteredException {
        try {
            Object obj = RunestoneSdkSL.moduleMap.get(Context.class);
            if (obj != null) {
                return (Context) obj;
            }
            throw new NullPointerException("null cannot be cast to non-null type android.content.Context");
        } catch (Exception e3) {
            String message = e3.getMessage();
            if (message == null) {
                message = "";
            }
            throw new NotRegisteredException(message);
        }
    }
}
