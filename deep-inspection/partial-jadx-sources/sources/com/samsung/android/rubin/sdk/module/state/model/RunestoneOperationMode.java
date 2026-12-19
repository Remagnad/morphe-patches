package com.samsung.android.rubin.sdk.module.state.model;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum RunestoneOperationMode {
    ACCOUNT,
    DEVICE,
    ORIGINAL,
    UNAVAILABLE;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final RunestoneOperationMode getMode$sdk_release(boolean z2, boolean z3) {
            if (z2 && z3) {
                return RunestoneOperationMode.ACCOUNT;
            }
            if (!z2 && z3) {
                return RunestoneOperationMode.DEVICE;
            }
            if (!z2 || z3) {
                return (z2 || z3) ? RunestoneOperationMode.UNAVAILABLE : RunestoneOperationMode.UNAVAILABLE;
            }
            return RunestoneOperationMode.ORIGINAL;
        }
    }
}
