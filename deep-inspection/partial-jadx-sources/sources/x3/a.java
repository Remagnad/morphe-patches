package x3;

import gi.k;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.util.HashMap;
import mm.n;
import y3.h;

/* JADX INFO: loaded from: classes.dex */
public final class a implements InvocationHandler {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final bn.c f25137a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final um.c f25138b;

    public a(kotlin.jvm.internal.e eVar, h hVar) {
        this.f25137a = eVar;
        this.f25138b = hVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0024  */
    /* JADX WARN: Code duplicated, block: B:49:0x00d1  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v18 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r5v19 */
    /* JADX WARN: Type inference failed for: r5v23 */
    /* JADX WARN: Type inference failed for: r5v24 */
    /* JADX WARN: Type inference failed for: r5v25 */
    /* JADX WARN: Type inference failed for: r5v27 */
    /* JADX WARN: Type inference failed for: r5v3 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.reflect.InvocationHandler
    public final Object invoke(Object obj, Method method, Object[] objArr) {
        ?? r10;
        ?? r11;
        String str;
        k.m(obj, "obj");
        k.m(method, "method");
        if (k.d(method.getName(), "accept")) {
            if ((objArr != null && objArr.length == 1) == true) {
                r10 = true;
            } else {
                r10 = false;
            }
        } else {
            r10 = false;
        }
        um.c cVar = this.f25138b;
        canonicalName = null;
        canonicalName = null;
        canonicalName = null;
        String canonicalName = null;
        if (r10 != true) {
            if (k.d(method.getName(), "equals") && method.getReturnType().equals(Boolean.TYPE)) {
                if ((objArr != null && objArr.length == 1) == true) {
                    r11 = true;
                } else {
                    r11 = false;
                }
            } else {
                r11 = false;
            }
            if (r11 == true) {
                return Boolean.valueOf(obj == (objArr != null ? objArr[0] : null));
            }
            if ((k.d(method.getName(), "hashCode") && method.getReturnType().equals(Integer.TYPE) && objArr == null) == true) {
                return Integer.valueOf(cVar.hashCode());
            }
            if (k.d(method.getName(), "toString") && method.getReturnType().equals(String.class) && objArr == null) {
                return cVar.toString();
            }
            throw new UnsupportedOperationException("Unexpected method call object:" + obj + ", method: " + method + ", args: " + objArr);
        }
        Object obj2 = objArr != null ? objArr[0] : null;
        bn.c cVar2 = this.f25137a;
        k.m(cVar2, "<this>");
        kotlin.jvm.internal.e eVar = (kotlin.jvm.internal.e) cVar2;
        if (eVar.c(obj2)) {
            k.k(obj2, "null cannot be cast to non-null type T of kotlin.reflect.KClasses.cast");
            cVar.invoke(obj2);
            return n.f17980a;
        }
        StringBuilder sb2 = new StringBuilder("Value cannot be cast to ");
        Class cls = eVar.f16613e;
        k.m(cls, "jClass");
        if (!cls.isAnonymousClass() && !cls.isLocalClass()) {
            boolean zIsArray = cls.isArray();
            HashMap map = kotlin.jvm.internal.e.f16611i;
            if (zIsArray) {
                Class<?> componentType = cls.getComponentType();
                if (componentType.isPrimitive() && (str = (String) map.get(componentType.getName())) != null) {
                    canonicalName = str.concat("Array");
                }
                if (canonicalName == null) {
                    canonicalName = "kotlin.Array";
                }
            } else {
                canonicalName = (String) map.get(cls.getName());
                if (canonicalName == null) {
                    canonicalName = cls.getCanonicalName();
                }
            }
        }
        sb2.append(canonicalName);
        throw new ClassCastException(sb2.toString());
    }
}
