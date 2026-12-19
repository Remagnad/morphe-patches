package com.samsung.android.rubin.sdk.util;

import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class BundleExtensionFunctionKt$parseBundle$$inlined$inject$1 extends k implements a {
    public static final BundleExtensionFunctionKt$parseBundle$$inlined$inject$1 INSTANCE = new BundleExtensionFunctionKt$parseBundle$$inlined$inject$1();

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt$parseBundle$$inlined$inject$1$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final RunestoneLogger mo181invoke() throws NotRegisteredException {
            try {
                Object obj = RunestoneSdkSL.moduleMap.get(RunestoneLogger.class);
                if (obj != null) {
                    return (RunestoneLogger) obj;
                }
                throw new NullPointerException("null cannot be cast to non-null type com.samsung.android.rubin.sdk.common.RunestoneLogger");
            } catch (Exception e3) {
                String message = e3.getMessage();
                if (message == null) {
                    message = "";
                }
                throw new NotRegisteredException(message);
            }
        }
    }

    public BundleExtensionFunctionKt$parseBundle$$inlined$inject$1() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final a mo181invoke() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        return AnonymousClass1.INSTANCE;
    }
}
