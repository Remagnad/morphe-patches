package com.google.gson;

import com.google.gson.internal.Excluder;
import com.google.gson.internal.bind.ArrayTypeAdapter;
import com.google.gson.internal.bind.CollectionTypeAdapterFactory;
import com.google.gson.internal.bind.DateTypeAdapter;
import com.google.gson.internal.bind.JsonAdapterAnnotationTypeAdapterFactory;
import com.google.gson.internal.bind.MapTypeAdapterFactory;
import com.google.gson.internal.bind.NumberTypeAdapter;
import com.google.gson.internal.bind.ObjectTypeAdapter;
import com.google.gson.internal.bind.ReflectiveTypeAdapterFactory;
import com.google.gson.reflect.TypeToken;
import com.honeyspace.common.performance.BinderChecker;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.io.Writer;
import java.lang.reflect.Type;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;
import java.util.concurrent.atomic.AtomicLongArray;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ThreadLocal f5768a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f5769b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final com.google.gson.internal.e f5770c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final JsonAdapterAnnotationTypeAdapterFactory f5771d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final List f5772e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Map f5773f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f5774g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f5775h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f5776i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f5777j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f5778k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List f5779l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final List f5780m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final List f5781n;

    public j() {
        this(Excluder.f5599l, h.f5597e, Collections.emptyMap(), true, false, true, t.f5800e, Collections.emptyList(), Collections.emptyList(), Collections.emptyList(), y.f5802e, y.f5803h, Collections.emptyList());
    }

    public static void a(double d3) {
        if (Double.isNaN(d3) || Double.isInfinite(d3)) {
            throw new IllegalArgumentException(d3 + " is not a valid double value as per JSON specification. To override this behavior, use GsonBuilder.serializeSpecialFloatingPointValues() method.");
        }
    }

    public final Object b(Reader reader, TypeToken typeToken) {
        Object objB;
        c8.a aVar = new c8.a(reader);
        boolean z2 = this.f5778k;
        boolean z3 = true;
        aVar.f4145h = true;
        try {
            try {
                try {
                    aVar.r0();
                    z3 = false;
                    objB = d(typeToken).b(aVar);
                    aVar.f4145h = z2;
                } catch (Throwable th2) {
                    aVar.f4145h = z2;
                    throw th2;
                }
            } catch (AssertionError e3) {
                AssertionError assertionError = new AssertionError("AssertionError (GSON 2.10): " + e3.getMessage());
                assertionError.initCause(e3);
                throw assertionError;
            } catch (IllegalStateException e10) {
                throw new n(e10);
            }
        } catch (EOFException e11) {
            if (!z3) {
                throw new n(e11);
            }
            aVar.f4145h = z2;
            objB = null;
        } catch (IOException e12) {
            throw new n(e12);
        }
        if (objB != null) {
            try {
                if (aVar.r0() != 10) {
                    throw new n("JSON document was not fully consumed.");
                }
            } catch (c8.c e13) {
                throw new n(e13);
            } catch (IOException e14) {
                throw new n(e14);
            }
        }
        return objB;
    }

    public final Object c(String str, Class cls) {
        Class cls2;
        Object objB = str == null ? null : b(new StringReader(str), TypeToken.get(cls));
        if (cls == Integer.TYPE) {
            cls2 = Integer.class;
        } else if (cls == Float.TYPE) {
            cls2 = Float.class;
        } else if (cls == Byte.TYPE) {
            cls2 = Byte.class;
        } else if (cls == Double.TYPE) {
            cls2 = Double.class;
        } else if (cls == Long.TYPE) {
            cls2 = Long.class;
        } else if (cls == Character.TYPE) {
            cls2 = Character.class;
        } else if (cls == Boolean.TYPE) {
            cls2 = Boolean.class;
        } else if (cls == Short.TYPE) {
            cls2 = Short.class;
        } else {
            if (cls == Void.TYPE) {
                cls = Void.class;
            }
            cls2 = cls;
        }
        return cls2.cast(objB);
    }

    public final a0 d(TypeToken typeToken) {
        boolean z2;
        Objects.requireNonNull(typeToken, "type must not be null");
        ConcurrentHashMap concurrentHashMap = this.f5769b;
        a0 a0Var = (a0) concurrentHashMap.get(typeToken);
        if (a0Var != null) {
            return a0Var;
        }
        ThreadLocal threadLocal = this.f5768a;
        Map map = (Map) threadLocal.get();
        if (map == null) {
            map = new HashMap();
            threadLocal.set(map);
            z2 = true;
        } else {
            z2 = false;
        }
        Gson$FutureTypeAdapter gson$FutureTypeAdapter = (Gson$FutureTypeAdapter) map.get(typeToken);
        if (gson$FutureTypeAdapter != null) {
            return gson$FutureTypeAdapter;
        }
        try {
            Gson$FutureTypeAdapter gson$FutureTypeAdapter2 = new Gson$FutureTypeAdapter();
            map.put(typeToken, gson$FutureTypeAdapter2);
            Iterator it = this.f5772e.iterator();
            while (it.hasNext()) {
                a0 a0VarA = ((b0) it.next()).a(this, typeToken);
                if (a0VarA != null) {
                    a0 a0Var2 = (a0) concurrentHashMap.putIfAbsent(typeToken, a0VarA);
                    if (a0Var2 != null) {
                        a0VarA = a0Var2;
                    }
                    if (gson$FutureTypeAdapter2.f5595a != null) {
                        throw new AssertionError();
                    }
                    gson$FutureTypeAdapter2.f5595a = a0VarA;
                    map.remove(typeToken);
                    if (z2) {
                        threadLocal.remove();
                    }
                    return a0VarA;
                }
            }
            throw new IllegalArgumentException("GSON (2.10) cannot handle " + typeToken);
        } catch (Throwable th2) {
            map.remove(typeToken);
            if (z2) {
                threadLocal.remove();
            }
            throw th2;
        }
    }

    public final a0 e(b0 b0Var, TypeToken typeToken) {
        List<b0> list = this.f5772e;
        if (!list.contains(b0Var)) {
            b0Var = this.f5771d;
        }
        boolean z2 = false;
        for (b0 b0Var2 : list) {
            if (z2) {
                a0 a0VarA = b0Var2.a(this, typeToken);
                if (a0VarA != null) {
                    return a0VarA;
                }
            } else if (b0Var2 == b0Var) {
                z2 = true;
            }
        }
        throw new IllegalArgumentException("GSON cannot serialize " + typeToken);
    }

    public final c8.b f(Writer writer) throws IOException {
        if (this.f5775h) {
            writer.write(")]}'\n");
        }
        c8.b bVar = new c8.b(writer);
        if (this.f5777j) {
            bVar.f4165j = BinderChecker.LINE_PREFIX;
            bVar.f4166k = ": ";
        }
        bVar.f4168m = this.f5776i;
        bVar.f4167l = this.f5778k;
        bVar.f4170o = this.f5774g;
        return bVar;
    }

    public final String g(Object obj) {
        if (obj == null) {
            StringWriter stringWriter = new StringWriter();
            try {
                h(f(stringWriter));
                return stringWriter.toString();
            } catch (IOException e3) {
                throw new n(e3);
            }
        }
        Type type = obj.getClass();
        StringWriter stringWriter2 = new StringWriter();
        try {
            i(obj, type, f(stringWriter2));
            return stringWriter2.toString();
        } catch (IOException e10) {
            throw new n(e10);
        }
    }

    public final void h(c8.b bVar) {
        o oVar = o.f5797e;
        boolean z2 = bVar.f4167l;
        bVar.f4167l = true;
        boolean z3 = bVar.f4168m;
        bVar.f4168m = this.f5776i;
        boolean z9 = bVar.f4170o;
        bVar.f4170o = this.f5774g;
        try {
            try {
                try {
                    com.google.gson.internal.bind.g.f5712z.c(bVar, oVar);
                    bVar.f4167l = z2;
                    bVar.f4168m = z3;
                    bVar.f4170o = z9;
                } catch (IOException e3) {
                    throw new n(e3);
                }
            } catch (AssertionError e10) {
                AssertionError assertionError = new AssertionError("AssertionError (GSON 2.10): " + e10.getMessage());
                assertionError.initCause(e10);
                throw assertionError;
            }
        } catch (Throwable th2) {
            bVar.f4167l = z2;
            bVar.f4168m = z3;
            bVar.f4170o = z9;
            throw th2;
        }
    }

    public final void i(Object obj, Type type, c8.b bVar) {
        a0 a0VarD = d(TypeToken.get(type));
        boolean z2 = bVar.f4167l;
        bVar.f4167l = true;
        boolean z3 = bVar.f4168m;
        bVar.f4168m = this.f5776i;
        boolean z9 = bVar.f4170o;
        bVar.f4170o = this.f5774g;
        try {
            try {
                try {
                    a0VarD.c(bVar, obj);
                    bVar.f4167l = z2;
                    bVar.f4168m = z3;
                    bVar.f4170o = z9;
                } catch (IOException e3) {
                    throw new n(e3);
                }
            } catch (AssertionError e10) {
                AssertionError assertionError = new AssertionError("AssertionError (GSON 2.10): " + e10.getMessage());
                assertionError.initCause(e10);
                throw assertionError;
            }
        } catch (Throwable th2) {
            bVar.f4167l = z2;
            bVar.f4168m = z3;
            bVar.f4170o = z9;
            throw th2;
        }
    }

    public final String toString() {
        return "{serializeNulls:" + this.f5774g + ",factories:" + this.f5772e + ",instanceCreators:" + this.f5770c + "}";
    }

    public j(Excluder excluder, a aVar, Map map, boolean z2, boolean z3, boolean z9, r rVar, List list, List list2, List list3, u uVar, v vVar, List list4) {
        final a0 a0Var;
        b0 b0VarD;
        this.f5768a = new ThreadLocal();
        this.f5769b = new ConcurrentHashMap();
        this.f5773f = map;
        com.google.gson.internal.e eVar = new com.google.gson.internal.e(list4, map, z9);
        this.f5770c = eVar;
        this.f5774g = false;
        this.f5775h = false;
        this.f5776i = z2;
        this.f5777j = z3;
        this.f5778k = false;
        this.f5779l = list;
        this.f5780m = list2;
        this.f5781n = list4;
        ArrayList arrayList = new ArrayList();
        arrayList.add(com.google.gson.internal.bind.g.A);
        arrayList.add(ObjectTypeAdapter.d(uVar));
        arrayList.add(excluder);
        arrayList.addAll(list3);
        arrayList.add(com.google.gson.internal.bind.g.f5703p);
        arrayList.add(com.google.gson.internal.bind.g.f5694g);
        arrayList.add(com.google.gson.internal.bind.g.f5691d);
        arrayList.add(com.google.gson.internal.bind.g.f5692e);
        arrayList.add(com.google.gson.internal.bind.g.f5693f);
        if (rVar == t.f5800e) {
            a0Var = com.google.gson.internal.bind.g.f5698k;
        } else {
            a0Var = new a0() { // from class: com.google.gson.Gson$3
                @Override // com.google.gson.a0
                public final Object b(c8.a aVar2) throws IOException {
                    if (aVar2.r0() != 9) {
                        return Long.valueOf(aVar2.k0());
                    }
                    aVar2.n0();
                    return null;
                }

                @Override // com.google.gson.a0
                public final void c(c8.b bVar, Object obj) throws IOException {
                    Number number = (Number) obj;
                    if (number == null) {
                        bVar.e0();
                    } else {
                        bVar.l0(number.toString());
                    }
                }
            };
        }
        arrayList.add(com.google.gson.internal.bind.g.b(Long.TYPE, Long.class, a0Var));
        arrayList.add(com.google.gson.internal.bind.g.b(Double.TYPE, Double.class, new a0() { // from class: com.google.gson.Gson$1
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar2) throws IOException {
                if (aVar2.r0() != 9) {
                    return Double.valueOf(aVar2.i0());
                }
                aVar2.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                    return;
                }
                double dDoubleValue = number.doubleValue();
                j.a(dDoubleValue);
                bVar.h0(dDoubleValue);
            }
        }));
        arrayList.add(com.google.gson.internal.bind.g.b(Float.TYPE, Float.class, new a0() { // from class: com.google.gson.Gson$2
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar2) throws IOException {
                if (aVar2.r0() != 9) {
                    return Float.valueOf((float) aVar2.i0());
                }
                aVar2.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number numberValueOf = (Number) obj;
                if (numberValueOf == null) {
                    bVar.e0();
                    return;
                }
                float fFloatValue = numberValueOf.floatValue();
                j.a(fFloatValue);
                if (!(numberValueOf instanceof Float)) {
                    numberValueOf = Float.valueOf(fFloatValue);
                }
                bVar.k0(numberValueOf);
            }
        }));
        if (vVar == y.f5803h) {
            b0VarD = NumberTypeAdapter.f5632b;
        } else {
            b0VarD = NumberTypeAdapter.d(vVar);
        }
        arrayList.add(b0VarD);
        arrayList.add(com.google.gson.internal.bind.g.f5695h);
        arrayList.add(com.google.gson.internal.bind.g.f5696i);
        arrayList.add(com.google.gson.internal.bind.g.a(AtomicLong.class, new TypeAdapter$1(new a0() { // from class: com.google.gson.Gson$4
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar2) {
                return new AtomicLong(((Number) a0Var.b(aVar2)).longValue());
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) {
                a0Var.c(bVar, Long.valueOf(((AtomicLong) obj).get()));
            }
        })));
        arrayList.add(com.google.gson.internal.bind.g.a(AtomicLongArray.class, new TypeAdapter$1(new a0() { // from class: com.google.gson.Gson$5
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar2) throws IOException {
                ArrayList arrayList2 = new ArrayList();
                aVar2.N();
                while (aVar2.e0()) {
                    arrayList2.add(Long.valueOf(((Number) a0Var.b(aVar2)).longValue()));
                }
                aVar2.a0();
                int size = arrayList2.size();
                AtomicLongArray atomicLongArray = new AtomicLongArray(size);
                for (int i6 = 0; i6 < size; i6++) {
                    atomicLongArray.set(i6, ((Long) arrayList2.get(i6)).longValue());
                }
                return atomicLongArray;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                AtomicLongArray atomicLongArray = (AtomicLongArray) obj;
                bVar.U();
                int length = atomicLongArray.length();
                for (int i6 = 0; i6 < length; i6++) {
                    a0Var.c(bVar, Long.valueOf(atomicLongArray.get(i6)));
                }
                bVar.a0();
            }
        })));
        arrayList.add(com.google.gson.internal.bind.g.f5697j);
        arrayList.add(com.google.gson.internal.bind.g.f5699l);
        arrayList.add(com.google.gson.internal.bind.g.f5704q);
        arrayList.add(com.google.gson.internal.bind.g.f5705r);
        arrayList.add(com.google.gson.internal.bind.g.a(BigDecimal.class, com.google.gson.internal.bind.g.f5700m));
        arrayList.add(com.google.gson.internal.bind.g.a(BigInteger.class, com.google.gson.internal.bind.g.f5701n));
        arrayList.add(com.google.gson.internal.bind.g.a(com.google.gson.internal.g.class, com.google.gson.internal.bind.g.f5702o));
        arrayList.add(com.google.gson.internal.bind.g.f5706s);
        arrayList.add(com.google.gson.internal.bind.g.f5707t);
        arrayList.add(com.google.gson.internal.bind.g.f5709v);
        arrayList.add(com.google.gson.internal.bind.g.w);
        arrayList.add(com.google.gson.internal.bind.g.f5711y);
        arrayList.add(com.google.gson.internal.bind.g.f5708u);
        arrayList.add(com.google.gson.internal.bind.g.f5689b);
        arrayList.add(DateTypeAdapter.f5621b);
        arrayList.add(com.google.gson.internal.bind.g.f5710x);
        if (com.google.gson.internal.sql.b.f5760a) {
            arrayList.add(com.google.gson.internal.sql.b.f5764e);
            arrayList.add(com.google.gson.internal.sql.b.f5763d);
            arrayList.add(com.google.gson.internal.sql.b.f5765f);
        }
        arrayList.add(ArrayTypeAdapter.f5615c);
        arrayList.add(com.google.gson.internal.bind.g.f5688a);
        arrayList.add(new CollectionTypeAdapterFactory(eVar));
        arrayList.add(new MapTypeAdapterFactory(eVar));
        JsonAdapterAnnotationTypeAdapterFactory jsonAdapterAnnotationTypeAdapterFactory = new JsonAdapterAnnotationTypeAdapterFactory(eVar);
        this.f5771d = jsonAdapterAnnotationTypeAdapterFactory;
        arrayList.add(jsonAdapterAnnotationTypeAdapterFactory);
        arrayList.add(com.google.gson.internal.bind.g.B);
        arrayList.add(new ReflectiveTypeAdapterFactory(eVar, aVar, excluder, jsonAdapterAnnotationTypeAdapterFactory, list4));
        this.f5772e = Collections.unmodifiableList(arrayList);
    }
}
