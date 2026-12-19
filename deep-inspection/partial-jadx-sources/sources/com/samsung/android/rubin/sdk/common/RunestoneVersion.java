package com.samsung.android.rubin.sdk.common;

import android.content.Context;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneVersion {
    public static final Companion Companion = new Companion(null);
    public static final String NOT_INSTALLED = "0.0.0.0";
    public static final long NOT_INSTALLED_CODE = 0;
    public static final String RUNESTONE_PACKAGE = "com.samsung.android.rubin.app";
    private final d appVersion$delegate;
    private final d appVersionCode$delegate;
    private final d logger$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public RunestoneVersion(Context context) {
        k.m(context, "ctx");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.logger$delegate = k.F(RunestoneVersion$special$$inlined$inject$1.INSTANCE);
        this.appVersion$delegate = k.G(new RunestoneVersion$appVersion$2(context, this));
        this.appVersionCode$delegate = k.G(new RunestoneVersion$appVersionCode$2(context, this));
    }

    public static /* synthetic */ void getAppVersionCode$annotations() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final a getLogger() {
        return (a) this.logger$delegate.getValue();
    }

    public final String getAppVersion() {
        return (String) this.appVersion$delegate.getValue();
    }

    public final long getAppVersionCode() {
        return ((Number) this.appVersionCode$delegate.getValue()).longValue();
    }
}
