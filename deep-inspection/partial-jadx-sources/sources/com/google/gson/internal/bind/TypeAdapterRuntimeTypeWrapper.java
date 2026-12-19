package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;
import java.lang.reflect.TypeVariable;

/* JADX INFO: loaded from: classes.dex */
final class TypeAdapterRuntimeTypeWrapper<T> extends a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f5650a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a0 f5651b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Type f5652c;

    public TypeAdapterRuntimeTypeWrapper(j jVar, a0 a0Var, Type type) {
        this.f5650a = jVar;
        this.f5651b = a0Var;
        this.f5652c = type;
    }

    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) {
        return this.f5651b.b(aVar);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x003b  */
    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) {
        a0 a0VarD;
        Type type = this.f5652c;
        Type type2 = (obj == null || !((type instanceof Class) || (type instanceof TypeVariable))) ? type : obj.getClass();
        a0 a0Var = this.f5651b;
        if (type2 != type) {
            a0 a0VarD2 = this.f5650a.d(TypeToken.get(type2));
            if (a0VarD2 instanceof ReflectiveTypeAdapterFactory.Adapter) {
                a0 a0Var2 = a0Var;
                while ((a0Var2 instanceof SerializationDelegatingTypeAdapter) && (a0VarD = ((SerializationDelegatingTypeAdapter) a0Var2).d()) != a0Var2) {
                    a0Var2 = a0VarD;
                }
                if (a0Var2 instanceof ReflectiveTypeAdapterFactory.Adapter) {
                    a0Var = a0VarD2;
                }
            } else {
                a0Var = a0VarD2;
            }
        }
        a0Var.c(bVar, obj);
    }
}
