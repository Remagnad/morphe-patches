package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum CommutingTimeState {
    BEFORE_COMMUTING_TO_WORK_TIME,
    BEFORE_COMMUTING_TO_SCHOOL_TIME,
    BEFORE_COMMUTING_TO_HOME_TIME,
    UNKNOWN;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final CommutingTimeState fromString(String str) {
            k.m(str, "eventName");
            try {
                return CommutingTimeState.valueOf(str);
            } catch (IllegalArgumentException unused) {
                return CommutingTimeState.UNKNOWN;
            }
        }
    }
}
