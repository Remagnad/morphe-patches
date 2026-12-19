package com.google.api.client.util;

import p7.k;

/* JADX INFO: loaded from: classes.dex */
public final class Throwables {
    private Throwables() {
    }

    public static RuntimeException propagate(Throwable th2) {
        k.a(th2);
        throw new RuntimeException(th2);
    }

    public static void propagateIfPossible(Throwable th2) {
        if (th2 != null) {
            k.a(th2);
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: X extends java.lang.Throwable */
    public static <X extends Throwable> void propagateIfPossible(Throwable th2, Class<X> cls) throws X {
        Object obj = k.f19746a;
        if (th2 != null && cls.isInstance(th2)) {
            throw cls.cast(th2);
        }
        if (th2 != null) {
            k.a(th2);
        }
    }
}
