package com.google.api.client.util;

import java.util.Iterator;
import p7.e;

/* JADX INFO: loaded from: classes.dex */
public final class Joiner {
    private final e wrapped;

    private Joiner(e eVar) {
        this.wrapped = eVar;
    }

    public static Joiner on(char c3) {
        return new Joiner(new e(String.valueOf(c3)));
    }

    public final String join(Iterable<?> iterable) {
        e eVar = this.wrapped;
        eVar.getClass();
        Iterator<?> it = iterable.iterator();
        StringBuilder sb2 = new StringBuilder();
        eVar.a(sb2, it);
        return sb2.toString();
    }
}
