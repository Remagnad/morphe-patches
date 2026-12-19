package kotlinx.coroutines.internal;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.CopyableThrowable;
import mm.g;
import nm.j;
import uh.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class ExceptionsConstructorKt {
    private static final CtorCache ctorCache;
    private static final int throwableFields = fieldsCountOrDefault(Throwable.class, -1);

    /* JADX INFO: renamed from: kotlinx.coroutines.internal.ExceptionsConstructorKt$safeCtor$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ c $block;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(c cVar) {
            super(1);
            this.$block = cVar;
        }

        @Override // um.c
        public final Throwable invoke(Throwable th2) {
            Object objN;
            try {
                objN = (Throwable) this.$block.invoke(th2);
            } catch (Throwable th3) {
                objN = a.n(th3);
            }
            if (objN instanceof g) {
                objN = null;
            }
            return (Throwable) objN;
        }
    }

    static {
        CtorCache ctorCache2;
        try {
            ctorCache2 = FastServiceLoaderKt.getANDROID_DETECTED() ? WeakMapCtorCache.INSTANCE : ClassValueCtorCache.INSTANCE;
        } catch (Throwable unused) {
            ctorCache2 = WeakMapCtorCache.INSTANCE;
        }
        ctorCache = ctorCache2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final <E extends Throwable> c createConstructor(Class<E> cls) {
        ExceptionsConstructorKt$createConstructor$nullResult$1 exceptionsConstructorKt$createConstructor$nullResult$1 = ExceptionsConstructorKt$createConstructor$nullResult$1.INSTANCE;
        if (throwableFields != fieldsCountOrDefault(cls, 0)) {
            return exceptionsConstructorKt$createConstructor$nullResult$1;
        }
        Object[] constructors = cls.getConstructors();
        Comparator comparator = new Comparator() { // from class: kotlinx.coroutines.internal.ExceptionsConstructorKt$createConstructor$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t10, T t11) {
                return gi.k.q(Integer.valueOf(((Constructor) t11).getParameterTypes().length), Integer.valueOf(((Constructor) t10).getParameterTypes().length));
            }
        };
        gi.k.m(constructors, "<this>");
        if (!(constructors.length == 0)) {
            constructors = Arrays.copyOf(constructors, constructors.length);
            gi.k.l(constructors, "copyOf(this, size)");
            j.k1(constructors, comparator);
        }
        Iterator it = j.a1(constructors).iterator();
        while (it.hasNext()) {
            c cVarCreateSafeConstructor = createSafeConstructor((Constructor) it.next());
            if (cVarCreateSafeConstructor != null) {
                return cVarCreateSafeConstructor;
            }
        }
        return exceptionsConstructorKt$createConstructor$nullResult$1;
    }

    private static final c createSafeConstructor(Constructor<?> constructor) {
        Class<?>[] parameterTypes = constructor.getParameterTypes();
        int length = parameterTypes.length;
        if (length == 0) {
            return new ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$4(constructor);
        }
        if (length != 1) {
            if (length == 2 && gi.k.d(parameterTypes[0], String.class) && gi.k.d(parameterTypes[1], Throwable.class)) {
                return new ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$1(constructor);
            }
            return null;
        }
        Class<?> cls = parameterTypes[0];
        if (gi.k.d(cls, Throwable.class)) {
            return new ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$2(constructor);
        }
        if (gi.k.d(cls, String.class)) {
            return new ExceptionsConstructorKt$createSafeConstructor$$inlined$safeCtor$3(constructor);
        }
        return null;
    }

    private static final int fieldsCount(Class<?> cls, int i6) {
        do {
            int i10 = 0;
            for (Field field : cls.getDeclaredFields()) {
                if (!Modifier.isStatic(field.getModifiers())) {
                    i10++;
                }
            }
            i6 += i10;
            cls = cls.getSuperclass();
        } while (cls != null);
        return i6;
    }

    public static /* synthetic */ int fieldsCount$default(Class cls, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = 0;
        }
        return fieldsCount(cls, i6);
    }

    private static final int fieldsCountOrDefault(Class<?> cls, int i6) {
        Object objN;
        gi.k.m(cls, "<this>");
        a0.a(cls);
        try {
            objN = Integer.valueOf(fieldsCount$default(cls, 0, 1, null));
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        Object objValueOf = Integer.valueOf(i6);
        if (objN instanceof g) {
            objN = objValueOf;
        }
        return ((Number) objN).intValue();
    }

    private static final c safeCtor(c cVar) {
        return new AnonymousClass1(cVar);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <E extends Throwable> E tryCopyException(E e3) {
        Object objN;
        if (!(e3 instanceof CopyableThrowable)) {
            return (E) ctorCache.get(e3.getClass()).invoke(e3);
        }
        try {
            objN = ((CopyableThrowable) e3).createCopy();
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        if (objN instanceof g) {
            objN = null;
        }
        return (E) objN;
    }
}
