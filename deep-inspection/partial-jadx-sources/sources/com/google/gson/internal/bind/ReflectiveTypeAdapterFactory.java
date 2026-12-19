package com.google.gson.internal.bind;

import androidx.fragment.app.y;
import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.i;
import com.google.gson.internal.Excluder;
import com.google.gson.internal.m;
import com.google.gson.internal.p;
import com.google.gson.j;
import com.google.gson.n;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Member;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class ReflectiveTypeAdapterFactory implements b0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.gson.internal.e f5639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final i f5640h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Excluder f5641i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final JsonAdapterAnnotationTypeAdapterFactory f5642j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final List f5643k;

    public static abstract class Adapter<T, A> extends a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Map f5644a;

        public Adapter(LinkedHashMap linkedHashMap) {
            this.f5644a = linkedHashMap;
        }

        @Override // com.google.gson.a0
        public final Object b(c8.a aVar) throws IOException {
            if (aVar.r0() == 9) {
                aVar.n0();
                return null;
            }
            Object objD = d();
            try {
                aVar.U();
                while (aVar.e0()) {
                    e eVar = (e) this.f5644a.get(aVar.l0());
                    if (eVar == null || !eVar.f5677d) {
                        aVar.x0();
                    } else {
                        f(objD, aVar, eVar);
                    }
                }
                aVar.b0();
                return e(objD);
            } catch (IllegalAccessException e3) {
                g.b bVar = b8.c.f3642a;
                throw new RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.10). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", e3);
            } catch (IllegalStateException e10) {
                throw new n(e10);
            }
        }

        @Override // com.google.gson.a0
        public final void c(c8.b bVar, Object obj) throws IOException {
            if (obj == null) {
                bVar.e0();
                return;
            }
            bVar.Y();
            try {
                Iterator it = this.f5644a.values().iterator();
                while (it.hasNext()) {
                    ((e) it.next()).a(bVar, obj);
                }
                bVar.b0();
            } catch (IllegalAccessException e3) {
                g.b bVar2 = b8.c.f3642a;
                throw new RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.10). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", e3);
            }
        }

        public abstract Object d();

        public abstract Object e(Object obj);

        public abstract void f(Object obj, c8.a aVar, e eVar);
    }

    public static final class FieldReflectionAdapter<T> extends Adapter<T, T> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final m f5645b;

        public FieldReflectionAdapter(m mVar, LinkedHashMap linkedHashMap) {
            super(linkedHashMap);
            this.f5645b = mVar;
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final Object d() {
            return this.f5645b.e();
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final Object e(Object obj) {
            return obj;
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final void f(Object obj, c8.a aVar, e eVar) throws IllegalAccessException {
            Object objB = eVar.f5682i.b(aVar);
            if (objB == null && eVar.f5685l) {
                return;
            }
            boolean z2 = eVar.f5678e;
            Field field = eVar.f5680g;
            if (z2) {
                ReflectiveTypeAdapterFactory.b(obj, field);
            } else if (eVar.f5686m) {
                throw new n(android.support.v4.media.e.q("Cannot set value of 'static final' ", b8.c.c(field, false)));
            }
            field.set(obj, objB);
        }
    }

    public static final class RecordAdapter<T> extends Adapter<T, Object[]> {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final HashMap f5646e;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Constructor f5647b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object[] f5648c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final HashMap f5649d;

        static {
            HashMap map = new HashMap();
            map.put(Byte.TYPE, (byte) 0);
            map.put(Short.TYPE, (short) 0);
            map.put(Integer.TYPE, 0);
            map.put(Long.TYPE, 0L);
            map.put(Float.TYPE, Float.valueOf(0.0f));
            map.put(Double.TYPE, Double.valueOf(0.0d));
            map.put(Character.TYPE, (char) 0);
            map.put(Boolean.TYPE, Boolean.FALSE);
            f5646e = map;
        }

        public RecordAdapter(Class cls, LinkedHashMap linkedHashMap) {
            super(linkedHashMap);
            this.f5649d = new HashMap();
            g.b bVar = b8.c.f3642a;
            Constructor constructorE = bVar.e(cls);
            this.f5647b = constructorE;
            b8.c.d(constructorE);
            String[] strArrI = bVar.i(cls);
            for (int i6 = 0; i6 < strArrI.length; i6++) {
                this.f5649d.put(strArrI[i6], Integer.valueOf(i6));
            }
            Class<?>[] parameterTypes = this.f5647b.getParameterTypes();
            this.f5648c = new Object[parameterTypes.length];
            for (int i10 = 0; i10 < parameterTypes.length; i10++) {
                this.f5648c[i10] = f5646e.get(parameterTypes[i10]);
            }
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final Object d() {
            return (Object[]) this.f5648c.clone();
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final Object e(Object obj) {
            Object[] objArr = (Object[]) obj;
            Constructor constructor = this.f5647b;
            try {
                return constructor.newInstance(objArr);
            } catch (IllegalAccessException e3) {
                g.b bVar = b8.c.f3642a;
                throw new RuntimeException("Unexpected IllegalAccessException occurred (Gson 2.10). Certain ReflectionAccessFilter features require Java >= 9 to work correctly. If you are not using ReflectionAccessFilter, report this to the Gson maintainers.", e3);
            } catch (IllegalArgumentException | InstantiationException e10) {
                throw new RuntimeException("Failed to invoke constructor '" + b8.c.b(constructor) + "' with args " + Arrays.toString(objArr), e10);
            } catch (InvocationTargetException e11) {
                throw new RuntimeException("Failed to invoke constructor '" + b8.c.b(constructor) + "' with args " + Arrays.toString(objArr), e11.getCause());
            }
        }

        @Override // com.google.gson.internal.bind.ReflectiveTypeAdapterFactory.Adapter
        public final void f(Object obj, c8.a aVar, e eVar) {
            Object[] objArr = (Object[]) obj;
            HashMap map = this.f5649d;
            String str = eVar.f5675b;
            Integer num = (Integer) map.get(str);
            if (num == null) {
                throw new IllegalStateException("Could not find the index in the constructor '" + b8.c.b(this.f5647b) + "' for field with name '" + str + "', unable to determine which argument in the constructor the field corresponds to. This is unexpected behavior, as we expect the RecordComponents to have the same names as the fields in the Java class, and that the order of the RecordComponents is the same as the order of the canonical constructor parameters.");
            }
            int iIntValue = num.intValue();
            Object objB = eVar.f5682i.b(aVar);
            if (objB != null || !eVar.f5685l) {
                objArr[iIntValue] = objB;
            } else {
                StringBuilder sbT = android.support.v4.media.e.t("null is not allowed as value for record component '", str, "' of primitive type; at path ");
                sbT.append(aVar.d0(false));
                throw new y(sbT.toString());
            }
        }
    }

    public ReflectiveTypeAdapterFactory(com.google.gson.internal.e eVar, com.google.gson.a aVar, Excluder excluder, JsonAdapterAnnotationTypeAdapterFactory jsonAdapterAnnotationTypeAdapterFactory, List list) {
        this.f5639e = eVar;
        this.f5640h = aVar;
        this.f5641i = excluder;
        this.f5642j = jsonAdapterAnnotationTypeAdapterFactory;
        this.f5643k = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static void b(Object obj, AccessibleObject accessibleObject) {
        if (Modifier.isStatic(((Member) accessibleObject).getModifiers())) {
            obj = null;
        }
        if (!p.f5748a.a(obj, accessibleObject)) {
            throw new n(com.honeyspace.ui.common.parser.a.j(b8.c.c(accessibleObject, true), " is not accessible and ReflectionAccessFilter does not permit making it accessible. Register a TypeAdapter for the declaring type, adjust the access filter or increase the visibility of the element and its declaring type."));
        }
    }

    @Override // com.google.gson.b0
    public final a0 a(j jVar, TypeToken typeToken) {
        Class rawType = typeToken.getRawType();
        if (!Object.class.isAssignableFrom(rawType)) {
            return null;
        }
        s.A(this.f5643k);
        return b8.c.f3642a.m(rawType) ? new RecordAdapter(rawType, c(jVar, typeToken, rawType, true)) : new FieldReflectionAdapter(this.f5639e.b(typeToken), c(jVar, typeToken, rawType, false));
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0094  */
    /* JADX WARN: Code duplicated, block: B:38:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:39:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:41:0x00c6  */
    /* JADX WARN: Code duplicated, block: B:43:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:46:0x00e4  */
    /* JADX WARN: Code duplicated, block: B:48:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:51:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:54:0x0107  */
    /* JADX WARN: Code duplicated, block: B:57:0x0114  */
    /* JADX WARN: Code duplicated, block: B:60:0x011c  */
    /* JADX WARN: Code duplicated, block: B:63:0x0129  */
    /* JADX WARN: Code duplicated, block: B:64:0x0135  */
    /* JADX WARN: Code duplicated, block: B:66:0x0139  */
    /* JADX WARN: Code duplicated, block: B:67:0x013b  */
    /* JADX WARN: Code duplicated, block: B:70:0x0140  */
    /* JADX WARN: Code duplicated, block: B:74:0x0195  */
    /* JADX WARN: Code duplicated, block: B:78:0x01c0  */
    /* JADX WARN: Code duplicated, block: B:87:0x01d2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x0196 A[SYNTHETIC] */
    public final LinkedHashMap c(j jVar, TypeToken typeToken, Class cls, boolean z2) {
        boolean z3;
        Method method;
        Type typeL0;
        z7.b bVar;
        String strValue;
        String[] strArrAlternate;
        List list;
        List listSingletonList;
        int size;
        int i6;
        e eVar;
        e eVar2;
        int i10;
        int i11;
        Field[] fieldArr;
        Class cls2;
        Type type;
        LinkedHashMap linkedHashMap;
        TypeToken<?> typeToken2;
        Class<? super Object> rawType;
        e eVar3;
        boolean z9;
        int modifiers;
        boolean z10;
        z7.a aVar;
        a0 a0VarD;
        boolean z11;
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        if (cls.isInterface()) {
            return linkedHashMap2;
        }
        Type type2 = typeToken.getType();
        TypeToken typeToken3 = typeToken;
        Class rawType2 = cls;
        while (rawType2 != Object.class) {
            Field[] declaredFields = rawType2.getDeclaredFields();
            if (rawType2 != cls && declaredFields.length > 0) {
                s.A(this.f5643k);
            }
            int length = declaredFields.length;
            boolean z12 = false;
            int i12 = 0;
            while (i12 < length) {
                Field field = declaredFields[i12];
                boolean zD = this.d(field, true);
                boolean zD2 = this.d(field, z12);
                if (zD || zD2) {
                    if (z2) {
                        if (!Modifier.isStatic(field.getModifiers())) {
                            Method methodD = b8.c.f3642a.d(rawType2, field);
                            b8.c.d(methodD);
                            if (methodD.getAnnotation(z7.b.class) != null && field.getAnnotation(z7.b.class) == null) {
                                throw new n(android.support.v4.media.e.r("@SerializedName on ", b8.c.c(methodD, z12), " is not supported"));
                            }
                            z3 = zD2;
                            method = methodD;
                        }
                        if (method == null) {
                            b8.c.d(field);
                        }
                        typeL0 = tm.a.l0(typeToken3.getType(), rawType2, field.getGenericType(), new HashMap());
                        bVar = (z7.b) field.getAnnotation(z7.b.class);
                        if (bVar == null) {
                            listSingletonList = Collections.singletonList(this.f5640h.a(field));
                        } else {
                            strValue = bVar.value();
                            strArrAlternate = bVar.alternate();
                            if (strArrAlternate.length == 0) {
                                listSingletonList = Collections.singletonList(strValue);
                            } else {
                                ArrayList arrayList = new ArrayList(strArrAlternate.length + 1);
                                arrayList.add(strValue);
                                Collections.addAll(arrayList, strArrAlternate);
                                list = arrayList;
                            }
                            size = list.size();
                            i6 = 0;
                            eVar = null;
                            while (i6 < size) {
                                String str = (String) list.get(i6);
                                if (i6 != 0) {
                                    zD = false;
                                }
                                boolean z13 = zD;
                                typeToken2 = TypeToken.get(typeL0);
                                rawType = typeToken2.getRawType();
                                eVar3 = eVar;
                                if ((rawType instanceof Class) || !rawType.isPrimitive()) {
                                    z9 = false;
                                } else {
                                    z9 = true;
                                }
                                boolean z14 = z9;
                                modifiers = field.getModifiers();
                                if (Modifier.isStatic(modifiers) || !Modifier.isFinal(modifiers)) {
                                    z10 = false;
                                } else {
                                    z10 = true;
                                }
                                boolean z15 = z10;
                                aVar = (z7.a) field.getAnnotation(z7.a.class);
                                if (aVar != null) {
                                    this.f5642j.getClass();
                                    a0VarD = JsonAdapterAnnotationTypeAdapterFactory.b(this.f5639e, jVar, typeToken2, aVar);
                                } else {
                                    a0VarD = null;
                                }
                                if (a0VarD != null) {
                                    z11 = true;
                                } else {
                                    z11 = false;
                                }
                                boolean z16 = z11;
                                if (a0VarD == null) {
                                    a0VarD = jVar.d(typeToken2);
                                }
                                int i13 = i6;
                                int i14 = size;
                                List list2 = list;
                                Field field2 = field;
                                int i15 = i12;
                                int i16 = length;
                                Field[] fieldArr2 = declaredFields;
                                Class cls3 = rawType2;
                                Type type3 = type2;
                                LinkedHashMap linkedHashMap3 = linkedHashMap2;
                                eVar = (e) linkedHashMap3.put(str, new e(str, field.getName(), z13, z3, false, method, field2, z16, a0VarD, jVar, typeToken2, z14, z15));
                                if (eVar3 == null) {
                                    eVar = eVar3;
                                }
                                i6 = i13 + 1;
                                rawType2 = cls3;
                                linkedHashMap2 = linkedHashMap3;
                                zD = z13;
                                declaredFields = fieldArr2;
                                size = i14;
                                list = list2;
                                field = field2;
                                i12 = i15;
                                length = i16;
                                type2 = type3;
                                this = this;
                            }
                            eVar2 = eVar;
                            i10 = i12;
                            i11 = length;
                            fieldArr = declaredFields;
                            cls2 = rawType2;
                            type = type2;
                            linkedHashMap = linkedHashMap2;
                            if (eVar2 == null) {
                                throw new IllegalArgumentException(type + " declares multiple JSON fields named " + eVar2.f5674a);
                            }
                            z12 = false;
                        }
                        list = listSingletonList;
                        size = list.size();
                        i6 = 0;
                        eVar = null;
                        while (i6 < size) {
                            String str2 = (String) list.get(i6);
                            if (i6 != 0) {
                                zD = false;
                            }
                            boolean z17 = zD;
                            typeToken2 = TypeToken.get(typeL0);
                            rawType = typeToken2.getRawType();
                            eVar3 = eVar;
                            if (rawType instanceof Class) {
                                z9 = false;
                            } else {
                                z9 = false;
                            }
                            boolean z18 = z9;
                            modifiers = field.getModifiers();
                            if (Modifier.isStatic(modifiers)) {
                                z10 = false;
                            } else {
                                z10 = false;
                            }
                            boolean z19 = z10;
                            aVar = (z7.a) field.getAnnotation(z7.a.class);
                            if (aVar != null) {
                                this.f5642j.getClass();
                                a0VarD = JsonAdapterAnnotationTypeAdapterFactory.b(this.f5639e, jVar, typeToken2, aVar);
                            } else {
                                a0VarD = null;
                            }
                            if (a0VarD != null) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            boolean z110 = z11;
                            if (a0VarD == null) {
                                a0VarD = jVar.d(typeToken2);
                            }
                            int i17 = i6;
                            int i18 = size;
                            List list3 = list;
                            Field field3 = field;
                            int i19 = i12;
                            int i110 = length;
                            Field[] fieldArr3 = declaredFields;
                            Class cls4 = rawType2;
                            Type type4 = type2;
                            LinkedHashMap linkedHashMap4 = linkedHashMap2;
                            eVar = (e) linkedHashMap4.put(str2, new e(str2, field.getName(), z17, z3, false, method, field3, z110, a0VarD, jVar, typeToken2, z18, z19));
                            if (eVar3 == null) {
                                eVar = eVar3;
                            }
                            i6 = i17 + 1;
                            rawType2 = cls4;
                            linkedHashMap2 = linkedHashMap4;
                            zD = z17;
                            declaredFields = fieldArr3;
                            size = i18;
                            list = list3;
                            field = field3;
                            i12 = i19;
                            length = i110;
                            type2 = type4;
                            this = this;
                        }
                        eVar2 = eVar;
                        i10 = i12;
                        i11 = length;
                        fieldArr = declaredFields;
                        cls2 = rawType2;
                        type = type2;
                        linkedHashMap = linkedHashMap2;
                        if (eVar2 == null) {
                            throw new IllegalArgumentException(type + " declares multiple JSON fields named " + eVar2.f5674a);
                        }
                        z12 = false;
                    } else {
                        z12 = zD2;
                    }
                    z3 = z12;
                    method = null;
                    if (method == null) {
                        b8.c.d(field);
                    }
                    typeL0 = tm.a.l0(typeToken3.getType(), rawType2, field.getGenericType(), new HashMap());
                    bVar = (z7.b) field.getAnnotation(z7.b.class);
                    if (bVar == null) {
                        listSingletonList = Collections.singletonList(this.f5640h.a(field));
                    } else {
                        strValue = bVar.value();
                        strArrAlternate = bVar.alternate();
                        if (strArrAlternate.length == 0) {
                            listSingletonList = Collections.singletonList(strValue);
                        } else {
                            ArrayList arrayList2 = new ArrayList(strArrAlternate.length + 1);
                            arrayList2.add(strValue);
                            Collections.addAll(arrayList2, strArrAlternate);
                            list = arrayList2;
                        }
                        size = list.size();
                        i6 = 0;
                        eVar = null;
                        while (i6 < size) {
                            String str3 = (String) list.get(i6);
                            if (i6 != 0) {
                                zD = false;
                            }
                            boolean z111 = zD;
                            typeToken2 = TypeToken.get(typeL0);
                            rawType = typeToken2.getRawType();
                            eVar3 = eVar;
                            if (rawType instanceof Class) {
                                z9 = false;
                            } else {
                                z9 = false;
                            }
                            boolean z112 = z9;
                            modifiers = field.getModifiers();
                            if (Modifier.isStatic(modifiers)) {
                                z10 = false;
                            } else {
                                z10 = false;
                            }
                            boolean z113 = z10;
                            aVar = (z7.a) field.getAnnotation(z7.a.class);
                            if (aVar != null) {
                                this.f5642j.getClass();
                                a0VarD = JsonAdapterAnnotationTypeAdapterFactory.b(this.f5639e, jVar, typeToken2, aVar);
                            } else {
                                a0VarD = null;
                            }
                            if (a0VarD != null) {
                                z11 = true;
                            } else {
                                z11 = false;
                            }
                            boolean z114 = z11;
                            if (a0VarD == null) {
                                a0VarD = jVar.d(typeToken2);
                            }
                            int i111 = i6;
                            int i112 = size;
                            List list4 = list;
                            Field field4 = field;
                            int i113 = i12;
                            int i114 = length;
                            Field[] fieldArr4 = declaredFields;
                            Class cls5 = rawType2;
                            Type type5 = type2;
                            LinkedHashMap linkedHashMap5 = linkedHashMap2;
                            eVar = (e) linkedHashMap5.put(str3, new e(str3, field.getName(), z111, z3, false, method, field4, z114, a0VarD, jVar, typeToken2, z112, z113));
                            if (eVar3 == null) {
                                eVar = eVar3;
                            }
                            i6 = i111 + 1;
                            rawType2 = cls5;
                            linkedHashMap2 = linkedHashMap5;
                            zD = z111;
                            declaredFields = fieldArr4;
                            size = i112;
                            list = list4;
                            field = field4;
                            i12 = i113;
                            length = i114;
                            type2 = type5;
                            this = this;
                        }
                        eVar2 = eVar;
                        i10 = i12;
                        i11 = length;
                        fieldArr = declaredFields;
                        cls2 = rawType2;
                        type = type2;
                        linkedHashMap = linkedHashMap2;
                        if (eVar2 == null) {
                            throw new IllegalArgumentException(type + " declares multiple JSON fields named " + eVar2.f5674a);
                        }
                        z12 = false;
                    }
                    list = listSingletonList;
                    size = list.size();
                    i6 = 0;
                    eVar = null;
                    while (i6 < size) {
                        String str4 = (String) list.get(i6);
                        if (i6 != 0) {
                            zD = false;
                        }
                        boolean z115 = zD;
                        typeToken2 = TypeToken.get(typeL0);
                        rawType = typeToken2.getRawType();
                        eVar3 = eVar;
                        if (rawType instanceof Class) {
                            z9 = false;
                        } else {
                            z9 = false;
                        }
                        boolean z116 = z9;
                        modifiers = field.getModifiers();
                        if (Modifier.isStatic(modifiers)) {
                            z10 = false;
                        } else {
                            z10 = false;
                        }
                        boolean z117 = z10;
                        aVar = (z7.a) field.getAnnotation(z7.a.class);
                        if (aVar != null) {
                            this.f5642j.getClass();
                            a0VarD = JsonAdapterAnnotationTypeAdapterFactory.b(this.f5639e, jVar, typeToken2, aVar);
                        } else {
                            a0VarD = null;
                        }
                        if (a0VarD != null) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        boolean z118 = z11;
                        if (a0VarD == null) {
                            a0VarD = jVar.d(typeToken2);
                        }
                        int i115 = i6;
                        int i116 = size;
                        List list5 = list;
                        Field field5 = field;
                        int i117 = i12;
                        int i118 = length;
                        Field[] fieldArr5 = declaredFields;
                        Class cls6 = rawType2;
                        Type type6 = type2;
                        LinkedHashMap linkedHashMap6 = linkedHashMap2;
                        eVar = (e) linkedHashMap6.put(str4, new e(str4, field.getName(), z115, z3, false, method, field5, z118, a0VarD, jVar, typeToken2, z116, z117));
                        if (eVar3 == null) {
                            eVar = eVar3;
                        }
                        i6 = i115 + 1;
                        rawType2 = cls6;
                        linkedHashMap2 = linkedHashMap6;
                        zD = z115;
                        declaredFields = fieldArr5;
                        size = i116;
                        list = list5;
                        field = field5;
                        i12 = i117;
                        length = i118;
                        type2 = type6;
                        this = this;
                    }
                    eVar2 = eVar;
                    i10 = i12;
                    i11 = length;
                    fieldArr = declaredFields;
                    cls2 = rawType2;
                    type = type2;
                    linkedHashMap = linkedHashMap2;
                    if (eVar2 == null) {
                        throw new IllegalArgumentException(type + " declares multiple JSON fields named " + eVar2.f5674a);
                    }
                    z12 = false;
                } else {
                    i10 = i12;
                    i11 = length;
                    fieldArr = declaredFields;
                    cls2 = rawType2;
                    type = type2;
                    linkedHashMap = linkedHashMap2;
                }
                i12 = i10 + 1;
                rawType2 = cls2;
                linkedHashMap2 = linkedHashMap;
                declaredFields = fieldArr;
                length = i11;
                type2 = type;
                this = this;
            }
            Class cls7 = rawType2;
            typeToken3 = TypeToken.get(tm.a.l0(typeToken3.getType(), cls7, cls7.getGenericSuperclass(), new HashMap()));
            rawType2 = typeToken3.getRawType();
        }
        return linkedHashMap2;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0063  */
    /* JADX WARN: Code duplicated, block: B:31:0x0067  */
    /* JADX WARN: Code duplicated, block: B:33:0x0071  */
    /* JADX WARN: Code duplicated, block: B:34:0x0073 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x0075  */
    /* JADX WARN: Code duplicated, block: B:36:0x0078  */
    /* JADX WARN: Code duplicated, block: B:39:0x0080  */
    /* JADX WARN: Code duplicated, block: B:42:0x008b  */
    public final boolean d(Field field, boolean z2) {
        boolean z3;
        boolean z9;
        List list;
        Iterator it;
        boolean z10;
        Class<?> type = field.getType();
        Excluder excluder = this.f5641i;
        if (excluder.c(type)) {
            z3 = true;
        } else {
            excluder.d(z2);
            z3 = false;
        }
        if (z3) {
            return false;
        }
        if ((field.getModifiers() & excluder.f5601h) != 0 || ((excluder.f5600e != -1.0d && !excluder.f((z7.c) field.getAnnotation(z7.c.class), (z7.d) field.getAnnotation(z7.d.class))) || field.isSynthetic())) {
            z9 = true;
        } else if (!excluder.f5602i) {
            Class<?> type2 = field.getType();
            if (type2.isMemberClass()) {
                if ((type2.getModifiers() & 8) != 0) {
                    z10 = false;
                } else {
                    z10 = true;
                }
            } else {
                z10 = false;
            }
            if (z10) {
                z9 = true;
            } else if (Excluder.e(field.getType())) {
                z9 = true;
            } else {
                if (z2) {
                    list = excluder.f5603j;
                } else {
                    list = excluder.f5604k;
                }
                if (!list.isEmpty()) {
                    it = list.iterator();
                    if (it.hasNext()) {
                        android.support.v4.media.e.w(it.next());
                        throw null;
                    }
                }
                z9 = false;
            }
        } else if (Excluder.e(field.getType())) {
            z9 = true;
        } else {
            if (z2) {
                list = excluder.f5603j;
            } else {
                list = excluder.f5604k;
            }
            if (!list.isEmpty()) {
                it = list.iterator();
                if (it.hasNext()) {
                    android.support.v4.media.e.w(it.next());
                    throw null;
                }
            }
            z9 = false;
        }
        return !z9;
    }
}
