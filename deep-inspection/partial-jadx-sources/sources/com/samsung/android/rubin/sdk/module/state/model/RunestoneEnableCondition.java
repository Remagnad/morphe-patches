package com.samsung.android.rubin.sdk.module.state.model;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum RunestoneEnableCondition {
    ACCOUNT_NOT_SIGNED_IN,
    USER_NOT_CONSENT_TO_COLLECT_DATA,
    USER_NOT_ENABLE_RUBIN_IN_DEVICE,
    CRITICAL_UPDATE_NEEDED,
    OK,
    UNKNOWN;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final RunestoneEnableCondition fromString(String str) {
            k.m(str, "eventName");
            RunestoneEnableCondition runestoneEnableCondition = RunestoneEnableCondition.UNKNOWN;
            try {
                return RunestoneEnableCondition.valueOf(str);
            } catch (IllegalArgumentException | NullPointerException unused) {
                return runestoneEnableCondition;
            }
        }
    }
}
