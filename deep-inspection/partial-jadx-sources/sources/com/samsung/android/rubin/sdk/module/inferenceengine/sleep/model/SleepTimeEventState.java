package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model;

import gi.k;
import java.util.NoSuchElementException;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum SleepTimeEventState {
    BEFORE_BEDTIME("BEFORE_BEDTIME"),
    PROBABLY_ASLEEP("PROBABLY_ASLEEP"),
    BEFORE_WAKEUP_TIME("BEFORE_WAKEUP_TIME"),
    UNKNOWN("UNKNOWN");

    public static final Companion Companion = new Companion(null);
    private final String contractValue;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final SleepTimeEventState fromString(String str) {
            k.m(str, "eventName");
            try {
                for (SleepTimeEventState sleepTimeEventState : SleepTimeEventState.values()) {
                    if (k.d(sleepTimeEventState.getContractValue$sdk_release(), str)) {
                        return sleepTimeEventState;
                    }
                }
                throw new NoSuchElementException("Array contains no element matching the predicate.");
            } catch (IllegalArgumentException unused) {
                return SleepTimeEventState.UNKNOWN;
            } catch (NoSuchElementException unused2) {
                return SleepTimeEventState.UNKNOWN;
            }
        }
    }

    SleepTimeEventState(String str) {
        this.contractValue = str;
    }

    public final String getContractValue$sdk_release() {
        return this.contractValue;
    }
}
