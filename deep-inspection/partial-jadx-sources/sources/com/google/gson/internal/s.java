package com.google.gson.internal;

import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class s extends v {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Method f5751b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f5752c;

    public s(int i6, Method method) {
        this.f5751b = method;
        this.f5752c = i6;
    }

    @Override // com.google.gson.internal.v
    public final Object b(Class cls) {
        v.a(cls);
        return this.f5751b.invoke(null, cls, Integer.valueOf(this.f5752c));
    }
}
