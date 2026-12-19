package com.google.gson.internal;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class r extends v {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Method f5749b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f5750c;

    public r(Object obj, Method method) {
        this.f5749b = method;
        this.f5750c = obj;
    }

    @Override // com.google.gson.internal.v
    public final Object b(Class cls) {
        v.a(cls);
        return this.f5749b.invoke(this.f5750c, cls);
    }
}
