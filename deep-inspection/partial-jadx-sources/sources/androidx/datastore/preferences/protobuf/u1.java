package androidx.datastore.preferences.protobuf;

import com.samsung.android.sdk.cover.ScoverState;
import java.lang.reflect.Field;
import java.nio.Buffer;
import java.nio.ByteOrder;
import java.security.AccessController;
import java.util.logging.Level;
import java.util.logging.Logger;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public abstract class u1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Logger f1875a = Logger.getLogger(u1.class.getName());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Unsafe f1876b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Class f1877c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final t1 f1878d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final boolean f1879e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f1880f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final long f1881g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final boolean f1882h;

    /* JADX WARN: Code duplicated, block: B:11:0x003d  */
    /* JADX WARN: Code duplicated, block: B:124:0x0282  */
    /* JADX WARN: Code duplicated, block: B:130:0x0292  */
    /* JADX WARN: Code duplicated, block: B:131:0x0294  */
    static {
        t1 s1Var;
        boolean z2;
        boolean z3;
        boolean z9;
        Field fieldD;
        boolean z10;
        t1 t1Var;
        Unsafe unsafeO = o();
        f1876b = unsafeO;
        f1877c = d.f1743a;
        Class<?> cls = Long.TYPE;
        boolean zE = e(cls);
        Class<?> cls2 = Integer.TYPE;
        boolean zE2 = e(cls2);
        boolean z11 = false;
        if (unsafeO == null) {
            s1Var = null;
        } else if (!d.a()) {
            s1Var = new s1(unsafeO);
        } else if (zE) {
            s1Var = new r1(unsafeO, 1);
        } else if (zE2) {
            s1Var = new r1(unsafeO, 0);
        } else {
            s1Var = null;
        }
        f1878d = s1Var;
        if (unsafeO != null) {
            try {
                Class<?> cls3 = unsafeO.getClass();
                cls3.getMethod("objectFieldOffset", Field.class);
                cls3.getMethod("getLong", Object.class, cls);
                if (d() != null) {
                    if (!d.a()) {
                        cls3.getMethod("getByte", cls);
                        cls3.getMethod("putByte", cls, Byte.TYPE);
                        cls3.getMethod("getInt", cls);
                        cls3.getMethod("putInt", cls, cls2);
                        cls3.getMethod("getLong", cls);
                        cls3.getMethod("putLong", cls, cls);
                        cls3.getMethod("copyMemory", cls, cls, cls);
                        cls3.getMethod("copyMemory", Object.class, cls, Object.class, cls, cls);
                    }
                    z11 = true;
                }
            } catch (Throwable th2) {
                f1875a.log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th2);
                z11 = false;
            }
        }
        f1879e = z11;
        Unsafe unsafe = f1876b;
        if (unsafe == null) {
            z2 = false;
            z3 = true;
            z9 = false;
        } else {
            try {
                Class<?> cls4 = unsafe.getClass();
                try {
                    Class<?>[] clsArr = new Class[1];
                    boolean z12 = false;
                    try {
                        clsArr[0] = Field.class;
                        cls4.getMethod("objectFieldOffset", clsArr);
                        cls4.getMethod("arrayBaseOffset", Class.class);
                        Class<?>[] clsArr2 = new Class[1];
                        try {
                            clsArr2[0] = Class.class;
                            cls4.getMethod("arrayIndexScale", clsArr2);
                            Class<?>[] clsArr3 = new Class[2];
                            clsArr3[0] = Object.class;
                            Class<?> cls5 = Long.TYPE;
                            boolean z13 = true;
                            try {
                                clsArr3[1] = cls5;
                                cls4.getMethod("getInt", clsArr3);
                                Class<?>[] clsArr4 = new Class[3];
                                z12 = false;
                                try {
                                    clsArr4[0] = Object.class;
                                    clsArr4[1] = cls5;
                                    clsArr4[2] = Integer.TYPE;
                                    cls4.getMethod("putInt", clsArr4);
                                    Class<?>[] clsArr5 = new Class[2];
                                    boolean z14 = false;
                                    try {
                                        clsArr5[0] = Object.class;
                                        try {
                                            clsArr5[1] = cls5;
                                            cls4.getMethod("getLong", clsArr5);
                                            Class<?>[] clsArr6 = new Class[3];
                                            clsArr6[0] = Object.class;
                                            try {
                                                clsArr6[1] = cls5;
                                                clsArr6[2] = cls5;
                                                cls4.getMethod("putLong", clsArr6);
                                                Class<?>[] clsArr7 = new Class[2];
                                                clsArr7[0] = Object.class;
                                                z13 = true;
                                                clsArr7[1] = cls5;
                                                cls4.getMethod("getObject", clsArr7);
                                                Class<?>[] clsArr8 = new Class[3];
                                                z2 = false;
                                                try {
                                                    clsArr8[0] = Object.class;
                                                    clsArr8[1] = cls5;
                                                    clsArr8[2] = Object.class;
                                                    cls4.getMethod("putObject", clsArr8);
                                                    if (d.a()) {
                                                        z2 = false;
                                                        z3 = true;
                                                        z9 = true;
                                                    } else {
                                                        Class<?>[] clsArr9 = new Class[2];
                                                        z14 = false;
                                                        clsArr9[0] = Object.class;
                                                        boolean z15 = true;
                                                        try {
                                                            clsArr9[1] = cls5;
                                                            cls4.getMethod("getByte", clsArr9);
                                                            Class<?>[] clsArr10 = new Class[3];
                                                            clsArr10[0] = Object.class;
                                                            try {
                                                                clsArr10[1] = cls5;
                                                                clsArr10[2] = Byte.TYPE;
                                                                cls4.getMethod("putByte", clsArr10);
                                                                Class<?>[] clsArr11 = new Class[2];
                                                                z2 = false;
                                                                try {
                                                                    clsArr11[0] = Object.class;
                                                                    clsArr11[1] = cls5;
                                                                    cls4.getMethod("getBoolean", clsArr11);
                                                                    Class<?>[] clsArr12 = new Class[3];
                                                                    clsArr12[0] = Object.class;
                                                                    clsArr12[1] = cls5;
                                                                    clsArr12[2] = Boolean.TYPE;
                                                                    cls4.getMethod("putBoolean", clsArr12);
                                                                    Class<?>[] clsArr13 = new Class[2];
                                                                    clsArr13[0] = Object.class;
                                                                    z15 = true;
                                                                    clsArr13[1] = cls5;
                                                                    cls4.getMethod("getFloat", clsArr13);
                                                                    Class<?>[] clsArr14 = new Class[3];
                                                                    z14 = false;
                                                                    clsArr14[0] = Object.class;
                                                                    clsArr14[1] = cls5;
                                                                    clsArr14[2] = Float.TYPE;
                                                                    cls4.getMethod("putFloat", clsArr14);
                                                                    Class<?>[] clsArr15 = new Class[2];
                                                                    z2 = false;
                                                                    clsArr15[0] = Object.class;
                                                                    z3 = true;
                                                                    try {
                                                                        clsArr15[1] = cls5;
                                                                        cls4.getMethod("getDouble", clsArr15);
                                                                        Class<?>[] clsArr16 = new Class[3];
                                                                        z2 = false;
                                                                        try {
                                                                            clsArr16[0] = Object.class;
                                                                            clsArr16[1] = cls5;
                                                                            clsArr16[2] = Double.TYPE;
                                                                            cls4.getMethod("putDouble", clsArr16);
                                                                            z9 = true;
                                                                        } catch (Throwable th3) {
                                                                            th = th3;
                                                                            f1875a.log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th);
                                                                            z9 = z2;
                                                                        }
                                                                    } catch (Throwable th4) {
                                                                        th = th4;
                                                                        z2 = false;
                                                                        f1875a.log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th);
                                                                        z9 = z2;
                                                                        f1880f = z9;
                                                                        f1881g = b(byte[].class);
                                                                        b(boolean[].class);
                                                                        c(boolean[].class);
                                                                        b(int[].class);
                                                                        c(int[].class);
                                                                        b(long[].class);
                                                                        c(long[].class);
                                                                        b(float[].class);
                                                                        c(float[].class);
                                                                        b(double[].class);
                                                                        c(double[].class);
                                                                        b(Object[].class);
                                                                        c(Object[].class);
                                                                        fieldD = d();
                                                                        if (fieldD != null) {
                                                                            t1Var.j(fieldD);
                                                                        }
                                                                        if (ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN) {
                                                                            z10 = z3;
                                                                        } else {
                                                                            z10 = z2;
                                                                        }
                                                                        f1882h = z10;
                                                                    }
                                                                } catch (Throwable th5) {
                                                                    th = th5;
                                                                    z3 = true;
                                                                    f1875a.log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th);
                                                                    z9 = z2;
                                                                    f1880f = z9;
                                                                    f1881g = b(byte[].class);
                                                                    b(boolean[].class);
                                                                    c(boolean[].class);
                                                                    b(int[].class);
                                                                    c(int[].class);
                                                                    b(long[].class);
                                                                    c(long[].class);
                                                                    b(float[].class);
                                                                    c(float[].class);
                                                                    b(double[].class);
                                                                    c(double[].class);
                                                                    b(Object[].class);
                                                                    c(Object[].class);
                                                                    fieldD = d();
                                                                    if (fieldD != null) {
                                                                        t1Var.j(fieldD);
                                                                    }
                                                                    if (ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN) {
                                                                        z10 = z3;
                                                                    } else {
                                                                        z10 = z2;
                                                                    }
                                                                    f1882h = z10;
                                                                }
                                                            } catch (Throwable th6) {
                                                                th = th6;
                                                                z3 = z15;
                                                            }
                                                        } catch (Throwable th7) {
                                                            th = th7;
                                                            z3 = z15;
                                                            z2 = z14;
                                                        }
                                                    }
                                                } catch (Throwable th8) {
                                                    th = th8;
                                                    z3 = true;
                                                }
                                            } catch (Throwable th9) {
                                                th = th9;
                                                z3 = true;
                                            }
                                        } catch (Throwable th10) {
                                            th = th10;
                                            z2 = false;
                                            z3 = true;
                                        }
                                    } catch (Throwable th11) {
                                        th = th11;
                                        z2 = z14;
                                    }
                                } catch (Throwable th12) {
                                    th = th12;
                                    z3 = true;
                                    z2 = z12;
                                    f1875a.log(Level.WARNING, "platform method missing - proto runtime falling back to safer methods: " + th);
                                    z9 = z2;
                                    f1880f = z9;
                                    f1881g = b(byte[].class);
                                    b(boolean[].class);
                                    c(boolean[].class);
                                    b(int[].class);
                                    c(int[].class);
                                    b(long[].class);
                                    c(long[].class);
                                    b(float[].class);
                                    c(float[].class);
                                    b(double[].class);
                                    c(double[].class);
                                    b(Object[].class);
                                    c(Object[].class);
                                    fieldD = d();
                                    if (fieldD != null) {
                                        t1Var.j(fieldD);
                                    }
                                    if (ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN) {
                                        z10 = z3;
                                    } else {
                                        z10 = z2;
                                    }
                                    f1882h = z10;
                                }
                            } catch (Throwable th13) {
                                th = th13;
                                z3 = z13;
                            }
                        } catch (Throwable th14) {
                            th = th14;
                            z2 = false;
                        }
                    } catch (Throwable th15) {
                        th = th15;
                        z3 = true;
                    }
                } catch (Throwable th16) {
                    th = th16;
                    z3 = true;
                }
            } catch (Throwable th17) {
                th = th17;
                z2 = false;
            }
        }
        f1880f = z9;
        f1881g = b(byte[].class);
        b(boolean[].class);
        c(boolean[].class);
        b(int[].class);
        c(int[].class);
        b(long[].class);
        c(long[].class);
        b(float[].class);
        c(float[].class);
        b(double[].class);
        c(double[].class);
        b(Object[].class);
        c(Object[].class);
        fieldD = d();
        if (fieldD != null && (t1Var = f1878d) != null) {
            t1Var.j(fieldD);
        }
        if (ByteOrder.nativeOrder() == ByteOrder.BIG_ENDIAN) {
            z10 = z3;
        } else {
            z10 = z2;
        }
        f1882h = z10;
    }

    public static Object a(Class cls) {
        try {
            return f1876b.allocateInstance(cls);
        } catch (InstantiationException e3) {
            throw new IllegalStateException(e3);
        }
    }

    public static int b(Class cls) {
        if (f1880f) {
            return f1878d.a(cls);
        }
        return -1;
    }

    public static void c(Class cls) {
        if (f1880f) {
            f1878d.b(cls);
        }
    }

    public static Field d() {
        Field declaredField;
        Field declaredField2;
        if (d.a()) {
            try {
                declaredField2 = Buffer.class.getDeclaredField("effectiveDirectAddress");
            } catch (Throwable unused) {
                declaredField2 = null;
            }
            if (declaredField2 != null) {
                return declaredField2;
            }
        }
        try {
            declaredField = Buffer.class.getDeclaredField("address");
        } catch (Throwable unused2) {
            declaredField = null;
        }
        if (declaredField == null || declaredField.getType() != Long.TYPE) {
            return null;
        }
        return declaredField;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean e(Class cls) {
        if (!d.a()) {
            return false;
        }
        try {
            Class cls2 = f1877c;
            Class cls3 = Boolean.TYPE;
            cls2.getMethod("peekLong", cls, cls3);
            cls2.getMethod("pokeLong", cls, Long.TYPE, cls3);
            Class cls4 = Integer.TYPE;
            cls2.getMethod("pokeInt", cls, cls4, cls3);
            cls2.getMethod("peekInt", cls, cls3);
            cls2.getMethod("pokeByte", cls, Byte.TYPE);
            cls2.getMethod("peekByte", cls);
            cls2.getMethod("pokeByteArray", cls, byte[].class, cls4, cls4);
            cls2.getMethod("peekByteArray", cls, byte[].class, cls4, cls4);
            return true;
        } catch (Throwable unused) {
            return false;
        }
    }

    public static boolean f(Object obj, long j10) {
        return f1878d.c(obj, j10);
    }

    public static byte g(byte[] bArr, long j10) {
        return f1878d.d(bArr, f1881g + j10);
    }

    public static byte h(Object obj, long j10) {
        return (byte) ((l(obj, (-4) & j10) >>> ((int) (((~j10) & 3) << 3))) & ScoverState.TYPE_NFC_SMART_COVER);
    }

    public static byte i(Object obj, long j10) {
        return (byte) ((l(obj, (-4) & j10) >>> ((int) ((j10 & 3) << 3))) & ScoverState.TYPE_NFC_SMART_COVER);
    }

    public static double j(Object obj, long j10) {
        return f1878d.e(obj, j10);
    }

    public static float k(Object obj, long j10) {
        return f1878d.f(obj, j10);
    }

    public static int l(Object obj, long j10) {
        return f1878d.g(obj, j10);
    }

    public static long m(Object obj, long j10) {
        return f1878d.h(obj, j10);
    }

    public static Object n(Object obj, long j10) {
        return f1878d.i(obj, j10);
    }

    public static Unsafe o() {
        try {
            return (Unsafe) AccessController.doPrivileged(new q1());
        } catch (Throwable unused) {
            return null;
        }
    }

    public static void p(byte[] bArr, long j10, byte b3) {
        f1878d.l(bArr, f1881g + j10, b3);
    }

    public static void q(Object obj, long j10, byte b3) {
        long j11 = (-4) & j10;
        int iL = l(obj, j11);
        int i6 = ((~((int) j10)) & 3) << 3;
        s(((255 & b3) << i6) | (iL & (~(ScoverState.TYPE_NFC_SMART_COVER << i6))), j11, obj);
    }

    public static void r(Object obj, long j10, byte b3) {
        long j11 = (-4) & j10;
        int i6 = (((int) j10) & 3) << 3;
        s(((255 & b3) << i6) | (l(obj, j11) & (~(ScoverState.TYPE_NFC_SMART_COVER << i6))), j11, obj);
    }

    public static void s(int i6, long j10, Object obj) {
        f1878d.o(i6, j10, obj);
    }

    public static void t(Object obj, long j10, long j11) {
        f1878d.p(obj, j10, j11);
    }

    public static void u(long j10, Object obj, Object obj2) {
        f1878d.q(j10, obj, obj2);
    }
}
