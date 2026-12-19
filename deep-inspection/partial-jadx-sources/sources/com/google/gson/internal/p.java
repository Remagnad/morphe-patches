package com.google.gson.internal;

import java.lang.reflect.AccessibleObject;

/* JADX INFO: loaded from: classes.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final p f5748a;

    static {
        p nVar;
        if (f.f5720a >= 9) {
            try {
                nVar = new n(AccessibleObject.class.getDeclaredMethod("canAccess", Object.class));
            } catch (NoSuchMethodException unused) {
                nVar = null;
            }
        } else {
            nVar = null;
        }
        if (nVar == null) {
            nVar = new o();
        }
        f5748a = nVar;
    }

    public abstract boolean a(Object obj, AccessibleObject accessibleObject);
}
