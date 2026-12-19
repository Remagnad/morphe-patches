package com.samsung.android.rubin.sdk.common;

import android.content.Context;
import cn.n;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;
import nm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class AppVersionKt {
    private static final AppVersion UNKNOWN_VERSION = new AppVersion("9999.9999");

    public static final <T> T getLatestModule(List<? extends Class<?>> list, String str, Object... objArr) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        T next;
        Constructor<?>[] constructors;
        Constructor constructor;
        k.m(list, "<this>");
        k.m(str, "runestoneVersion");
        k.m(objArr, "args");
        AppVersion appVersion = new AppVersion(str);
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            Class cls = (Class) it.next();
            AppVersion runestoneVersion = getRunestoneVersion(cls);
            if (runestoneVersion == null) {
                runestoneVersion = getUNKNOWN_VERSION();
            }
            arrayList.add(new RunestoneModule(cls, runestoneVersion));
        }
        ArrayList arrayList2 = new ArrayList();
        for (T t10 : arrayList) {
            if (((RunestoneModule) t10).getVersion().compareTo(appVersion) <= 0) {
                arrayList2.add(t10);
            }
        }
        Iterator<T> it2 = arrayList2.iterator();
        if (it2.hasNext()) {
            next = it2.next();
            if (it2.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    T next2 = it2.next();
                    AppVersion version2 = ((RunestoneModule) next2).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next2;
                        version = version2;
                    }
                } while (it2.hasNext());
            }
        } else {
            next = (T) null;
        }
        RunestoneModule runestoneModule = next;
        Class<?> clazz = runestoneModule != null ? runestoneModule.getClazz() : null;
        if (clazz != null && (constructors = clazz.getConstructors()) != null && (constructor = (Constructor) j.f1(constructors)) != null) {
            constructor.newInstance(Arrays.copyOf(objArr, objArr.length));
        }
        k.Y();
        throw null;
    }

    public static final AppVersion getRunestoneVersion(Class<?> cls) {
        k.m(cls, "<this>");
        RequireRunestone requireRunestone = (RequireRunestone) cls.getAnnotation(RequireRunestone.class);
        if (requireRunestone != null) {
            return new AppVersion(requireRunestone.version());
        }
        return null;
    }

    public static final AppVersion getUNKNOWN_VERSION() {
        return UNKNOWN_VERSION;
    }

    public static final <T> T getLatestModule(List<? extends Class<?>> list, Context context, Object... objArr) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        T next;
        Constructor<?>[] constructors;
        Constructor constructor;
        k.m(list, "<this>");
        k.m(context, "ctx");
        k.m(objArr, "args");
        String appVersion = new RunestoneVersion(context).getAppVersion();
        Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
        AppVersion appVersion2 = new AppVersion(appVersion);
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            Class cls = (Class) it.next();
            AppVersion runestoneVersion = getRunestoneVersion(cls);
            if (runestoneVersion == null) {
                runestoneVersion = getUNKNOWN_VERSION();
            }
            arrayList.add(new RunestoneModule(cls, runestoneVersion));
        }
        ArrayList arrayList2 = new ArrayList();
        for (T t10 : arrayList) {
            if (((RunestoneModule) t10).getVersion().compareTo(appVersion2) <= 0) {
                arrayList2.add(t10);
            }
        }
        Iterator<T> it2 = arrayList2.iterator();
        if (it2.hasNext()) {
            next = it2.next();
            if (it2.hasNext()) {
                AppVersion version = ((RunestoneModule) next).getVersion();
                do {
                    T next2 = it2.next();
                    AppVersion version2 = ((RunestoneModule) next2).getVersion();
                    if (version.compareTo(version2) < 0) {
                        next = next2;
                        version = version2;
                    }
                } while (it2.hasNext());
            }
        } else {
            next = (T) null;
        }
        RunestoneModule runestoneModule = next;
        Class<?> clazz = runestoneModule != null ? runestoneModule.getClazz() : null;
        if (clazz != null && (constructors = clazz.getConstructors()) != null && (constructor = (Constructor) j.f1(constructors)) != null) {
            constructor.newInstance(Arrays.copyOf(objArrCopyOf, objArrCopyOf.length));
        }
        k.Y();
        throw null;
    }
}
