package com.google.gson.internal.bind;

import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.internal.m;
import com.google.gson.j;
import com.google.gson.l;
import com.google.gson.n;
import com.google.gson.o;
import com.google.gson.p;
import com.google.gson.q;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.io.Serializable;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Map;
import java.util.Properties;
import u4.b1;

/* JADX INFO: loaded from: classes.dex */
public final class MapTypeAdapterFactory implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.gson.internal.e f5626e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5627h = false;

    public final class Adapter<K, V> extends a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a0 f5628a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a0 f5629b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final m f5630c;

        public Adapter(j jVar, Type type, a0 a0Var, Type type2, a0 a0Var2, m mVar) {
            this.f5628a = new TypeAdapterRuntimeTypeWrapper(jVar, a0Var, type);
            this.f5629b = new TypeAdapterRuntimeTypeWrapper(jVar, a0Var2, type2);
            this.f5630c = mVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // com.google.gson.a0
        public final Object b(c8.a aVar) throws IOException {
            int iR0 = aVar.r0();
            if (iR0 == 9) {
                aVar.n0();
                return null;
            }
            Map map = (Map) this.f5630c.e();
            a0 a0Var = this.f5629b;
            a0 a0Var2 = this.f5628a;
            if (iR0 == 1) {
                aVar.N();
                while (aVar.e0()) {
                    aVar.N();
                    Object objB = a0Var2.b(aVar);
                    if (map.put(objB, a0Var.b(aVar)) != null) {
                        throw new n(android.support.v4.media.e.p("duplicate key: ", objB));
                    }
                    aVar.a0();
                }
                aVar.a0();
            } else {
                aVar.U();
                while (aVar.e0()) {
                    b1.f23523h.getClass();
                    int iZ = aVar.f4151n;
                    if (iZ == 0) {
                        iZ = aVar.Z();
                    }
                    if (iZ == 13) {
                        aVar.f4151n = 9;
                    } else if (iZ == 12) {
                        aVar.f4151n = 8;
                    } else {
                        if (iZ != 14) {
                            throw new IllegalStateException("Expected a name but was " + android.support.v4.media.e.F(aVar.r0()) + aVar.g0());
                        }
                        aVar.f4151n = 10;
                    }
                    Object objB2 = a0Var2.b(aVar);
                    if (map.put(objB2, a0Var.b(aVar)) != null) {
                        throw new n(android.support.v4.media.e.p("duplicate key: ", objB2));
                    }
                }
                aVar.b0();
            }
            return map;
        }

        @Override // com.google.gson.a0
        public final void c(c8.b bVar, Object obj) throws IOException {
            String strS;
            Map map = (Map) obj;
            if (map == null) {
                bVar.e0();
                return;
            }
            boolean z2 = MapTypeAdapterFactory.this.f5627h;
            a0 a0Var = this.f5629b;
            if (!z2) {
                bVar.Y();
                for (Map.Entry<K, V> entry : map.entrySet()) {
                    bVar.c0(String.valueOf(entry.getKey()));
                    a0Var.c(bVar, entry.getValue());
                }
                bVar.b0();
                return;
            }
            ArrayList arrayList = new ArrayList(map.size());
            ArrayList arrayList2 = new ArrayList(map.size());
            int i6 = 0;
            boolean z3 = false;
            for (Map.Entry<K, V> entry2 : map.entrySet()) {
                a0 a0Var2 = this.f5628a;
                K key = entry2.getKey();
                a0Var2.getClass();
                try {
                    d dVar = new d();
                    a0Var2.c(dVar, key);
                    ArrayList arrayList3 = dVar.f5671s;
                    if (!arrayList3.isEmpty()) {
                        throw new IllegalStateException("Expected one JSON element but was " + arrayList3);
                    }
                    com.google.gson.m mVar = dVar.f5673u;
                    arrayList.add(mVar);
                    arrayList2.add(entry2.getValue());
                    mVar.getClass();
                    z3 |= (mVar instanceof l) || (mVar instanceof p);
                } catch (IOException e3) {
                    throw new n(e3);
                }
            }
            if (z3) {
                bVar.U();
                int size = arrayList.size();
                while (i6 < size) {
                    bVar.U();
                    g.f5712z.c(bVar, (com.google.gson.m) arrayList.get(i6));
                    a0Var.c(bVar, arrayList2.get(i6));
                    bVar.a0();
                    i6++;
                }
                bVar.a0();
                return;
            }
            bVar.Y();
            int size2 = arrayList.size();
            while (i6 < size2) {
                com.google.gson.m mVar2 = (com.google.gson.m) arrayList.get(i6);
                mVar2.getClass();
                boolean z9 = mVar2 instanceof q;
                if (z9) {
                    if (!z9) {
                        throw new IllegalStateException("Not a JSON Primitive: " + mVar2);
                    }
                    q qVar = (q) mVar2;
                    Serializable serializable = qVar.f5799e;
                    if (serializable instanceof Number) {
                        strS = String.valueOf(qVar.t());
                    } else if (serializable instanceof Boolean) {
                        strS = Boolean.toString(serializable instanceof Boolean ? ((Boolean) serializable).booleanValue() : Boolean.parseBoolean(qVar.s()));
                    } else {
                        if (!(serializable instanceof String)) {
                            throw new AssertionError();
                        }
                        strS = qVar.s();
                    }
                } else {
                    if (!(mVar2 instanceof o)) {
                        throw new AssertionError();
                    }
                    strS = "null";
                }
                bVar.c0(strS);
                a0Var.c(bVar, arrayList2.get(i6));
                i6++;
            }
            bVar.b0();
        }
    }

    public MapTypeAdapterFactory(com.google.gson.internal.e eVar) {
        this.f5626e = eVar;
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        Type[] actualTypeArguments;
        Type type = typeToken.getType();
        Class rawType = typeToken.getRawType();
        if (!Map.class.isAssignableFrom(rawType)) {
            return null;
        }
        if (type == Properties.class) {
            actualTypeArguments = new Type[]{String.class, String.class};
        } else {
            Type typeN = tm.a.N(type, rawType, Map.class);
            actualTypeArguments = typeN instanceof ParameterizedType ? ((ParameterizedType) typeN).getActualTypeArguments() : new Type[]{Object.class, Object.class};
        }
        Type type2 = actualTypeArguments[0];
        return new Adapter(jVar, actualTypeArguments[0], (type2 == Boolean.TYPE || type2 == Boolean.class) ? g.f5690c : jVar.d(TypeToken.get(type2)), actualTypeArguments[1], jVar.d(TypeToken.get(actualTypeArguments[1])), this.f5626e.b(typeToken));
    }
}
