package com.google.gson.internal.bind;

import androidx.appcompat.widget.b3;
import com.google.gson.a0;
import com.google.gson.b0;
import com.google.gson.j;
import com.google.gson.l;
import com.google.gson.m;
import com.google.gson.n;
import com.google.gson.o;
import com.google.gson.p;
import com.google.gson.q;
import com.google.gson.reflect.TypeToken;
import java.io.IOException;
import java.io.Serializable;
import java.lang.reflect.Field;
import java.math.BigDecimal;
import java.math.BigInteger;
import java.net.InetAddress;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.security.AccessController;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.BitSet;
import java.util.Calendar;
import java.util.Currency;
import java.util.GregorianCalendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.StringTokenizer;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicIntegerArray;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {
    public static final b0 A;
    public static final b0 B;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b0 f5688a = new TypeAdapters$31(Class.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$1
        @Override // com.google.gson.a0
        public final Object b(c8.a aVar) {
            throw new UnsupportedOperationException("Attempted to deserialize a java.lang.Class. Forgot to register a type adapter?");
        }

        @Override // com.google.gson.a0
        public final void c(c8.b bVar, Object obj) {
            throw new UnsupportedOperationException("Attempted to serialize java.lang.Class: " + ((Class) obj).getName() + ". Forgot to register a type adapter?");
        }
    }.a());

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b0 f5689b = new TypeAdapters$31(BitSet.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$2
        @Override // com.google.gson.a0
        public final Object b(c8.a aVar) throws IOException {
            boolean zH0;
            BitSet bitSet = new BitSet();
            aVar.N();
            int iR0 = aVar.r0();
            int i6 = 0;
            while (iR0 != 2) {
                int iG = b3.g(iR0);
                if (iG == 5 || iG == 6) {
                    int iJ0 = aVar.j0();
                    if (iJ0 == 0) {
                        zH0 = false;
                    } else {
                        if (iJ0 != 1) {
                            StringBuilder sbF = b3.f("Invalid bitset value ", iJ0, ", expected 0 or 1; at path ");
                            sbF.append(aVar.d0(true));
                            throw new n(sbF.toString());
                        }
                        zH0 = true;
                    }
                } else {
                    if (iG != 7) {
                        throw new n("Invalid bitset value type: " + android.support.v4.media.e.F(iR0) + "; at path " + aVar.d0(false));
                    }
                    zH0 = aVar.h0();
                }
                if (zH0) {
                    bitSet.set(i6);
                }
                i6++;
                iR0 = aVar.r0();
            }
            aVar.a0();
            return bitSet;
        }

        @Override // com.google.gson.a0
        public final void c(c8.b bVar, Object obj) throws IOException {
            BitSet bitSet = (BitSet) obj;
            bVar.U();
            int length = bitSet.length();
            for (int i6 = 0; i6 < length; i6++) {
                bVar.i0(bitSet.get(i6) ? 1L : 0L);
            }
            bVar.a0();
        }
    }.a());

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a0 f5690c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b0 f5691d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b0 f5692e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b0 f5693f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final b0 f5694g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b0 f5695h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final b0 f5696i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final b0 f5697j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final a0 f5698k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final b0 f5699l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final a0 f5700m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final a0 f5701n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final a0 f5702o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final b0 f5703p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final b0 f5704q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public static final b0 f5705r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final b0 f5706s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final b0 f5707t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final b0 f5708u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final b0 f5709v;
    public static final b0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final b0 f5710x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final b0 f5711y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final a0 f5712z;

    static {
        a0 a0Var = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$3
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                int iR0 = aVar.r0();
                if (iR0 != 9) {
                    return iR0 == 6 ? Boolean.valueOf(Boolean.parseBoolean(aVar.p0())) : Boolean.valueOf(aVar.h0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.j0((Boolean) obj);
            }
        };
        f5690c = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$4
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return Boolean.valueOf(aVar.p0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Boolean bool = (Boolean) obj;
                bVar.l0(bool == null ? "null" : bool.toString());
            }
        };
        f5691d = new TypeAdapters$32(Boolean.TYPE, Boolean.class, a0Var);
        f5692e = new TypeAdapters$32(Byte.TYPE, Byte.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$5
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                try {
                    int iJ0 = aVar.j0();
                    if (iJ0 <= 255 && iJ0 >= -128) {
                        return Byte.valueOf((byte) iJ0);
                    }
                    StringBuilder sbF = b3.f("Lossy conversion from ", iJ0, " to byte; at path ");
                    sbF.append(aVar.d0(true));
                    throw new n(sbF.toString());
                } catch (NumberFormatException e3) {
                    throw new n(e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                } else {
                    bVar.i0(number.byteValue());
                }
            }
        });
        f5693f = new TypeAdapters$32(Short.TYPE, Short.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$6
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                try {
                    int iJ0 = aVar.j0();
                    if (iJ0 <= 65535 && iJ0 >= -32768) {
                        return Short.valueOf((short) iJ0);
                    }
                    StringBuilder sbF = b3.f("Lossy conversion from ", iJ0, " to short; at path ");
                    sbF.append(aVar.d0(true));
                    throw new n(sbF.toString());
                } catch (NumberFormatException e3) {
                    throw new n(e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                } else {
                    bVar.i0(number.shortValue());
                }
            }
        });
        f5694g = new TypeAdapters$32(Integer.TYPE, Integer.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$7
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                try {
                    return Integer.valueOf(aVar.j0());
                } catch (NumberFormatException e3) {
                    throw new n(e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                } else {
                    bVar.i0(number.intValue());
                }
            }
        });
        f5695h = new TypeAdapters$31(AtomicInteger.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$8
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) {
                try {
                    return new AtomicInteger(aVar.j0());
                } catch (NumberFormatException e3) {
                    throw new n(e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.i0(((AtomicInteger) obj).get());
            }
        }.a());
        f5696i = new TypeAdapters$31(AtomicBoolean.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$9
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) {
                return new AtomicBoolean(aVar.h0());
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.m0(((AtomicBoolean) obj).get());
            }
        }.a());
        f5697j = new TypeAdapters$31(AtomicIntegerArray.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$10
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                ArrayList arrayList = new ArrayList();
                aVar.N();
                while (aVar.e0()) {
                    try {
                        arrayList.add(Integer.valueOf(aVar.j0()));
                    } catch (NumberFormatException e3) {
                        throw new n(e3);
                    }
                }
                aVar.a0();
                int size = arrayList.size();
                AtomicIntegerArray atomicIntegerArray = new AtomicIntegerArray(size);
                for (int i6 = 0; i6 < size; i6++) {
                    atomicIntegerArray.set(i6, ((Integer) arrayList.get(i6)).intValue());
                }
                return atomicIntegerArray;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                AtomicIntegerArray atomicIntegerArray = (AtomicIntegerArray) obj;
                bVar.U();
                int length = atomicIntegerArray.length();
                for (int i6 = 0; i6 < length; i6++) {
                    bVar.i0(atomicIntegerArray.get(i6));
                }
                bVar.a0();
            }
        }.a());
        f5698k = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$11
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                try {
                    return Long.valueOf(aVar.k0());
                } catch (NumberFormatException e3) {
                    throw new n(e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                } else {
                    bVar.i0(number.longValue());
                }
            }
        };
        new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$12
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return Float.valueOf((float) aVar.i0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number numberValueOf = (Number) obj;
                if (numberValueOf == null) {
                    bVar.e0();
                    return;
                }
                if (!(numberValueOf instanceof Float)) {
                    numberValueOf = Float.valueOf(numberValueOf.floatValue());
                }
                bVar.k0(numberValueOf);
            }
        };
        new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$13
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return Double.valueOf(aVar.i0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Number number = (Number) obj;
                if (number == null) {
                    bVar.e0();
                } else {
                    bVar.h0(number.doubleValue());
                }
            }
        };
        f5699l = new TypeAdapters$32(Character.TYPE, Character.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$14
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                String strP0 = aVar.p0();
                if (strP0.length() == 1) {
                    return Character.valueOf(strP0.charAt(0));
                }
                StringBuilder sbT = android.support.v4.media.e.t("Expecting character, got: ", strP0, "; at ");
                sbT.append(aVar.d0(true));
                throw new n(sbT.toString());
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Character ch2 = (Character) obj;
                bVar.l0(ch2 == null ? null : String.valueOf(ch2));
            }
        });
        a0 a0Var2 = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$15
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                int iR0 = aVar.r0();
                if (iR0 != 9) {
                    return iR0 == 8 ? Boolean.toString(aVar.h0()) : aVar.p0();
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.l0((String) obj);
            }
        };
        f5700m = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$16
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                String strP0 = aVar.p0();
                try {
                    return new BigDecimal(strP0);
                } catch (NumberFormatException e3) {
                    StringBuilder sbT = android.support.v4.media.e.t("Failed parsing '", strP0, "' as BigDecimal; at path ");
                    sbT.append(aVar.d0(true));
                    throw new n(sbT.toString(), e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.k0((BigDecimal) obj);
            }
        };
        f5701n = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$17
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                String strP0 = aVar.p0();
                try {
                    return new BigInteger(strP0);
                } catch (NumberFormatException e3) {
                    StringBuilder sbT = android.support.v4.media.e.t("Failed parsing '", strP0, "' as BigInteger; at path ");
                    sbT.append(aVar.d0(true));
                    throw new n(sbT.toString(), e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.k0((BigInteger) obj);
            }
        };
        f5702o = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$18
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return new com.google.gson.internal.g(aVar.p0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.k0((com.google.gson.internal.g) obj);
            }
        };
        f5703p = new TypeAdapters$31(String.class, a0Var2);
        f5704q = new TypeAdapters$31(StringBuilder.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$19
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return new StringBuilder(aVar.p0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                StringBuilder sb2 = (StringBuilder) obj;
                bVar.l0(sb2 == null ? null : sb2.toString());
            }
        });
        f5705r = new TypeAdapters$31(StringBuffer.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$20
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return new StringBuffer(aVar.p0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                StringBuffer stringBuffer = (StringBuffer) obj;
                bVar.l0(stringBuffer == null ? null : stringBuffer.toString());
            }
        });
        f5706s = new TypeAdapters$31(URL.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$21
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                } else {
                    String strP0 = aVar.p0();
                    if (!"null".equals(strP0)) {
                        return new URL(strP0);
                    }
                }
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                URL url = (URL) obj;
                bVar.l0(url == null ? null : url.toExternalForm());
            }
        });
        f5707t = new TypeAdapters$31(URI.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$22
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                } else {
                    try {
                        String strP0 = aVar.p0();
                        if (!"null".equals(strP0)) {
                            return new URI(strP0);
                        }
                    } catch (URISyntaxException e3) {
                        throw new n(e3);
                    }
                }
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                URI uri = (URI) obj;
                bVar.l0(uri == null ? null : uri.toASCIIString());
            }
        });
        final a0 a0Var3 = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$23
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() != 9) {
                    return InetAddress.getByName(aVar.p0());
                }
                aVar.n0();
                return null;
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                InetAddress inetAddress = (InetAddress) obj;
                bVar.l0(inetAddress == null ? null : inetAddress.getHostAddress());
            }
        };
        final Class<InetAddress> cls = InetAddress.class;
        f5708u = new b0() { // from class: com.google.gson.internal.bind.TypeAdapters$34
            @Override // com.google.gson.b0
            public final a0 a(j jVar, TypeToken typeToken) {
                final Class<?> rawType = typeToken.getRawType();
                if (cls.isAssignableFrom(rawType)) {
                    return new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$34.1
                        @Override // com.google.gson.a0
                        public final Object b(c8.a aVar) {
                            Object objB = a0Var3.b(aVar);
                            if (objB != null) {
                                Class cls2 = rawType;
                                if (!cls2.isInstance(objB)) {
                                    throw new n("Expected a " + cls2.getName() + " but was " + objB.getClass().getName() + "; at path " + aVar.d0(true));
                                }
                            }
                            return objB;
                        }

                        @Override // com.google.gson.a0
                        public final void c(c8.b bVar, Object obj) {
                            a0Var3.c(bVar, obj);
                        }
                    };
                }
                return null;
            }

            public final String toString() {
                return "Factory[typeHierarchy=" + cls.getName() + ",adapter=" + a0Var3 + "]";
            }
        };
        f5709v = new TypeAdapters$31(UUID.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$24
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                String strP0 = aVar.p0();
                try {
                    return UUID.fromString(strP0);
                } catch (IllegalArgumentException e3) {
                    StringBuilder sbT = android.support.v4.media.e.t("Failed parsing '", strP0, "' as UUID; at path ");
                    sbT.append(aVar.d0(true));
                    throw new n(sbT.toString(), e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                UUID uuid = (UUID) obj;
                bVar.l0(uuid == null ? null : uuid.toString());
            }
        });
        w = new TypeAdapters$31(Currency.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$25
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                String strP0 = aVar.p0();
                try {
                    return Currency.getInstance(strP0);
                } catch (IllegalArgumentException e3) {
                    StringBuilder sbT = android.support.v4.media.e.t("Failed parsing '", strP0, "' as Currency; at path ");
                    sbT.append(aVar.d0(true));
                    throw new n(sbT.toString(), e3);
                }
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                bVar.l0(((Currency) obj).getCurrencyCode());
            }
        }.a());
        final a0 a0Var4 = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$26
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                aVar.U();
                int i6 = 0;
                int i10 = 0;
                int i11 = 0;
                int i12 = 0;
                int i13 = 0;
                int i14 = 0;
                while (aVar.r0() != 4) {
                    String strL0 = aVar.l0();
                    int iJ0 = aVar.j0();
                    if ("year".equals(strL0)) {
                        i6 = iJ0;
                    } else if ("month".equals(strL0)) {
                        i10 = iJ0;
                    } else if ("dayOfMonth".equals(strL0)) {
                        i11 = iJ0;
                    } else if ("hourOfDay".equals(strL0)) {
                        i12 = iJ0;
                    } else if ("minute".equals(strL0)) {
                        i13 = iJ0;
                    } else if ("second".equals(strL0)) {
                        i14 = iJ0;
                    }
                }
                aVar.b0();
                return new GregorianCalendar(i6, i10, i11, i12, i13, i14);
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Calendar calendar = (Calendar) obj;
                if (calendar == null) {
                    bVar.e0();
                    return;
                }
                bVar.Y();
                bVar.c0("year");
                bVar.i0(calendar.get(1));
                bVar.c0("month");
                bVar.i0(calendar.get(2));
                bVar.c0("dayOfMonth");
                bVar.i0(calendar.get(5));
                bVar.c0("hourOfDay");
                bVar.i0(calendar.get(11));
                bVar.c0("minute");
                bVar.i0(calendar.get(12));
                bVar.c0("second");
                bVar.i0(calendar.get(13));
                bVar.b0();
            }
        };
        f5710x = new b0() { // from class: com.google.gson.internal.bind.TypeAdapters$33

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ Class f5658e = Calendar.class;

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ Class f5659h = GregorianCalendar.class;

            @Override // com.google.gson.b0
            public final a0 a(j jVar, TypeToken typeToken) {
                Class rawType = typeToken.getRawType();
                if (rawType == this.f5658e || rawType == this.f5659h) {
                    return a0Var4;
                }
                return null;
            }

            public final String toString() {
                return "Factory[type=" + this.f5658e.getName() + "+" + this.f5659h.getName() + ",adapter=" + a0Var4 + "]";
            }
        };
        f5711y = new TypeAdapters$31(Locale.class, new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$27
            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                if (aVar.r0() == 9) {
                    aVar.n0();
                    return null;
                }
                StringTokenizer stringTokenizer = new StringTokenizer(aVar.p0(), "_");
                String strNextToken = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
                String strNextToken2 = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
                String strNextToken3 = stringTokenizer.hasMoreElements() ? stringTokenizer.nextToken() : null;
                if (strNextToken2 == null && strNextToken3 == null) {
                    return new Locale(strNextToken);
                }
                return strNextToken3 == null ? new Locale(strNextToken, strNextToken2) : new Locale(strNextToken, strNextToken2, strNextToken3);
            }

            @Override // com.google.gson.a0
            public final void c(c8.b bVar, Object obj) throws IOException {
                Locale locale = (Locale) obj;
                bVar.l0(locale == null ? null : locale.toString());
            }
        });
        final a0 a0Var5 = new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$28
            public static m d(c8.a aVar, int i6) throws IOException {
                if (i6 == 0) {
                    throw null;
                }
                int i10 = i6 - 1;
                if (i10 == 5) {
                    return new q(aVar.p0());
                }
                if (i10 == 6) {
                    return new q(new com.google.gson.internal.g(aVar.p0()));
                }
                if (i10 == 7) {
                    return new q(Boolean.valueOf(aVar.h0()));
                }
                if (i10 != 8) {
                    throw new IllegalStateException("Unexpected token: ".concat(android.support.v4.media.e.F(i6)));
                }
                aVar.n0();
                return o.f5797e;
            }

            public static m e(c8.a aVar, int i6) throws IOException {
                if (i6 == 0) {
                    throw null;
                }
                int i10 = i6 - 1;
                if (i10 == 0) {
                    aVar.N();
                    return new l();
                }
                if (i10 != 2) {
                    return null;
                }
                aVar.U();
                return new p();
            }

            public static void f(m mVar, c8.b bVar) throws IOException {
                if (mVar == null || (mVar instanceof o)) {
                    bVar.e0();
                    return;
                }
                boolean z2 = mVar instanceof q;
                if (z2) {
                    if (!z2) {
                        throw new IllegalStateException("Not a JSON Primitive: " + mVar);
                    }
                    q qVar = (q) mVar;
                    Serializable serializable = qVar.f5799e;
                    if (serializable instanceof Number) {
                        bVar.k0(qVar.t());
                        return;
                    } else if (serializable instanceof Boolean) {
                        bVar.m0(serializable instanceof Boolean ? ((Boolean) serializable).booleanValue() : Boolean.parseBoolean(qVar.s()));
                        return;
                    } else {
                        bVar.l0(qVar.s());
                        return;
                    }
                }
                boolean z3 = mVar instanceof l;
                if (z3) {
                    bVar.U();
                    if (!z3) {
                        throw new IllegalStateException("Not a JSON Array: " + mVar);
                    }
                    Iterator it = ((l) mVar).iterator();
                    while (it.hasNext()) {
                        f((m) it.next(), bVar);
                    }
                    bVar.a0();
                    return;
                }
                boolean z9 = mVar instanceof p;
                if (!z9) {
                    throw new IllegalArgumentException("Couldn't write " + mVar.getClass());
                }
                bVar.Y();
                if (!z9) {
                    throw new IllegalStateException("Not a JSON Object: " + mVar);
                }
                for (Map.Entry entry : ((p) mVar).f5798e.entrySet()) {
                    bVar.c0((String) entry.getKey());
                    f((m) entry.getValue(), bVar);
                }
                bVar.b0();
            }

            @Override // com.google.gson.a0
            public final Object b(c8.a aVar) throws IOException {
                int iR0 = aVar.r0();
                m mVarE = e(aVar, iR0);
                if (mVarE == null) {
                    return d(aVar, iR0);
                }
                ArrayDeque arrayDeque = new ArrayDeque();
                while (true) {
                    if (aVar.e0()) {
                        String strL0 = mVarE instanceof p ? aVar.l0() : null;
                        int iR1 = aVar.r0();
                        m mVarE2 = e(aVar, iR1);
                        boolean z2 = mVarE2 != null;
                        m mVarD = mVarE2 == null ? d(aVar, iR1) : mVarE2;
                        if (mVarE instanceof l) {
                            ((l) mVarE).f5796e.add(mVarD);
                        } else {
                            ((p) mVarE).f5798e.put(strL0, mVarD);
                        }
                        if (z2) {
                            arrayDeque.addLast(mVarE);
                            mVarE = mVarD;
                        }
                    } else {
                        if (mVarE instanceof l) {
                            aVar.a0();
                        } else {
                            aVar.b0();
                        }
                        if (arrayDeque.isEmpty()) {
                            return mVarE;
                        }
                        mVarE = (m) arrayDeque.removeLast();
                    }
                }
            }

            @Override // com.google.gson.a0
            public final /* bridge */ /* synthetic */ void c(c8.b bVar, Object obj) throws IOException {
                f((m) obj, bVar);
            }
        };
        f5712z = a0Var5;
        final Class<m> cls2 = m.class;
        A = new b0() { // from class: com.google.gson.internal.bind.TypeAdapters$34
            @Override // com.google.gson.b0
            public final a0 a(j jVar, TypeToken typeToken) {
                final Class rawType = typeToken.getRawType();
                if (cls2.isAssignableFrom(rawType)) {
                    return new a0() { // from class: com.google.gson.internal.bind.TypeAdapters$34.1
                        @Override // com.google.gson.a0
                        public final Object b(c8.a aVar) {
                            Object objB = a0Var5.b(aVar);
                            if (objB != null) {
                                Class cls3 = rawType;
                                if (!cls3.isInstance(objB)) {
                                    throw new n("Expected a " + cls3.getName() + " but was " + objB.getClass().getName() + "; at path " + aVar.d0(true));
                                }
                            }
                            return objB;
                        }

                        @Override // com.google.gson.a0
                        public final void c(c8.b bVar, Object obj) {
                            a0Var5.c(bVar, obj);
                        }
                    };
                }
                return null;
            }

            public final String toString() {
                return "Factory[typeHierarchy=" + cls2.getName() + ",adapter=" + a0Var5 + "]";
            }
        };
        B = new b0() { // from class: com.google.gson.internal.bind.TypeAdapters$29
            @Override // com.google.gson.b0
            public final a0 a(j jVar, TypeToken typeToken) {
                final Class rawType = typeToken.getRawType();
                if (!Enum.class.isAssignableFrom(rawType) || rawType == Enum.class) {
                    return null;
                }
                if (!rawType.isEnum()) {
                    rawType = rawType.getSuperclass();
                }
                return new a0(rawType) { // from class: com.google.gson.internal.bind.TypeAdapters$EnumTypeAdapter

                    /* JADX INFO: renamed from: a, reason: collision with root package name */
                    public final HashMap f5665a = new HashMap();

                    /* JADX INFO: renamed from: b, reason: collision with root package name */
                    public final HashMap f5666b = new HashMap();

                    /* JADX INFO: renamed from: c, reason: collision with root package name */
                    public final HashMap f5667c = new HashMap();

                    {
                        try {
                            for (Field field : (Field[]) AccessController.doPrivileged(new f(rawType))) {
                                Enum r10 = (Enum) field.get(null);
                                String strName = r10.name();
                                String string = r10.toString();
                                z7.b bVar = (z7.b) field.getAnnotation(z7.b.class);
                                if (bVar != null) {
                                    strName = bVar.value();
                                    for (String str : bVar.alternate()) {
                                        this.f5665a.put(str, r10);
                                    }
                                }
                                this.f5665a.put(strName, r10);
                                this.f5666b.put(string, r10);
                                this.f5667c.put(r10, strName);
                            }
                        } catch (IllegalAccessException e3) {
                            throw new AssertionError(e3);
                        }
                    }

                    @Override // com.google.gson.a0
                    public final Object b(c8.a aVar) throws IOException {
                        if (aVar.r0() == 9) {
                            aVar.n0();
                            return null;
                        }
                        String strP0 = aVar.p0();
                        Enum r10 = (Enum) this.f5665a.get(strP0);
                        return r10 == null ? (Enum) this.f5666b.get(strP0) : r10;
                    }

                    @Override // com.google.gson.a0
                    public final void c(c8.b bVar, Object obj) throws IOException {
                        Enum r10 = (Enum) obj;
                        bVar.l0(r10 == null ? null : (String) this.f5667c.get(r10));
                    }
                };
            }
        };
    }

    public static b0 a(Class cls, a0 a0Var) {
        return new TypeAdapters$31(cls, a0Var);
    }

    public static b0 b(Class cls, Class cls2, a0 a0Var) {
        return new TypeAdapters$32(cls, cls2, a0Var);
    }
}
