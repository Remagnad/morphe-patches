package com.samsung.android.gtscell.utils;

import gi.k;
import mm.g;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsJsonHelper {
    public static final GtsJsonHelper INSTANCE = new GtsJsonHelper();
    private static final double JSON_VERSION = 1.0d;

    private GtsJsonHelper() {
    }

    public final <T> T fromJson(String str, Class<T> cls) {
        T t10;
        k.n(str, "json");
        k.n(cls, "classOfT");
        try {
            com.google.gson.k kVar = new com.google.gson.k();
            kVar.b();
            kVar.f5791j = true;
            t10 = (T) kVar.a().c(str, cls);
        } catch (Throwable th2) {
            t10 = (T) a.n(th2);
        }
        if (t10 instanceof g) {
            return null;
        }
        return t10;
    }

    public final <T> String toJson(T t10) {
        com.google.gson.k kVar = new com.google.gson.k();
        kVar.b();
        kVar.f5791j = true;
        String strG = kVar.a().g(t10);
        k.i(strG, "builder.create().toJson(src)");
        return strG;
    }
}
