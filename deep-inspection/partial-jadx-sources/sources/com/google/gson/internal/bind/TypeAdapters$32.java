package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;

/* JADX INFO: loaded from: classes.dex */
class TypeAdapters$32 implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Class f5655e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Class f5656h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ a0 f5657i;

    public TypeAdapters$32(Class cls, Class cls2, a0 a0Var) {
        this.f5655e = cls;
        this.f5656h = cls2;
        this.f5657i = a0Var;
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        Class rawType = typeToken.getRawType();
        if (rawType == this.f5655e || rawType == this.f5656h) {
            return this.f5657i;
        }
        return null;
    }

    public final String toString() {
        return "Factory[type=" + this.f5656h.getName() + "+" + this.f5655e.getName() + ",adapter=" + this.f5657i + "]";
    }
}
