package com.samsung.android.rubin.sdk.common.servicelocator;

import android.content.ContentResolver;
import android.content.Context;
import android.os.Looper;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import gi.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class InjectorKt {
    public static final void d(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        ((RunestoneLogger) aVar.mo181invoke()).d(str);
    }

    public static final void e(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        ((RunestoneLogger) aVar.mo181invoke()).e(str);
    }

    public static final ContentResolver getContentResolver(a aVar) {
        k.m(aVar, "<this>");
        ContentResolver contentResolver = ((Context) aVar.mo181invoke()).getContentResolver();
        k.l(contentResolver, "this().contentResolver");
        return contentResolver;
    }

    public static final Looper getMainLooper(a aVar) {
        k.m(aVar, "<this>");
        Looper mainLooper = ((Context) aVar.mo181invoke()).getMainLooper();
        k.l(mainLooper, "this().mainLooper");
        return mainLooper;
    }

    public static final void i(a aVar, String str) {
        k.m(aVar, "<this>");
        k.m(str, "msg");
        ((RunestoneLogger) aVar.mo181invoke()).i(str);
    }
}
