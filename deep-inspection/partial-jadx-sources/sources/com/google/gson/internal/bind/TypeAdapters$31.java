package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;

/* JADX INFO: loaded from: classes.dex */
class TypeAdapters$31 implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Class f5653e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ a0 f5654h;

    public TypeAdapters$31(Class cls, a0 a0Var) {
        this.f5653e = cls;
        this.f5654h = a0Var;
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        if (typeToken.getRawType() == this.f5653e) {
            return this.f5654h;
        }
        return null;
    }

    public final String toString() {
        return "Factory[type=" + this.f5653e.getName() + ",adapter=" + this.f5654h + "]";
    }
}
