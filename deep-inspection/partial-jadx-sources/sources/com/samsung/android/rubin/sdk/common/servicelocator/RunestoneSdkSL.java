package com.samsung.android.rubin.sdk.common.servicelocator;

import android.content.Context;
import com.samsung.android.rubin.sdk.common.DefaultSDKLogger;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.condition.ChinaConditionRepository;
import com.samsung.android.rubin.sdk.common.condition.CscChinaRepository;
import com.samsung.android.rubin.sdk.common.condition.RunestoneLiteConditionRepository;
import com.samsung.android.rubin.sdk.common.condition.RunestoneLiteDeviceConditionRepository;
import com.samsung.android.rubin.sdk.module.state.RunestoneStateApi;
import java.util.HashMap;
import kotlin.jvm.internal.k;
import mm.d;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneSdkSL {
    public static final RunestoneSdkSL INSTANCE;
    private static final HashMap<Class<?>, Object> moduleMap;

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL$get$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements a {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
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

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL$init$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03311 extends k implements c {
        public static final C03311 INSTANCE = new C03311();

        public C03311() {
            super(1);
        }

        @Override // um.c
        public final RunestoneStateApi invoke(Context context) {
            gi.k.m(context, "ctx");
            return new RunestoneStateApi(context);
        }
    }

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL$inject$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03321 extends k implements a {
        public static final C03321 INSTANCE = new C03321();

        public C03321() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final a mo181invoke() {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            gi.k.Y();
            throw null;
        }
    }

    static {
        RunestoneSdkSL runestoneSdkSL = new RunestoneSdkSL();
        INSTANCE = runestoneSdkSL;
        moduleMap = new HashMap<>();
        runestoneSdkSL.init();
    }

    private RunestoneSdkSL() {
    }

    public final <T> a get() {
        gi.k.Y();
        throw null;
    }

    public final void init() {
        moduleMap.clear();
        setLogger(new DefaultSDKLogger());
        moduleMap.put(ChinaConditionRepository.class, new CscChinaRepository());
        moduleMap.put(RunestoneLiteConditionRepository.class, new RunestoneLiteDeviceConditionRepository());
        C03311 c03311 = C03311.INSTANCE;
        HashMap map = moduleMap;
        gi.k.k(c03311, "null cannot be cast to non-null type kotlin.Any");
        map.put(c.class, c03311);
    }

    public final <T> d inject() {
        gi.k.Y();
        throw null;
    }

    public final <T> void register(T t10) {
        HashMap unused = moduleMap;
        gi.k.Y();
        throw null;
    }

    public final void setLogger(RunestoneLogger runestoneLogger) {
        gi.k.m(runestoneLogger, "logger");
        moduleMap.put(RunestoneLogger.class, runestoneLogger);
    }
}
