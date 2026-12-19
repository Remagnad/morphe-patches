package kotlin.jvm.internal;

import com.honeyspace.common.log.SALoggingUtils;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements bn.c, d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Map f16610h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final HashMap f16611i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final LinkedHashMap f16612j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Class f16613e;

    static {
        int i6 = 0;
        List listP = uh.a.P(um.a.class, um.c.class, um.e.class, um.f.class, um.g.class, um.h.class, um.i.class, um.j.class, r.a.class, r.a.class, r.a.class, r.a.class, um.b.class, r.a.class, r.a.class, r.a.class, r.a.class, r.a.class, r.a.class, r.a.class, r.a.class, r.a.class, um.d.class);
        ArrayList arrayList = new ArrayList(cn.n.u0(listP, 10));
        for (Object obj : listP) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(new mm.f((Class) obj, Integer.valueOf(i6)));
            i6 = i10;
        }
        f16610h = nm.u.y0(arrayList);
        HashMap map = new HashMap();
        map.put("boolean", "kotlin.Boolean");
        map.put("char", "kotlin.Char");
        map.put("byte", "kotlin.Byte");
        map.put("short", "kotlin.Short");
        map.put("int", "kotlin.Int");
        map.put("float", "kotlin.Float");
        map.put(SALoggingUtils.SA_VALUE_LONG, "kotlin.Long");
        map.put("double", "kotlin.Double");
        HashMap map2 = new HashMap();
        map2.put("java.lang.Boolean", "kotlin.Boolean");
        map2.put("java.lang.Character", "kotlin.Char");
        map2.put("java.lang.Byte", "kotlin.Byte");
        map2.put("java.lang.Short", "kotlin.Short");
        map2.put("java.lang.Integer", "kotlin.Int");
        map2.put("java.lang.Float", "kotlin.Float");
        map2.put("java.lang.Long", "kotlin.Long");
        map2.put("java.lang.Double", "kotlin.Double");
        HashMap map3 = new HashMap();
        map3.put("java.lang.Object", "kotlin.Any");
        map3.put("java.lang.String", "kotlin.String");
        map3.put("java.lang.CharSequence", "kotlin.CharSequence");
        map3.put("java.lang.Throwable", "kotlin.Throwable");
        map3.put("java.lang.Cloneable", "kotlin.Cloneable");
        map3.put("java.lang.Number", "kotlin.Number");
        map3.put("java.lang.Comparable", "kotlin.Comparable");
        map3.put("java.lang.Enum", "kotlin.Enum");
        map3.put("java.lang.annotation.Annotation", "kotlin.Annotation");
        map3.put("java.lang.Iterable", "kotlin.collections.Iterable");
        map3.put("java.util.Iterator", "kotlin.collections.Iterator");
        map3.put("java.util.Collection", "kotlin.collections.Collection");
        map3.put("java.util.List", "kotlin.collections.List");
        map3.put("java.util.Set", "kotlin.collections.Set");
        map3.put("java.util.ListIterator", "kotlin.collections.ListIterator");
        map3.put("java.util.Map", "kotlin.collections.Map");
        map3.put("java.util.Map$Entry", "kotlin.collections.Map.Entry");
        map3.put("kotlin.jvm.internal.StringCompanionObject", "kotlin.String.Companion");
        map3.put("kotlin.jvm.internal.EnumCompanionObject", "kotlin.Enum.Companion");
        map3.putAll(map);
        map3.putAll(map2);
        Collection<String> collectionValues = map.values();
        gi.k.l(collectionValues, "primitiveFqNames.values");
        for (String str : collectionValues) {
            StringBuilder sb2 = new StringBuilder("kotlin.jvm.internal.");
            gi.k.l(str, "kotlinName");
            sb2.append(dn.n.I0(str, str));
            sb2.append("CompanionObject");
            map3.put(sb2.toString(), str.concat(".Companion"));
        }
        for (Map.Entry entry : f16610h.entrySet()) {
            Class cls = (Class) entry.getKey();
            int iIntValue = ((Number) entry.getValue()).intValue();
            map3.put(cls.getName(), "kotlin.Function" + iIntValue);
        }
        f16611i = map3;
        LinkedHashMap linkedHashMap = new LinkedHashMap(zn.a.Q(map3.size()));
        for (Map.Entry entry2 : map3.entrySet()) {
            Object key = entry2.getKey();
            String str2 = (String) entry2.getValue();
            linkedHashMap.put(key, dn.n.I0(str2, str2));
        }
        f16612j = linkedHashMap;
    }

    public e(Class cls) {
        gi.k.m(cls, "jClass");
        this.f16613e = cls;
    }

    @Override // kotlin.jvm.internal.d
    public final Class a() {
        return this.f16613e;
    }

    public final String b() {
        String str;
        Class cls = this.f16613e;
        gi.k.m(cls, "jClass");
        String strConcat = null;
        if (cls.isAnonymousClass()) {
            return null;
        }
        if (!cls.isLocalClass()) {
            boolean zIsArray = cls.isArray();
            LinkedHashMap linkedHashMap = f16612j;
            if (!zIsArray) {
                String str2 = (String) linkedHashMap.get(cls.getName());
                return str2 == null ? cls.getSimpleName() : str2;
            }
            Class<?> componentType = cls.getComponentType();
            if (componentType.isPrimitive() && (str = (String) linkedHashMap.get(componentType.getName())) != null) {
                strConcat = str.concat("Array");
            }
            return strConcat == null ? "Array" : strConcat;
        }
        String simpleName = cls.getSimpleName();
        Method enclosingMethod = cls.getEnclosingMethod();
        if (enclosingMethod != null) {
            return dn.n.H0(simpleName, enclosingMethod.getName() + '$');
        }
        Constructor<?> enclosingConstructor = cls.getEnclosingConstructor();
        if (enclosingConstructor != null) {
            return dn.n.H0(simpleName, enclosingConstructor.getName() + '$');
        }
        int iIndexOf = simpleName.indexOf(36, 0);
        if (iIndexOf == -1) {
            return simpleName;
        }
        String strSubstring = simpleName.substring(iIndexOf + 1, simpleName.length());
        gi.k.l(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public final boolean c(Object obj) {
        Class clsF = this.f16613e;
        gi.k.m(clsF, "jClass");
        Map map = f16610h;
        gi.k.k(map, "null cannot be cast to non-null type kotlin.collections.Map<K of kotlin.collections.MapsKt__MapsKt.get, V of kotlin.collections.MapsKt__MapsKt.get>");
        Integer num = (Integer) map.get(clsF);
        if (num != null) {
            return uh.a.K(num.intValue(), obj);
        }
        if (clsF.isPrimitive()) {
            clsF = tm.a.F(a0.a(clsF));
        }
        return clsF.isInstance(obj);
    }

    public final boolean equals(Object obj) {
        return (obj instanceof e) && gi.k.d(tm.a.F(this), tm.a.F((bn.c) obj));
    }

    public final int hashCode() {
        return tm.a.F(this).hashCode();
    }

    public final String toString() {
        return this.f16613e.toString() + " (Kotlin reflection is not available)";
    }
}
