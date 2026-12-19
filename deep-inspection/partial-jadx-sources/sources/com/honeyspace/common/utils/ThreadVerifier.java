package com.honeyspace.common.utils;

import android.os.Looper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ThreadVerifier {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final boolean isSameLooper(Looper looper) {
            return k.d(Looper.myLooper(), looper);
        }

        public final void assertNonMainThread() {
        }
    }
}
