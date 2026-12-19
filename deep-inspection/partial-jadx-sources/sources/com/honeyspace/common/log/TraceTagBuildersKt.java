package com.honeyspace.common.log;

import android.os.Trace;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import en.d;
import en.e;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class TraceTagBuildersKt {
    public static final <T> T withTrace(LogTag logTag, String str, um.a aVar) {
        k.m(logTag, "<this>");
        k.m(aVar, "block");
        if (str == null) {
            try {
                StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[2];
                str = stackTraceElement.getFileName() + PairAppsItem.DELIMITER_USER_ID + stackTraceElement.getLineNumber();
            } finally {
                Trace.endSection();
            }
        }
        Trace.beginSection(str);
        long jA = d.a();
        T t10 = (T) aVar.mo181invoke();
        LogTagBuildersKt.info(logTag, str + " took " + en.a.f(e.a(jA)) + " " + Thread.currentThread().getName());
        return t10;
    }

    public static Object withTrace$default(LogTag logTag, String str, um.a aVar, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = null;
        }
        k.m(logTag, "<this>");
        k.m(aVar, "block");
        if (str == null) {
            try {
                StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[2];
                str = stackTraceElement.getFileName() + PairAppsItem.DELIMITER_USER_ID + stackTraceElement.getLineNumber();
            } finally {
                Trace.endSection();
            }
        }
        Trace.beginSection(str);
        long jA = d.a();
        Object objMo181invoke = aVar.mo181invoke();
        LogTagBuildersKt.info(logTag, str + " took " + en.a.f(e.a(jA)) + " " + Thread.currentThread().getName());
        return objMo181invoke;
    }
}
