package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.lang.reflect.Array;
import java.lang.reflect.GenericArrayType;
import java.lang.reflect.Type;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class ArrayTypeAdapter<E> extends a0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final b0 f5615c = new b0() { // from class: com.google.gson.internal.bind.ArrayTypeAdapter.1
        @Override // com.google.gson.b0
        public final a0 a(j jVar, TypeToken typeToken) {
            Type type = typeToken.getType();
            boolean z2 = type instanceof GenericArrayType;
            if (!z2 && (!(type instanceof Class) || !((Class) type).isArray())) {
                return null;
            }
            Type genericComponentType = z2 ? ((GenericArrayType) type).getGenericComponentType() : ((Class) type).getComponentType();
            return new ArrayTypeAdapter(jVar, jVar.d(TypeToken.get(genericComponentType)), tm.a.L(genericComponentType));
        }
    };

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Class f5616a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a0 f5617b;

    public ArrayTypeAdapter(j jVar, a0 a0Var, Class cls) {
        this.f5617b = new TypeAdapterRuntimeTypeWrapper(jVar, a0Var, cls);
        this.f5616a = cls;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.google.gson.a0
    public final Object b(c8.a aVar) throws IOException {
        if (aVar.r0() == 9) {
            aVar.n0();
            return null;
        }
        ArrayList arrayList = new ArrayList();
        aVar.N();
        while (aVar.e0()) {
            arrayList.add(this.f5617b.b(aVar));
        }
        aVar.a0();
        int size = arrayList.size();
        Class cls = this.f5616a;
        if (!cls.isPrimitive()) {
            return arrayList.toArray((Object[]) Array.newInstance((Class<?>) cls, size));
        }
        Object objNewInstance = Array.newInstance((Class<?>) cls, size);
        for (int i6 = 0; i6 < size; i6++) {
            Array.set(objNewInstance, i6, arrayList.get(i6));
        }
        return objNewInstance;
    }

    @Override // com.google.gson.a0
    public final void c(c8.b bVar, Object obj) throws IOException {
        if (obj == null) {
            bVar.e0();
            return;
        }
        bVar.U();
        int length = Array.getLength(obj);
        for (int i6 = 0; i6 < length; i6++) {
            this.f5617b.c(bVar, Array.get(obj, i6));
        }
        bVar.a0();
    }
}
