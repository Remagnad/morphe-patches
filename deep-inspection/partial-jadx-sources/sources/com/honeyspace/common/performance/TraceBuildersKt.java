package com.honeyspace.common.performance;

import android.os.Looper;
import android.view.Choreographer;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.util.function.BiConsumer;

/* JADX INFO: loaded from: classes.dex */
public final class TraceBuildersKt {
    private static final void error(String str) {
        LogTagBuildersKt.errorInfo("TraceBuilders", str);
    }

    public static final void setEnabledDebugCallback(Choreographer choreographer, boolean z2, BiConsumer<String, String> biConsumer, int i6, int i10) {
        k.m(choreographer, "<this>");
        k.m(biConsumer, "consumer");
        try {
            Class cls = Integer.TYPE;
            Choreographer.class.getDeclaredMethod("setEnabledDebugCallback", Boolean.TYPE, BiConsumer.class, cls, cls).invoke(choreographer, Boolean.valueOf(z2), biConsumer, Integer.valueOf(i6), Integer.valueOf(i10));
        } catch (Exception e3) {
            error("setEnabledDebugCallback: " + e3);
        }
    }

    public static final void setSlowLogThresholdMs(Looper looper, long j10, long j11) {
        k.m(looper, "<this>");
        try {
            Class cls = Long.TYPE;
            Looper.class.getDeclaredMethod("setSlowLogThresholdMs", cls, cls).invoke(looper, Long.valueOf(j10), Long.valueOf(j11));
        } catch (Exception e3) {
            error("setSlowLogThresholdMs: " + e3);
        }
    }

    public static final void setTraceTag(Looper looper, long j10) {
        k.m(looper, "<this>");
        try {
            Looper.class.getDeclaredMethod("setTraceTag", Long.TYPE).invoke(looper, Long.valueOf(j10));
        } catch (Exception e3) {
            error("setTraceTag: " + e3);
        }
    }
}
