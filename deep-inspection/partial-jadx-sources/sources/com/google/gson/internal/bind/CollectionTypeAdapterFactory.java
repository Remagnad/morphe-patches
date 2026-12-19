package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.internal.m;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class CollectionTypeAdapterFactory implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.gson.internal.e f5618e;

    public static final class Adapter<E> extends a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a0 f5619a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final m f5620b;

        public Adapter(j jVar, Type type, a0 a0Var, m mVar) {
            this.f5619a = new TypeAdapterRuntimeTypeWrapper(jVar, a0Var, type);
            this.f5620b = mVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.google.gson.a0
        public final Object b(c8.a aVar) throws IOException {
            if (aVar.r0() == 9) {
                aVar.n0();
                return null;
            }
            Collection collection = (Collection) this.f5620b.e();
            aVar.N();
            while (aVar.e0()) {
                collection.add(this.f5619a.b(aVar));
            }
            aVar.a0();
            return collection;
        }

        @Override // com.google.gson.a0
        public final void c(c8.b bVar, Object obj) throws IOException {
            Collection collection = (Collection) obj;
            if (collection == null) {
                bVar.e0();
                return;
            }
            bVar.U();
            Iterator<E> it = collection.iterator();
            while (it.hasNext()) {
                this.f5619a.c(bVar, it.next());
            }
            bVar.a0();
        }
    }

    public CollectionTypeAdapterFactory(com.google.gson.internal.e eVar) {
        this.f5618e = eVar;
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        Type type = typeToken.getType();
        Class rawType = typeToken.getRawType();
        if (!Collection.class.isAssignableFrom(rawType)) {
            return null;
        }
        Type typeN = tm.a.N(type, rawType, Collection.class);
        Type type2 = typeN instanceof ParameterizedType ? ((ParameterizedType) typeN).getActualTypeArguments()[0] : Object.class;
        return new Adapter(jVar, type2, jVar.d(TypeToken.get(type2)), this.f5618e.b(typeToken));
    }
}
