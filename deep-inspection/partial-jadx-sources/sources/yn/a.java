package yn;

import java.lang.reflect.AccessibleObject;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ThreadLocal f26181c = new ThreadLocal();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f26182a = 37;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f26183b = 17;

    public static void b(Object obj, Class cls, a aVar, String[] strArr) {
        int i6;
        ThreadLocal threadLocal = f26181c;
        Set set = (Set) threadLocal.get();
        if (set != null && set.contains(new c(obj))) {
            return;
        }
        try {
            Set hashSet = (Set) threadLocal.get();
            if (hashSet == null) {
                hashSet = new HashSet();
                threadLocal.set(hashSet);
            }
            hashSet.add(new c(obj));
            Field[] declaredFields = cls.getDeclaredFields();
            AccessibleObject.setAccessible(declaredFields, true);
            for (Field field : declaredFields) {
                String name = field.getName();
                if (name != null) {
                    int i10 = 0;
                    while (true) {
                        if (i10 >= strArr.length) {
                            i6 = -1;
                            break;
                        } else {
                            if (name.equals(strArr[i10])) {
                                i6 = i10;
                                break;
                            }
                            i10++;
                        }
                    }
                } else {
                    i6 = 0;
                    while (true) {
                        if (i6 >= strArr.length) {
                            i6 = -1;
                            break;
                        } else if (strArr[i6] == null) {
                            break;
                        } else {
                            i6++;
                        }
                    }
                }
                if (!(i6 != -1) && !field.getName().contains("$") && !Modifier.isTransient(field.getModifiers()) && !Modifier.isStatic(field.getModifiers()) && !field.isAnnotationPresent(b.class)) {
                    try {
                        aVar.a(field.get(obj));
                    } catch (IllegalAccessException unused) {
                        throw new InternalError("Unexpected IllegalAccessException");
                    }
                }
            }
            Set set2 = (Set) threadLocal.get();
            if (set2 != null) {
                set2.remove(new c(obj));
                if (set2.isEmpty()) {
                    threadLocal.remove();
                }
            }
        } catch (Throwable th2) {
            Set set3 = (Set) threadLocal.get();
            if (set3 != null) {
                set3.remove(new c(obj));
                if (set3.isEmpty()) {
                    threadLocal.remove();
                }
            }
            throw th2;
        }
    }

    public final void a(Object obj) {
        int i6 = this.f26182a;
        if (obj == null) {
            this.f26183b *= i6;
            return;
        }
        if (!obj.getClass().isArray()) {
            this.f26183b = obj.hashCode() + (this.f26183b * i6);
            return;
        }
        int i10 = 0;
        if (obj instanceof long[]) {
            long[] jArr = (long[]) obj;
            int length = jArr.length;
            while (i10 < length) {
                long j10 = jArr[i10];
                this.f26183b = (this.f26183b * i6) + ((int) (j10 ^ (j10 >> 32)));
                i10++;
            }
            return;
        }
        if (obj instanceof int[]) {
            int[] iArr = (int[]) obj;
            int length2 = iArr.length;
            while (i10 < length2) {
                this.f26183b = (this.f26183b * i6) + iArr[i10];
                i10++;
            }
            return;
        }
        if (obj instanceof short[]) {
            short[] sArr = (short[]) obj;
            int length3 = sArr.length;
            while (i10 < length3) {
                this.f26183b = (this.f26183b * i6) + sArr[i10];
                i10++;
            }
            return;
        }
        if (obj instanceof char[]) {
            char[] cArr = (char[]) obj;
            int length4 = cArr.length;
            while (i10 < length4) {
                this.f26183b = (this.f26183b * i6) + cArr[i10];
                i10++;
            }
            return;
        }
        if (obj instanceof byte[]) {
            byte[] bArr = (byte[]) obj;
            int length5 = bArr.length;
            while (i10 < length5) {
                this.f26183b = (this.f26183b * i6) + bArr[i10];
                i10++;
            }
            return;
        }
        if (obj instanceof double[]) {
            double[] dArr = (double[]) obj;
            int length6 = dArr.length;
            while (i10 < length6) {
                long jDoubleToLongBits = Double.doubleToLongBits(dArr[i10]);
                this.f26183b = (this.f26183b * i6) + ((int) (jDoubleToLongBits ^ (jDoubleToLongBits >> 32)));
                i10++;
            }
            return;
        }
        if (obj instanceof float[]) {
            float[] fArr = (float[]) obj;
            int length7 = fArr.length;
            while (i10 < length7) {
                this.f26183b = Float.floatToIntBits(fArr[i10]) + (this.f26183b * i6);
                i10++;
            }
            return;
        }
        if (!(obj instanceof boolean[])) {
            Object[] objArr = (Object[]) obj;
            int length8 = objArr.length;
            while (i10 < length8) {
                a(objArr[i10]);
                i10++;
            }
            return;
        }
        boolean[] zArr = (boolean[]) obj;
        int length9 = zArr.length;
        while (i10 < length9) {
            this.f26183b = (this.f26183b * i6) + (!zArr[i10] ? 1 : 0);
            i10++;
        }
    }

    public final int hashCode() {
        return this.f26183b;
    }
}
