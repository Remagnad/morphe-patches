package com.google.gson.internal;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class t extends v {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Method f5766b;

    public t(Method method) {
        this.f5766b = method;
    }

    @Override // com.google.gson.internal.v
    public final Object b(Class cls) {
        v.a(cls);
        return this.f5766b.invoke(null, cls, Object.class);
    }
}
