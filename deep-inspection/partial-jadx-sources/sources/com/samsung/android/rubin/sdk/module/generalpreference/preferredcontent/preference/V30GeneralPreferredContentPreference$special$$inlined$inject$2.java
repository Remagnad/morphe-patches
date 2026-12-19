package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.preference;

import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.servicelocator.NotRegisteredException;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class V30GeneralPreferredContentPreference$special$$inlined$inject$2 extends k implements a {
    public static final V30GeneralPreferredContentPreference$special$$inlined$inject$2 INSTANCE = new V30GeneralPreferredContentPreference$special$$inlined$inject$2();

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.preference.V30GeneralPreferredContentPreference$special$$inlined$inject$2$1, reason: invalid class name */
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

    public V30GeneralPreferredContentPreference$special$$inlined$inject$2() {
        super(0);
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final a mo181invoke() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        return AnonymousClass1.INSTANCE;
    }
}
