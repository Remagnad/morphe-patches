package com.samsung.android.rubin.sdk.module.inferenceengine.commuting.model;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum CommutingState {
    FINISH_COMMUTING,
    CANCELLED_COMMUTING,
    COMMUTING_TO_WORK,
    COMMUTING_TO_SCHOOL,
    COMMUTING_TO_HOME,
    UNKNOWN;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final CommutingState fromString(String str) {
            k.m(str, "eventName");
            try {
                return CommutingState.valueOf(str);
            } catch (IllegalArgumentException unused) {
                return CommutingState.UNKNOWN;
            }
        }
    }
}
