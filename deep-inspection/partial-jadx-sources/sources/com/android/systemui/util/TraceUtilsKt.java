package com.android.systemui.util;

import android.os.Trace;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class TraceUtilsKt {
    public static final <T> T traceSection(String str, a aVar) {
        k.m(str, "tag");
        k.m(aVar, "block");
        if (!Trace.isTagEnabled(4096L)) {
            return (T) aVar.mo181invoke();
        }
        Trace.traceBegin(4096L, str);
        try {
            return (T) aVar.mo181invoke();
        } finally {
            Trace.traceEnd(4096L);
        }
    }
}
