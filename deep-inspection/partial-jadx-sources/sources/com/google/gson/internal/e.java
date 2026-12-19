package com.google.gson.internal;

import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Constructor;
import java.lang.reflect.Modifier;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.Collection;
import java.util.EnumMap;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.Set;
import java.util.SortedMap;
import java.util.SortedSet;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ConcurrentNavigableMap;
import u4.b1;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f5716a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f5717b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f5718c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f5719d;

    public e(List list, Map map, boolean z2) {
        this.f5716a = 0;
        this.f5718c = map;
        this.f5717b = z2;
        this.f5719d = list;
    }

    public static String a(Class cls) {
        int modifiers = cls.getModifiers();
        if (Modifier.isInterface(modifiers)) {
            return "Interfaces can't be instantiated! Register an InstanceCreator or a TypeAdapter for this type. Interface name: ".concat(cls.getName());
        }
        if (Modifier.isAbstract(modifiers)) {
            return "Abstract classes can't be instantiated! Register an InstanceCreator or a TypeAdapter for this type. Class name: ".concat(cls.getName());
        }
        return null;
    }

    public final m b(TypeToken typeToken) {
        m fVar;
        String str;
        m dVar;
        Type type = typeToken.getType();
        Class rawType = typeToken.getRawType();
        android.support.v4.media.e.w(((Map) this.f5718c).get(type));
        android.support.v4.media.e.w(((Map) this.f5718c).get(rawType));
        b1 b1Var = null;
        int i6 = 4;
        if (EnumSet.class.isAssignableFrom(rawType)) {
            fVar = new r6.c(i6, type);
        } else {
            fVar = rawType == EnumMap.class ? new w6.f(i6, type) : null;
        }
        if (fVar != null) {
            return fVar;
        }
        xn.s.A((List) this.f5719d);
        if (Modifier.isAbstract(rawType.getModifiers())) {
            dVar = null;
        } else {
            try {
                Constructor declaredConstructor = rawType.getDeclaredConstructor(new Class[0]);
                g.b bVar = b8.c.f3642a;
                try {
                    declaredConstructor.setAccessible(true);
                    str = null;
                } catch (Exception e3) {
                    str = "Failed making constructor '" + b8.c.b(declaredConstructor) + "' accessible; either increase its visibility or write a custom InstanceCreator or TypeAdapter for its declaring type: " + e3.getMessage();
                }
                dVar = str != null ? new d(str) : new r6.c(5, declaredConstructor);
            } catch (NoSuchMethodException unused) {
                dVar = null;
            }
        }
        if (dVar != null) {
            return dVar;
        }
        if (Collection.class.isAssignableFrom(rawType)) {
            if (SortedSet.class.isAssignableFrom(rawType)) {
                b1Var = new b1(14);
            } else if (Set.class.isAssignableFrom(rawType)) {
                b1Var = new b1(15);
            } else {
                b1Var = Queue.class.isAssignableFrom(rawType) ? new b1(16) : new b1(17);
            }
        } else if (Map.class.isAssignableFrom(rawType)) {
            if (ConcurrentNavigableMap.class.isAssignableFrom(rawType)) {
                b1Var = new b1(18);
            } else if (ConcurrentMap.class.isAssignableFrom(rawType)) {
                b1Var = new b1(19);
            } else if (SortedMap.class.isAssignableFrom(rawType)) {
                b1Var = new b1(20);
            } else {
                b1Var = (!(type instanceof ParameterizedType) || String.class.isAssignableFrom(TypeToken.get(((ParameterizedType) type).getActualTypeArguments()[0]).getRawType())) ? new b1(22) : new b1(21);
            }
        }
        if (b1Var != null) {
            return b1Var;
        }
        String strA = a(rawType);
        if (strA != null) {
            return new c6.e(strA, 1);
        }
        if (this.f5717b) {
            return new android.support.v4.media.n(this, rawType, 26);
        }
        return new c6.e("Unable to create instance of " + rawType + "; usage of JDK Unsafe is disabled. Registering an InstanceCreator or a TypeAdapter for this type, adding a no-args constructor, or enabling usage of JDK Unsafe may fix this problem.", 0);
    }

    public final String toString() {
        switch (this.f5716a) {
            case 0:
                return ((Map) this.f5718c).toString();
            default:
                return super.toString();
        }
    }

    public e(h0.e eVar) {
        this.f5716a = 1;
        this.f5719d = eVar;
        this.f5717b = false;
        this.f5718c = "";
    }
}
