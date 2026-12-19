package com.samsung.android.rubin.sdk.module.inferenceengine.cooking.model;

import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public enum CookingState {
    COOKING,
    FINISH_COOKING,
    UNKNOWN;

    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final CookingState fromString(String str) {
            k.m(str, "eventName");
            try {
                return CookingState.valueOf(str);
            } catch (IllegalArgumentException unused) {
                return CookingState.UNKNOWN;
            }
        }
    }
}
