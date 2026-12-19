package androidx.datastore.preferences.protobuf;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.lang.reflect.Field;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class u0 implements d1 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int[] f1859o = new int[0];

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final Unsafe f1860p = u1.o();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f1861a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f1862b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f1863c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1864d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b f1865e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f1866f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f1867g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f1868h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f1869i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f1870j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final w0 f1871k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j0 f1872l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final m1 f1873m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final p0 f1874n;

    public u0(int[] iArr, Object[] objArr, int i6, int i10, b bVar, boolean z2, int[] iArr2, int i11, int i12, w0 w0Var, j0 j0Var, m1 m1Var, r rVar, p0 p0Var) {
        this.f1861a = iArr;
        this.f1862b = objArr;
        this.f1863c = i6;
        this.f1864d = i10;
        this.f1866f = bVar instanceof z;
        this.f1867g = z2;
        this.f1868h = iArr2;
        this.f1869i = i11;
        this.f1870j = i12;
        this.f1871k = w0Var;
        this.f1872l = j0Var;
        this.f1873m = m1Var;
        this.f1865e = bVar;
        this.f1874n = p0Var;
    }

    public static Field F(Class cls, String str) {
        try {
            return cls.getDeclaredField(str);
        } catch (NoSuchFieldException unused) {
            Field[] declaredFields = cls.getDeclaredFields();
            for (Field field : declaredFields) {
                if (str.equals(field.getName())) {
                    return field;
                }
            }
            StringBuilder sbT = android.support.v4.media.e.t("Field ", str, " for ");
            sbT.append(cls.getName());
            sbT.append(" not found. Known fields are ");
            sbT.append(Arrays.toString(declaredFields));
            throw new RuntimeException(sbT.toString());
        }
    }

    public static void L(int i6, Object obj, j4.c cVar) {
        if (!(obj instanceof String)) {
            cVar.n(i6, (h) obj);
        } else {
            ((o) cVar.f14778h).S(i6, (String) obj);
        }
    }

    public static List r(Object obj, long j10) {
        return (List) u1.n(obj, j10);
    }

    public static u0 v(r0 r0Var, w0 w0Var, j0 j0Var, m1 m1Var, r rVar, p0 p0Var) {
        if (r0Var instanceof b1) {
            return w((b1) r0Var, w0Var, j0Var, m1Var, rVar, p0Var);
        }
        android.support.v4.media.e.w(r0Var);
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:167:0x0367  */
    /* JADX WARN: Code duplicated, block: B:182:0x03b5  */
    /* JADX WARN: Code duplicated, block: B:185:0x03c0  */
    public static u0 w(b1 b1Var, w0 w0Var, j0 j0Var, m1 m1Var, r rVar, p0 p0Var) {
        int i6;
        int iCharAt;
        int iCharAt2;
        int i10;
        int i11;
        int i12;
        int i13;
        int[] iArr;
        int i14;
        int i15;
        char cCharAt;
        int i16;
        char cCharAt2;
        int i17;
        char cCharAt3;
        int i18;
        char cCharAt4;
        int i19;
        char cCharAt5;
        int i20;
        char cCharAt6;
        int i21;
        char cCharAt7;
        int i22;
        char cCharAt8;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int iObjectFieldOffset;
        int i28;
        int iObjectFieldOffset2;
        int i29;
        int i30;
        int i31;
        Field fieldF;
        char cCharAt9;
        int i32;
        int i33;
        int i34;
        Field fieldF2;
        Field fieldF3;
        int i35;
        char cCharAt10;
        int i36;
        char cCharAt11;
        int i37;
        char cCharAt12;
        int i38;
        char cCharAt13;
        char cCharAt14;
        int i39 = 0;
        boolean z2 = b1Var.d() == 2;
        String strC = b1Var.c();
        int length = strC.length();
        int iCharAt3 = strC.charAt(0);
        if (iCharAt3 >= 55296) {
            int i40 = iCharAt3 & 8191;
            int i41 = 1;
            int i42 = 13;
            while (true) {
                i6 = i41 + 1;
                cCharAt14 = strC.charAt(i41);
                if (cCharAt14 < 55296) {
                    break;
                }
                i40 |= (cCharAt14 & 8191) << i42;
                i42 += 13;
                i41 = i6;
            }
            iCharAt3 = i40 | (cCharAt14 << i42);
        } else {
            i6 = 1;
        }
        int i43 = i6 + 1;
        int iCharAt4 = strC.charAt(i6);
        if (iCharAt4 >= 55296) {
            int i44 = iCharAt4 & 8191;
            int i45 = 13;
            while (true) {
                i38 = i43 + 1;
                cCharAt13 = strC.charAt(i43);
                if (cCharAt13 < 55296) {
                    break;
                }
                i44 |= (cCharAt13 & 8191) << i45;
                i45 += 13;
                i43 = i38;
            }
            iCharAt4 = i44 | (cCharAt13 << i45);
            i43 = i38;
        }
        if (iCharAt4 == 0) {
            i14 = 0;
            iCharAt = 0;
            i13 = 0;
            iCharAt2 = 0;
            i11 = 0;
            iArr = f1859o;
            i12 = 0;
        } else {
            int i46 = i43 + 1;
            int iCharAt5 = strC.charAt(i43);
            if (iCharAt5 >= 55296) {
                int i47 = iCharAt5 & 8191;
                int i48 = 13;
                while (true) {
                    i22 = i46 + 1;
                    cCharAt8 = strC.charAt(i46);
                    if (cCharAt8 < 55296) {
                        break;
                    }
                    i47 |= (cCharAt8 & 8191) << i48;
                    i48 += 13;
                    i46 = i22;
                }
                iCharAt5 = i47 | (cCharAt8 << i48);
                i46 = i22;
            }
            int i49 = i46 + 1;
            int iCharAt6 = strC.charAt(i46);
            if (iCharAt6 >= 55296) {
                int i50 = iCharAt6 & 8191;
                int i51 = 13;
                while (true) {
                    i21 = i49 + 1;
                    cCharAt7 = strC.charAt(i49);
                    if (cCharAt7 < 55296) {
                        break;
                    }
                    i50 |= (cCharAt7 & 8191) << i51;
                    i51 += 13;
                    i49 = i21;
                }
                iCharAt6 = i50 | (cCharAt7 << i51);
                i49 = i21;
            }
            int i52 = i49 + 1;
            int iCharAt7 = strC.charAt(i49);
            if (iCharAt7 >= 55296) {
                int i53 = iCharAt7 & 8191;
                int i54 = 13;
                while (true) {
                    i20 = i52 + 1;
                    cCharAt6 = strC.charAt(i52);
                    if (cCharAt6 < 55296) {
                        break;
                    }
                    i53 |= (cCharAt6 & 8191) << i54;
                    i54 += 13;
                    i52 = i20;
                }
                iCharAt7 = i53 | (cCharAt6 << i54);
                i52 = i20;
            }
            int i55 = i52 + 1;
            iCharAt = strC.charAt(i52);
            if (iCharAt >= 55296) {
                int i56 = iCharAt & 8191;
                int i57 = 13;
                while (true) {
                    i19 = i55 + 1;
                    cCharAt5 = strC.charAt(i55);
                    if (cCharAt5 < 55296) {
                        break;
                    }
                    i56 |= (cCharAt5 & 8191) << i57;
                    i57 += 13;
                    i55 = i19;
                }
                iCharAt = i56 | (cCharAt5 << i57);
                i55 = i19;
            }
            int i58 = i55 + 1;
            int iCharAt8 = strC.charAt(i55);
            if (iCharAt8 >= 55296) {
                int i59 = iCharAt8 & 8191;
                int i60 = 13;
                while (true) {
                    i18 = i58 + 1;
                    cCharAt4 = strC.charAt(i58);
                    if (cCharAt4 < 55296) {
                        break;
                    }
                    i59 |= (cCharAt4 & 8191) << i60;
                    i60 += 13;
                    i58 = i18;
                }
                iCharAt8 = i59 | (cCharAt4 << i60);
                i58 = i18;
            }
            int i61 = i58 + 1;
            iCharAt2 = strC.charAt(i58);
            if (iCharAt2 >= 55296) {
                int i62 = iCharAt2 & 8191;
                int i63 = 13;
                while (true) {
                    i17 = i61 + 1;
                    cCharAt3 = strC.charAt(i61);
                    if (cCharAt3 < 55296) {
                        break;
                    }
                    i62 |= (cCharAt3 & 8191) << i63;
                    i63 += 13;
                    i61 = i17;
                }
                iCharAt2 = i62 | (cCharAt3 << i63);
                i61 = i17;
            }
            int i64 = i61 + 1;
            int iCharAt9 = strC.charAt(i61);
            if (iCharAt9 >= 55296) {
                int i65 = iCharAt9 & 8191;
                int i66 = i64;
                int i67 = 13;
                while (true) {
                    i16 = i66 + 1;
                    cCharAt2 = strC.charAt(i66);
                    if (cCharAt2 < 55296) {
                        break;
                    }
                    i65 |= (cCharAt2 & 8191) << i67;
                    i67 += 13;
                    i66 = i16;
                }
                iCharAt9 = i65 | (cCharAt2 << i67);
                i10 = i16;
            } else {
                i10 = i64;
            }
            int i68 = i10 + 1;
            int iCharAt10 = strC.charAt(i10);
            if (iCharAt10 >= 55296) {
                int i69 = iCharAt10 & 8191;
                int i70 = i68;
                int i71 = 13;
                while (true) {
                    i15 = i70 + 1;
                    cCharAt = strC.charAt(i70);
                    if (cCharAt < 55296) {
                        break;
                    }
                    i69 |= (cCharAt & 8191) << i71;
                    i71 += 13;
                    i70 = i15;
                }
                iCharAt10 = i69 | (cCharAt << i71);
                i68 = i15;
            }
            int[] iArr2 = new int[iCharAt10 + iCharAt2 + iCharAt9];
            i11 = (iCharAt5 * 2) + iCharAt6;
            i12 = iCharAt8;
            i13 = iCharAt10;
            i39 = iCharAt5;
            i43 = i68;
            int i72 = iCharAt7;
            iArr = iArr2;
            i14 = i72;
        }
        Object[] objArrB = b1Var.b();
        Class<?> cls = b1Var.a().getClass();
        int[] iArr3 = new int[i12 * 3];
        Object[] objArr = new Object[i12 * 2];
        int i73 = iCharAt2 + i13;
        int i74 = i13;
        int i75 = i73;
        int i76 = 0;
        int i77 = 0;
        while (i43 < length) {
            int i78 = i43 + 1;
            int iCharAt11 = strC.charAt(i43);
            if (iCharAt11 >= 55296) {
                int i79 = iCharAt11 & 8191;
                int i80 = i78;
                int i81 = 13;
                while (true) {
                    i37 = i80 + 1;
                    cCharAt12 = strC.charAt(i80);
                    i23 = length;
                    if (cCharAt12 < 55296) {
                        break;
                    }
                    i79 |= (cCharAt12 & 8191) << i81;
                    i81 += 13;
                    i80 = i37;
                    length = i23;
                }
                iCharAt11 = i79 | (cCharAt12 << i81);
                i24 = i37;
            } else {
                i23 = length;
                i24 = i78;
            }
            int i82 = i24 + 1;
            int iCharAt12 = strC.charAt(i24);
            if (iCharAt12 >= 55296) {
                int i83 = iCharAt12 & 8191;
                int i84 = i82;
                int i85 = 13;
                while (true) {
                    i36 = i84 + 1;
                    cCharAt11 = strC.charAt(i84);
                    i25 = i73;
                    if (cCharAt11 < 55296) {
                        break;
                    }
                    i83 |= (cCharAt11 & 8191) << i85;
                    i85 += 13;
                    i84 = i36;
                    i73 = i25;
                }
                iCharAt12 = i83 | (cCharAt11 << i85);
                i26 = i36;
            } else {
                i25 = i73;
                i26 = i82;
            }
            int i86 = iCharAt12 & ScoverState.TYPE_NFC_SMART_COVER;
            int i87 = i13;
            if ((iCharAt12 & 1024) != 0) {
                iArr[i77] = i76;
                i77++;
            }
            boolean z3 = z2;
            Unsafe unsafe = f1860p;
            if (i86 >= 51) {
                int i88 = i26 + 1;
                int iCharAt13 = strC.charAt(i26);
                if (iCharAt13 >= 55296) {
                    int i89 = iCharAt13 & 8191;
                    int i90 = i88;
                    int i91 = 13;
                    while (true) {
                        i35 = i90 + 1;
                        cCharAt10 = strC.charAt(i90);
                        i27 = iCharAt;
                        if (cCharAt10 < 55296) {
                            break;
                        }
                        i89 |= (cCharAt10 & 8191) << i91;
                        i91 += 13;
                        i90 = i35;
                        iCharAt = i27;
                    }
                    iCharAt13 = i89 | (cCharAt10 << i91);
                    i33 = i35;
                } else {
                    i27 = iCharAt;
                    i33 = i88;
                }
                int i92 = i86 - 51;
                int i93 = i33;
                if (i92 == 9 || i92 == 17) {
                    i34 = 2;
                    objArr[((i76 / 3) * 2) + 1] = objArrB[i11];
                    i11++;
                } else {
                    if (i92 == 12 && (iCharAt3 & 1) == 1) {
                        objArr[((i76 / 3) * 2) + 1] = objArrB[i11];
                        i11++;
                    }
                    i34 = 2;
                }
                int i94 = iCharAt13 * i34;
                Object obj = objArrB[i94];
                if (obj instanceof Field) {
                    fieldF2 = (Field) obj;
                } else {
                    fieldF2 = F(cls, (String) obj);
                    objArrB[i94] = fieldF2;
                }
                int iObjectFieldOffset3 = (int) unsafe.objectFieldOffset(fieldF2);
                int i95 = i94 + 1;
                Object obj2 = objArrB[i95];
                if (obj2 instanceof Field) {
                    fieldF3 = (Field) obj2;
                } else {
                    fieldF3 = F(cls, (String) obj2);
                    objArrB[i95] = fieldF3;
                }
                int iObjectFieldOffset4 = (int) unsafe.objectFieldOffset(fieldF3);
                strC = strC;
                cls = cls;
                iObjectFieldOffset2 = iObjectFieldOffset4;
                i30 = i11;
                i31 = iObjectFieldOffset3;
                i29 = 0;
                i14 = i14;
                iCharAt11 = iCharAt11;
                i43 = i93;
            } else {
                i27 = iCharAt;
                int i96 = i11 + 1;
                Field fieldF4 = F(cls, (String) objArrB[i11]);
                if (i86 == 9 || i86 == 17) {
                    i14 = i14;
                    objArr[((i76 / 3) * 2) + 1] = fieldF4.getType();
                } else {
                    if (i86 == 27 || i86 == 49) {
                        i14 = i14;
                        i32 = i96 + 1;
                        objArr[((i76 / 3) * 2) + 1] = objArrB[i96];
                    } else if (i86 == 12 || i86 == 30 || i86 == 44) {
                        i14 = i14;
                        if ((iCharAt3 & 1) == 1) {
                            i32 = i96 + 1;
                            objArr[((i76 / 3) * 2) + 1] = objArrB[i96];
                        }
                        iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldF4);
                        if ((iCharAt3 & 1) == 1 || i86 > 17) {
                            i28 = i26;
                            iObjectFieldOffset2 = 0;
                            i29 = 0;
                        } else {
                            int i97 = i26 + 1;
                            int iCharAt14 = strC.charAt(i26);
                            if (iCharAt14 >= 55296) {
                                int i98 = iCharAt14 & 8191;
                                int i99 = 13;
                                while (true) {
                                    i28 = i97 + 1;
                                    cCharAt9 = strC.charAt(i97);
                                    if (cCharAt9 < 55296) {
                                        break;
                                    }
                                    i98 |= (cCharAt9 & 8191) << i99;
                                    i99 += 13;
                                    i97 = i28;
                                }
                                iCharAt14 = i98 | (cCharAt9 << i99);
                            } else {
                                i28 = i97;
                            }
                            int i100 = (iCharAt14 / 32) + (i39 * 2);
                            Object obj3 = objArrB[i100];
                            if (obj3 instanceof Field) {
                                fieldF = (Field) obj3;
                            } else {
                                fieldF = F(cls, (String) obj3);
                                objArrB[i100] = fieldF;
                            }
                            iObjectFieldOffset2 = (int) unsafe.objectFieldOffset(fieldF);
                            i29 = iCharAt14 % 32;
                        }
                        if (i86 >= 18 && i86 <= 49) {
                            iArr[i75] = iObjectFieldOffset;
                            i75++;
                        }
                        i30 = i96;
                        i43 = i28;
                        i31 = iObjectFieldOffset;
                    } else if (i86 == 50) {
                        int i101 = i74 + 1;
                        iArr[i74] = i76;
                        int i102 = (i76 / 3) * 2;
                        int i103 = i96 + 1;
                        objArr[i102] = objArrB[i96];
                        if ((iCharAt12 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0) {
                            i96 = i103 + 1;
                            objArr[i102 + 1] = objArrB[i103];
                            i74 = i101;
                        } else {
                            i74 = i101;
                            i96 = i103;
                        }
                    }
                    i96 = i32;
                    iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldF4);
                    if ((iCharAt3 & 1) == 1) {
                        i28 = i26;
                        iObjectFieldOffset2 = 0;
                        i29 = 0;
                    } else {
                        i28 = i26;
                        iObjectFieldOffset2 = 0;
                        i29 = 0;
                    }
                    if (i86 >= 18) {
                        iArr[i75] = iObjectFieldOffset;
                        i75++;
                    }
                    i30 = i96;
                    i43 = i28;
                    i31 = iObjectFieldOffset;
                }
                iObjectFieldOffset = (int) unsafe.objectFieldOffset(fieldF4);
                if ((iCharAt3 & 1) == 1) {
                    i28 = i26;
                    iObjectFieldOffset2 = 0;
                    i29 = 0;
                } else {
                    i28 = i26;
                    iObjectFieldOffset2 = 0;
                    i29 = 0;
                }
                if (i86 >= 18) {
                    iArr[i75] = iObjectFieldOffset;
                    i75++;
                }
                i30 = i96;
                i43 = i28;
                i31 = iObjectFieldOffset;
            }
            int i104 = i76 + 1;
            iArr3[i76] = iCharAt11;
            int i105 = i104 + 1;
            iArr3[i104] = ((iCharAt12 & 256) != 0 ? 268435456 : 0) | ((iCharAt12 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? 536870912 : 0) | (i86 << 20) | i31;
            i76 = i105 + 1;
            iArr3[i105] = iObjectFieldOffset2 | (i29 << 20);
            i11 = i30;
            strC = strC;
            i13 = i87;
            cls = cls;
            i14 = i14;
            length = i23;
            i73 = i25;
            z2 = z3;
            iCharAt = i27;
        }
        return new u0(iArr3, objArr, i14, iCharAt, b1Var.a(), z2, iArr, i13, i73, w0Var, j0Var, m1Var, rVar, p0Var);
    }

    public static long x(int i6) {
        return i6 & 1048575;
    }

    public static int y(Object obj, long j10) {
        return ((Integer) u1.n(obj, j10)).intValue();
    }

    public static long z(Object obj, long j10) {
        return ((Long) u1.n(obj, j10)).longValue();
    }

    public final int A(int i6) {
        if (i6 < this.f1863c || i6 > this.f1864d) {
            return -1;
        }
        int[] iArr = this.f1861a;
        int length = (iArr.length / 3) - 1;
        int i10 = 0;
        while (i10 <= length) {
            int i11 = (length + i10) >>> 1;
            int i12 = i11 * 3;
            int i13 = iArr[i12];
            if (i6 == i13) {
                return i12;
            }
            if (i6 < i13) {
                length = i11 - 1;
            } else {
                i10 = i11 + 1;
            }
        }
        return -1;
    }

    public final void B(Object obj, long j10, c1 c1Var, d1 d1Var, q qVar) {
        c1Var.E(this.f1872l.c(obj, j10), d1Var, qVar);
    }

    public final void C(Object obj, int i6, c1 c1Var, d1 d1Var, q qVar) {
        c1Var.J(this.f1872l.c(obj, i6 & 1048575), d1Var, qVar);
    }

    public final void D(Object obj, int i6, c1 c1Var) {
        if ((536870912 & i6) != 0) {
            u1.u(i6 & 1048575, obj, c1Var.L());
        } else if (this.f1866f) {
            u1.u(i6 & 1048575, obj, c1Var.x());
        } else {
            u1.u(i6 & 1048575, obj, c1Var.B());
        }
    }

    public final void E(Object obj, int i6, c1 c1Var) {
        boolean z2 = (536870912 & i6) != 0;
        j0 j0Var = this.f1872l;
        if (z2) {
            c1Var.A(j0Var.c(obj, i6 & 1048575));
        } else {
            c1Var.z(j0Var.c(obj, i6 & 1048575));
        }
    }

    public final void G(int i6, Object obj) {
        if (this.f1867g) {
            return;
        }
        int i10 = this.f1861a[i6 + 2];
        long j10 = i10 & 1048575;
        u1.s(u1.l(obj, j10) | (1 << (i10 >>> 20)), j10, obj);
    }

    public final void H(int i6, int i10, Object obj) {
        u1.s(i6, this.f1861a[i10 + 2] & 1048575, obj);
    }

    public final int I(int i6) {
        return this.f1861a[i6 + 1];
    }

    public final void J(Object obj, j4.c cVar) {
        int i6;
        int[] iArr = this.f1861a;
        int length = iArr.length;
        int i10 = -1;
        int i11 = 0;
        for (int i12 = 0; i12 < length; i12 += 3) {
            int I = I(i12);
            int i13 = iArr[i12];
            int i14 = (267386880 & I) >>> 20;
            boolean z2 = this.f1867g;
            Unsafe unsafe = f1860p;
            if (z2 || i14 > 17) {
                i6 = 0;
            } else {
                int i15 = iArr[i12 + 2];
                int i16 = i15 & 1048575;
                if (i16 != i10) {
                    i11 = unsafe.getInt(obj, i16);
                    i10 = i16;
                }
                i6 = 1 << (i15 >>> 20);
            }
            long j10 = I & 1048575;
            switch (i14) {
                case 0:
                    if ((i6 & i11) != 0) {
                        cVar.o(i13, u1.j(obj, j10));
                        continue;
                    }
                    break;
                case 1:
                    if ((i6 & i11) != 0) {
                        cVar.s(u1.k(obj, j10), i13);
                    } else {
                        continue;
                    }
                    break;
                case 2:
                    if ((i6 & i11) != 0) {
                        cVar.v(i13, unsafe.getLong(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 3:
                    if ((i6 & i11) != 0) {
                        cVar.D(i13, unsafe.getLong(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 4:
                    if ((i6 & i11) != 0) {
                        cVar.u(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 5:
                    if ((i6 & i11) != 0) {
                        cVar.r(i13, unsafe.getLong(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 6:
                    if ((i6 & i11) != 0) {
                        cVar.q(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 7:
                    if ((i6 & i11) != 0) {
                        cVar.m(i13, u1.f(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 8:
                    if ((i6 & i11) != 0) {
                        L(i13, unsafe.getObject(obj, j10), cVar);
                    } else {
                        continue;
                    }
                    break;
                case 9:
                    if ((i6 & i11) != 0) {
                        cVar.w(i13, m(i12), unsafe.getObject(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 10:
                    if ((i6 & i11) != 0) {
                        cVar.n(i13, (h) unsafe.getObject(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 11:
                    if ((i6 & i11) != 0) {
                        cVar.C(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 12:
                    if ((i6 & i11) != 0) {
                        cVar.p(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 13:
                    if ((i6 & i11) != 0) {
                        cVar.x(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 14:
                    if ((i6 & i11) != 0) {
                        cVar.y(i13, unsafe.getLong(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 15:
                    if ((i6 & i11) != 0) {
                        cVar.z(i13, unsafe.getInt(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 16:
                    if ((i6 & i11) != 0) {
                        cVar.A(i13, unsafe.getLong(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 17:
                    if ((i6 & i11) != 0) {
                        cVar.t(i13, m(i12), unsafe.getObject(obj, j10));
                    } else {
                        continue;
                    }
                    break;
                case 18:
                    e1.F(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 19:
                    e1.J(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 20:
                    e1.M(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 21:
                    e1.U(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 22:
                    e1.L(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 23:
                    e1.I(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 24:
                    e1.H(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 25:
                    e1.D(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    continue;
                    break;
                case 26:
                    e1.S(iArr[i12], (List) unsafe.getObject(obj, j10), cVar);
                    break;
                case 27:
                    e1.N(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, m(i12));
                    break;
                case 28:
                    e1.E(iArr[i12], (List) unsafe.getObject(obj, j10), cVar);
                    break;
                case 29:
                    e1.T(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 30:
                    e1.G(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 31:
                    e1.O(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 32:
                    e1.P(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 33:
                    e1.Q(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 34:
                    e1.R(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, false);
                    break;
                case 35:
                    e1.F(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 36:
                    e1.J(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 37:
                    e1.M(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 38:
                    e1.U(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 39:
                    e1.L(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 40:
                    e1.I(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 41:
                    e1.H(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 42:
                    e1.D(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 43:
                    e1.T(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 44:
                    e1.G(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 45:
                    e1.O(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 46:
                    e1.P(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 47:
                    e1.Q(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 48:
                    e1.R(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, true);
                    break;
                case 49:
                    e1.K(iArr[i12], (List) unsafe.getObject(obj, j10), cVar, m(i12));
                    break;
                case 50:
                    K(cVar, i13, unsafe.getObject(obj, j10), i12);
                    break;
                case 51:
                    if (q(i13, i12, obj)) {
                        cVar.o(i13, ((Double) u1.n(obj, j10)).doubleValue());
                    }
                    break;
                case 52:
                    if (q(i13, i12, obj)) {
                        cVar.s(((Float) u1.n(obj, j10)).floatValue(), i13);
                    }
                    break;
                case 53:
                    if (q(i13, i12, obj)) {
                        cVar.v(i13, z(obj, j10));
                    }
                    break;
                case 54:
                    if (q(i13, i12, obj)) {
                        cVar.D(i13, z(obj, j10));
                    }
                    break;
                case 55:
                    if (q(i13, i12, obj)) {
                        cVar.u(i13, y(obj, j10));
                    }
                    break;
                case 56:
                    if (q(i13, i12, obj)) {
                        cVar.r(i13, z(obj, j10));
                    }
                    break;
                case 57:
                    if (q(i13, i12, obj)) {
                        cVar.q(i13, y(obj, j10));
                    }
                    break;
                case 58:
                    if (q(i13, i12, obj)) {
                        cVar.m(i13, ((Boolean) u1.n(obj, j10)).booleanValue());
                    }
                    break;
                case 59:
                    if (q(i13, i12, obj)) {
                        L(i13, unsafe.getObject(obj, j10), cVar);
                    }
                    break;
                case 60:
                    if (q(i13, i12, obj)) {
                        cVar.w(i13, m(i12), unsafe.getObject(obj, j10));
                    }
                    break;
                case 61:
                    if (q(i13, i12, obj)) {
                        cVar.n(i13, (h) unsafe.getObject(obj, j10));
                    }
                    break;
                case 62:
                    if (q(i13, i12, obj)) {
                        cVar.C(i13, y(obj, j10));
                    }
                    break;
                case 63:
                    if (q(i13, i12, obj)) {
                        cVar.p(i13, y(obj, j10));
                    }
                    break;
                case 64:
                    if (q(i13, i12, obj)) {
                        cVar.x(i13, y(obj, j10));
                    }
                    break;
                case 65:
                    if (q(i13, i12, obj)) {
                        cVar.y(i13, z(obj, j10));
                    }
                    break;
                case 66:
                    if (q(i13, i12, obj)) {
                        cVar.z(i13, y(obj, j10));
                    }
                    break;
                case 67:
                    if (q(i13, i12, obj)) {
                        cVar.A(i13, z(obj, j10));
                    }
                    break;
                case 68:
                    if (q(i13, i12, obj)) {
                        cVar.t(i13, m(i12), unsafe.getObject(obj, j10));
                    }
                    break;
            }
        }
        this.f1873m.getClass();
        ((z) obj).unknownFields.d(cVar);
    }

    public final void K(j4.c cVar, int i6, Object obj, int i10) {
        if (obj != null) {
            Object obj2 = this.f1862b[(i10 / 3) * 2];
            this.f1874n.getClass();
            w8.h0 h0Var = ((n0) obj2).f1828a;
            ((o) cVar.f14778h).getClass();
            for (Map.Entry entry : ((o0) obj).entrySet()) {
                ((o) cVar.f14778h).U(i6, 2);
                ((o) cVar.f14778h).W(n0.a(h0Var, entry.getKey(), entry.getValue()));
                o oVar = (o) cVar.f14778h;
                Object key = entry.getKey();
                Object value = entry.getValue();
                t.b(oVar, (c2) h0Var.f24860a, 1, key);
                t.b(oVar, (c2) h0Var.f24862c, 2, value);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:131:0x05c8 A[Catch: all -> 0x0524, TryCatch #3 {all -> 0x0524, blocks: (B:30:0x0072, B:123:0x05a9, B:124:0x05ae, B:129:0x05c3, B:131:0x05c8, B:133:0x05cf, B:135:0x05d6, B:64:0x0229, B:66:0x0233, B:67:0x0243, B:68:0x0252, B:69:0x0261, B:70:0x0270, B:71:0x0285, B:72:0x0294, B:73:0x02a3, B:74:0x02b2, B:75:0x02c1, B:76:0x02d0, B:77:0x02df, B:78:0x02ee, B:79:0x02fd, B:80:0x030c, B:81:0x031b, B:82:0x032a, B:83:0x0339, B:84:0x0348, B:85:0x035d, B:86:0x036c, B:87:0x037b, B:88:0x038f, B:89:0x0397, B:90:0x03a6, B:91:0x03b5, B:92:0x03c4, B:93:0x03d3, B:94:0x03e2, B:95:0x03f1, B:96:0x0400, B:97:0x040f, B:99:0x0418, B:100:0x0435, B:101:0x0449, B:102:0x045b, B:103:0x046d, B:104:0x047f, B:105:0x0491, B:106:0x04a7, B:107:0x04b9, B:108:0x04cb, B:110:0x04d4, B:111:0x04f1, B:112:0x0505, B:113:0x0510, B:116:0x0527, B:117:0x0539, B:118:0x054b, B:119:0x055d, B:120:0x056f, B:121:0x0581, B:122:0x0594), top: B:160:0x0072 }] */
    /* JADX WARN: Code duplicated, block: B:133:0x05cf A[Catch: all -> 0x0524, TryCatch #3 {all -> 0x0524, blocks: (B:30:0x0072, B:123:0x05a9, B:124:0x05ae, B:129:0x05c3, B:131:0x05c8, B:133:0x05cf, B:135:0x05d6, B:64:0x0229, B:66:0x0233, B:67:0x0243, B:68:0x0252, B:69:0x0261, B:70:0x0270, B:71:0x0285, B:72:0x0294, B:73:0x02a3, B:74:0x02b2, B:75:0x02c1, B:76:0x02d0, B:77:0x02df, B:78:0x02ee, B:79:0x02fd, B:80:0x030c, B:81:0x031b, B:82:0x032a, B:83:0x0339, B:84:0x0348, B:85:0x035d, B:86:0x036c, B:87:0x037b, B:88:0x038f, B:89:0x0397, B:90:0x03a6, B:91:0x03b5, B:92:0x03c4, B:93:0x03d3, B:94:0x03e2, B:95:0x03f1, B:96:0x0400, B:97:0x040f, B:99:0x0418, B:100:0x0435, B:101:0x0449, B:102:0x045b, B:103:0x046d, B:104:0x047f, B:105:0x0491, B:106:0x04a7, B:107:0x04b9, B:108:0x04cb, B:110:0x04d4, B:111:0x04f1, B:112:0x0505, B:113:0x0510, B:116:0x0527, B:117:0x0539, B:118:0x054b, B:119:0x055d, B:120:0x056f, B:121:0x0581, B:122:0x0594), top: B:160:0x0072 }] */
    /* JADX WARN: Code duplicated, block: B:139:0x05e0 A[LOOP:3: B:138:0x05de->B:139:0x05e0, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:169:0x05dc A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:180:? A[RETURN, SYNTHETIC] */
    @Override // androidx.datastore.preferences.protobuf.d1
    public final void a(Object obj, c1 c1Var, q qVar) throws Throwable {
        int i6;
        int i10;
        z zVar;
        l1 l1VarB;
        qVar.getClass();
        m1 m1Var = this.f1873m;
        int[] iArr = this.f1868h;
        int i11 = this.f1870j;
        int i12 = this.f1869i;
        Object objB = null;
        while (true) {
            try {
                int iY = c1Var.y();
                int iA = A(iY);
                l1 l1Var = l1.f1816f;
                if (iA >= 0) {
                    int I = I(iA);
                    int i13 = (267386880 & I) >>> 20;
                    j0 j0Var = this.f1872l;
                    switch (i13) {
                        case 0:
                            i6 = i12;
                            u1.f1878d.m(obj, I & 1048575, c1Var.m());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 1:
                            i6 = i12;
                            u1.f1878d.n(obj, I & 1048575, c1Var.F());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 2:
                            i6 = i12;
                            u1.t(obj, I & 1048575, c1Var.K());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 3:
                            i6 = i12;
                            u1.t(obj, I & 1048575, c1Var.c());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 4:
                            i6 = i12;
                            u1.s(c1Var.D(), I & 1048575, obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 5:
                            i6 = i12;
                            u1.t(obj, I & 1048575, c1Var.d());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 6:
                            i6 = i12;
                            u1.s(c1Var.h(), I & 1048575, obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 7:
                            i6 = i12;
                            u1.f1878d.k(obj, I & 1048575, c1Var.i());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 8:
                            i6 = i12;
                            D(obj, I, c1Var);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 9:
                            i6 = i12;
                            if (p(iA, obj)) {
                                u1.u(x(I), obj, b0.b(u1.n(obj, x(I)), c1Var.a(m(iA), qVar)));
                            } else {
                                u1.u(x(I), obj, c1Var.a(m(iA), qVar));
                                G(iA, obj);
                            }
                            i12 = i6;
                            break;
                        case 10:
                            i6 = i12;
                            u1.u(I & 1048575, obj, c1Var.B());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 11:
                            i6 = i12;
                            u1.s(c1Var.l(), I & 1048575, obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 12:
                            i6 = i12;
                            int iS = c1Var.s();
                            l(iA);
                            u1.s(iS, x(I), obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 13:
                            i6 = i12;
                            u1.s(c1Var.G(), I & 1048575, obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 14:
                            i6 = i12;
                            u1.t(obj, I & 1048575, c1Var.j());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 15:
                            i6 = i12;
                            u1.s(c1Var.u(), I & 1048575, obj);
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 16:
                            i6 = i12;
                            u1.t(obj, I & 1048575, c1Var.v());
                            G(iA, obj);
                            i12 = i6;
                            break;
                        case 17:
                            i6 = i12;
                            if (p(iA, obj)) {
                                u1.u(x(I), obj, b0.b(u1.n(obj, x(I)), c1Var.N(m(iA), qVar)));
                            } else {
                                u1.u(x(I), obj, c1Var.N(m(iA), qVar));
                                G(iA, obj);
                            }
                            i12 = i6;
                            break;
                        case 18:
                            i6 = i12;
                            c1Var.I(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 19:
                            i6 = i12;
                            c1Var.C(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 20:
                            i6 = i12;
                            c1Var.o(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 21:
                            i6 = i12;
                            c1Var.k(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 22:
                            i6 = i12;
                            c1Var.q(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 23:
                            i6 = i12;
                            c1Var.M(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 24:
                            i6 = i12;
                            c1Var.t(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 25:
                            i6 = i12;
                            c1Var.w(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 26:
                            i6 = i12;
                            E(obj, I, c1Var);
                            i12 = i6;
                            break;
                        case 27:
                            i6 = i12;
                            C(obj, I, c1Var, m(iA), qVar);
                            i12 = i6;
                            break;
                        case 28:
                            i6 = i12;
                            c1Var.H(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 29:
                            i6 = i12;
                            c1Var.g(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 30:
                            i6 = i12;
                            List listC = j0Var.c(obj, I & 1048575);
                            c1Var.r(listC);
                            l(iA);
                            e1.z(iY, listC, objB, m1Var);
                            i12 = i6;
                            break;
                        case 31:
                            i6 = i12;
                            c1Var.e(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 32:
                            i6 = i12;
                            c1Var.p(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 33:
                            i6 = i12;
                            c1Var.b(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 34:
                            i6 = i12;
                            c1Var.f(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 35:
                            i6 = i12;
                            c1Var.I(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 36:
                            i6 = i12;
                            c1Var.C(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 37:
                            i6 = i12;
                            c1Var.o(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 38:
                            i6 = i12;
                            c1Var.k(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 39:
                            i6 = i12;
                            c1Var.q(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 40:
                            i6 = i12;
                            c1Var.M(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 41:
                            i6 = i12;
                            c1Var.t(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 42:
                            i6 = i12;
                            c1Var.w(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 43:
                            i6 = i12;
                            c1Var.g(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 44:
                            i6 = i12;
                            List listC2 = j0Var.c(obj, I & 1048575);
                            c1Var.r(listC2);
                            l(iA);
                            e1.z(iY, listC2, objB, m1Var);
                            i12 = i6;
                            break;
                        case 45:
                            i6 = i12;
                            c1Var.e(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 46:
                            i6 = i12;
                            c1Var.p(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 47:
                            i6 = i12;
                            c1Var.b(j0Var.c(obj, I & 1048575));
                            i12 = i6;
                            break;
                        case 48:
                            i6 = i12;
                            c1Var.f(j0Var.c(obj, x(I)));
                            i12 = i6;
                            break;
                        case 49:
                            i6 = i12;
                            B(obj, x(I), c1Var, m(iA), qVar);
                            i12 = i6;
                            break;
                        case 50:
                            try {
                                try {
                                    s(obj, iA, this.f1862b[(iA / 3) * 2], qVar, c1Var);
                                    i6 = i12;
                                } catch (c0 unused) {
                                    i6 = i12;
                                    m1Var.getClass();
                                    if (objB == null) {
                                        zVar = (z) obj;
                                        l1VarB = zVar.unknownFields;
                                        if (l1VarB == l1Var) {
                                            l1VarB = l1.b();
                                            zVar.unknownFields = l1VarB;
                                        }
                                        objB = l1VarB;
                                    }
                                    if (!m1.a(objB, c1Var)) {
                                        for (i10 = i6; i10 < i11; i10++) {
                                            k(obj, iArr[i10], objB);
                                        }
                                        if (objB == null) {
                                            return;
                                        }
                                        m1Var.getClass();
                                        m1.c(obj, objB);
                                    }
                                }
                            } catch (c0 unused2) {
                            }
                            i12 = i6;
                            break;
                        case 51:
                            u1.u(x(I), obj, Double.valueOf(c1Var.m()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 52:
                            u1.u(x(I), obj, Float.valueOf(c1Var.F()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 53:
                            u1.u(x(I), obj, Long.valueOf(c1Var.K()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 54:
                            u1.u(x(I), obj, Long.valueOf(c1Var.c()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 55:
                            u1.u(x(I), obj, Integer.valueOf(c1Var.D()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 56:
                            u1.u(x(I), obj, Long.valueOf(c1Var.d()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 57:
                            u1.u(x(I), obj, Integer.valueOf(c1Var.h()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 58:
                            u1.u(x(I), obj, Boolean.valueOf(c1Var.i()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 59:
                            D(obj, I, c1Var);
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 60:
                            if (q(iY, iA, obj)) {
                                u1.u(x(I), obj, b0.b(u1.n(obj, x(I)), c1Var.a(m(iA), qVar)));
                            } else {
                                u1.u(x(I), obj, c1Var.a(m(iA), qVar));
                                G(iA, obj);
                            }
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 61:
                            u1.u(x(I), obj, c1Var.B());
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 62:
                            u1.u(x(I), obj, Integer.valueOf(c1Var.l()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 63:
                            int iS2 = c1Var.s();
                            l(iA);
                            u1.u(x(I), obj, Integer.valueOf(iS2));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 64:
                            u1.u(x(I), obj, Integer.valueOf(c1Var.G()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 65:
                            u1.u(x(I), obj, Long.valueOf(c1Var.j()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 66:
                            u1.u(x(I), obj, Integer.valueOf(c1Var.u()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 67:
                            u1.u(x(I), obj, Long.valueOf(c1Var.v()));
                            H(iY, iA, obj);
                            i6 = i12;
                            i12 = i6;
                            break;
                        case 68:
                            try {
                                u1.u(x(I), obj, c1Var.N(m(iA), qVar));
                                H(iY, iA, obj);
                                i6 = i12;
                            } catch (c0 unused3) {
                                i6 = i12;
                                m1Var.getClass();
                                if (objB == null) {
                                    zVar = (z) obj;
                                    l1VarB = zVar.unknownFields;
                                    if (l1VarB == l1Var) {
                                        l1VarB = l1.b();
                                        zVar.unknownFields = l1VarB;
                                    }
                                    objB = l1VarB;
                                }
                                if (!m1.a(objB, c1Var)) {
                                    while (i10 < i11) {
                                        k(obj, iArr[i10], objB);
                                    }
                                    if (objB == null) {
                                        return;
                                    }
                                    m1Var.getClass();
                                    m1.c(obj, objB);
                                }
                            }
                            i12 = i6;
                            break;
                        default:
                            i6 = i12;
                            if (objB == null) {
                                try {
                                    try {
                                        m1Var.getClass();
                                        objB = m1.b();
                                    } catch (Throwable th2) {
                                        th = th2;
                                        for (int i14 = i6; i14 < i11; i14++) {
                                            k(obj, iArr[i14], objB);
                                        }
                                        if (objB != null) {
                                            m1Var.getClass();
                                            m1.c(obj, objB);
                                        }
                                        throw th;
                                    }
                                } catch (c0 unused4) {
                                    m1Var.getClass();
                                    if (objB == null) {
                                        zVar = (z) obj;
                                        l1VarB = zVar.unknownFields;
                                        if (l1VarB == l1Var) {
                                            l1VarB = l1.b();
                                            zVar.unknownFields = l1VarB;
                                        }
                                        objB = l1VarB;
                                    }
                                    if (!m1.a(objB, c1Var)) {
                                        while (i10 < i11) {
                                            k(obj, iArr[i10], objB);
                                        }
                                        if (objB == null) {
                                            return;
                                        }
                                        m1Var.getClass();
                                        m1.c(obj, objB);
                                    }
                                }
                            }
                            m1Var.getClass();
                            if (!m1.a(objB, c1Var)) {
                                for (int i15 = i6; i15 < i11; i15++) {
                                    k(obj, iArr[i15], objB);
                                }
                            }
                            i12 = i6;
                            break;
                    }
                } else if (iY == Integer.MAX_VALUE) {
                    while (i12 < i11) {
                        k(obj, iArr[i12], objB);
                        i12++;
                    }
                    if (objB == null) {
                        return;
                    }
                } else {
                    m1Var.getClass();
                    if (objB == null) {
                        z zVar2 = (z) obj;
                        l1 l1VarB2 = zVar2.unknownFields;
                        if (l1VarB2 == l1Var) {
                            l1VarB2 = l1.b();
                            zVar2.unknownFields = l1VarB2;
                        }
                        objB = l1VarB2;
                    }
                    if (!m1.a(objB, c1Var)) {
                        while (i12 < i11) {
                            k(obj, iArr[i12], objB);
                            i12++;
                        }
                        if (objB == null) {
                            return;
                        }
                    }
                }
            } catch (Throwable th3) {
                th = th3;
                i6 = i12;
            }
        }
        m1Var.getClass();
        m1.c(obj, objB);
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void b(Object obj, j4.c cVar) {
        cVar.getClass();
        if (!this.f1867g) {
            J(obj, cVar);
            return;
        }
        int[] iArr = this.f1861a;
        int length = iArr.length;
        for (int i6 = 0; i6 < length; i6 += 3) {
            int I = I(i6);
            int i10 = iArr[i6];
            switch ((267386880 & I) >>> 20) {
                case 0:
                    if (p(i6, obj)) {
                        cVar.o(i10, u1.j(obj, I & 1048575));
                    }
                    break;
                case 1:
                    if (p(i6, obj)) {
                        cVar.s(u1.k(obj, I & 1048575), i10);
                    }
                    break;
                case 2:
                    if (p(i6, obj)) {
                        cVar.v(i10, u1.m(obj, I & 1048575));
                    }
                    break;
                case 3:
                    if (p(i6, obj)) {
                        cVar.D(i10, u1.m(obj, I & 1048575));
                    }
                    break;
                case 4:
                    if (p(i6, obj)) {
                        cVar.u(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 5:
                    if (p(i6, obj)) {
                        cVar.r(i10, u1.m(obj, I & 1048575));
                    }
                    break;
                case 6:
                    if (p(i6, obj)) {
                        cVar.q(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 7:
                    if (p(i6, obj)) {
                        cVar.m(i10, u1.f(obj, I & 1048575));
                    }
                    break;
                case 8:
                    if (p(i6, obj)) {
                        L(i10, u1.n(obj, I & 1048575), cVar);
                    }
                    break;
                case 9:
                    if (p(i6, obj)) {
                        cVar.w(i10, m(i6), u1.n(obj, I & 1048575));
                    }
                    break;
                case 10:
                    if (p(i6, obj)) {
                        cVar.n(i10, (h) u1.n(obj, I & 1048575));
                    }
                    break;
                case 11:
                    if (p(i6, obj)) {
                        cVar.C(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 12:
                    if (p(i6, obj)) {
                        cVar.p(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 13:
                    if (p(i6, obj)) {
                        cVar.x(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 14:
                    if (p(i6, obj)) {
                        cVar.y(i10, u1.m(obj, I & 1048575));
                    }
                    break;
                case 15:
                    if (p(i6, obj)) {
                        cVar.z(i10, u1.l(obj, I & 1048575));
                    }
                    break;
                case 16:
                    if (p(i6, obj)) {
                        cVar.A(i10, u1.m(obj, I & 1048575));
                    }
                    break;
                case 17:
                    if (p(i6, obj)) {
                        cVar.t(i10, m(i6), u1.n(obj, I & 1048575));
                    }
                    break;
                case 18:
                    e1.F(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 19:
                    e1.J(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 20:
                    e1.M(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 21:
                    e1.U(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 22:
                    e1.L(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 23:
                    e1.I(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 24:
                    e1.H(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 25:
                    e1.D(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 26:
                    e1.S(i10, (List) u1.n(obj, I & 1048575), cVar);
                    break;
                case 27:
                    e1.N(i10, (List) u1.n(obj, I & 1048575), cVar, m(i6));
                    break;
                case 28:
                    e1.E(i10, (List) u1.n(obj, I & 1048575), cVar);
                    break;
                case 29:
                    e1.T(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 30:
                    e1.G(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 31:
                    e1.O(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 32:
                    e1.P(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 33:
                    e1.Q(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 34:
                    e1.R(i10, (List) u1.n(obj, I & 1048575), cVar, false);
                    break;
                case 35:
                    e1.F(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 36:
                    e1.J(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 37:
                    e1.M(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 38:
                    e1.U(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 39:
                    e1.L(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 40:
                    e1.I(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 41:
                    e1.H(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 42:
                    e1.D(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 43:
                    e1.T(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 44:
                    e1.G(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 45:
                    e1.O(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 46:
                    e1.P(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 47:
                    e1.Q(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 48:
                    e1.R(i10, (List) u1.n(obj, I & 1048575), cVar, true);
                    break;
                case 49:
                    e1.K(i10, (List) u1.n(obj, I & 1048575), cVar, m(i6));
                    break;
                case 50:
                    K(cVar, i10, u1.n(obj, I & 1048575), i6);
                    break;
                case 51:
                    if (q(i10, i6, obj)) {
                        cVar.o(i10, ((Double) u1.n(obj, I & 1048575)).doubleValue());
                    }
                    break;
                case 52:
                    if (q(i10, i6, obj)) {
                        cVar.s(((Float) u1.n(obj, I & 1048575)).floatValue(), i10);
                    }
                    break;
                case 53:
                    if (q(i10, i6, obj)) {
                        cVar.v(i10, z(obj, I & 1048575));
                    }
                    break;
                case 54:
                    if (q(i10, i6, obj)) {
                        cVar.D(i10, z(obj, I & 1048575));
                    }
                    break;
                case 55:
                    if (q(i10, i6, obj)) {
                        cVar.u(i10, y(obj, I & 1048575));
                    }
                    break;
                case 56:
                    if (q(i10, i6, obj)) {
                        cVar.r(i10, z(obj, I & 1048575));
                    }
                    break;
                case 57:
                    if (q(i10, i6, obj)) {
                        cVar.q(i10, y(obj, I & 1048575));
                    }
                    break;
                case 58:
                    if (q(i10, i6, obj)) {
                        cVar.m(i10, ((Boolean) u1.n(obj, I & 1048575)).booleanValue());
                    }
                    break;
                case 59:
                    if (q(i10, i6, obj)) {
                        L(i10, u1.n(obj, I & 1048575), cVar);
                    }
                    break;
                case 60:
                    if (q(i10, i6, obj)) {
                        cVar.w(i10, m(i6), u1.n(obj, I & 1048575));
                    }
                    break;
                case 61:
                    if (q(i10, i6, obj)) {
                        cVar.n(i10, (h) u1.n(obj, I & 1048575));
                    }
                    break;
                case 62:
                    if (q(i10, i6, obj)) {
                        cVar.C(i10, y(obj, I & 1048575));
                    }
                    break;
                case 63:
                    if (q(i10, i6, obj)) {
                        cVar.p(i10, y(obj, I & 1048575));
                    }
                    break;
                case 64:
                    if (q(i10, i6, obj)) {
                        cVar.x(i10, y(obj, I & 1048575));
                    }
                    break;
                case 65:
                    if (q(i10, i6, obj)) {
                        cVar.y(i10, z(obj, I & 1048575));
                    }
                    break;
                case 66:
                    if (q(i10, i6, obj)) {
                        cVar.z(i10, y(obj, I & 1048575));
                    }
                    break;
                case 67:
                    if (q(i10, i6, obj)) {
                        cVar.A(i10, z(obj, I & 1048575));
                    }
                    break;
                case 68:
                    if (q(i10, i6, obj)) {
                        cVar.t(i10, m(i6), u1.n(obj, I & 1048575));
                    }
                    break;
            }
        }
        this.f1873m.getClass();
        ((z) obj).unknownFields.d(cVar);
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void c(Object obj, Object obj2) {
        obj2.getClass();
        int i6 = 0;
        while (true) {
            int[] iArr = this.f1861a;
            if (i6 >= iArr.length) {
                if (this.f1867g) {
                    return;
                }
                e1.B(this.f1873m, obj, obj2);
                return;
            }
            int I = I(i6);
            long j10 = 1048575 & I;
            int i10 = iArr[i6];
            switch ((I & 267386880) >>> 20) {
                case 0:
                    if (p(i6, obj2)) {
                        u1.f1878d.m(obj, j10, u1.j(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 1:
                    if (p(i6, obj2)) {
                        u1.f1878d.n(obj, j10, u1.k(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 2:
                    if (p(i6, obj2)) {
                        u1.t(obj, j10, u1.m(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 3:
                    if (p(i6, obj2)) {
                        u1.t(obj, j10, u1.m(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 4:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 5:
                    if (p(i6, obj2)) {
                        u1.t(obj, j10, u1.m(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 6:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 7:
                    if (p(i6, obj2)) {
                        u1.f1878d.k(obj, j10, u1.f(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 8:
                    if (p(i6, obj2)) {
                        u1.u(j10, obj, u1.n(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 9:
                    t(i6, obj, obj2);
                    break;
                case 10:
                    if (p(i6, obj2)) {
                        u1.u(j10, obj, u1.n(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 11:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 12:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 13:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 14:
                    if (p(i6, obj2)) {
                        u1.t(obj, j10, u1.m(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 15:
                    if (p(i6, obj2)) {
                        u1.s(u1.l(obj2, j10), j10, obj);
                        G(i6, obj);
                    }
                    break;
                case 16:
                    if (p(i6, obj2)) {
                        u1.t(obj, j10, u1.m(obj2, j10));
                        G(i6, obj);
                    }
                    break;
                case 17:
                    t(i6, obj, obj2);
                    break;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    this.f1872l.b(j10, obj, obj2);
                    break;
                case 50:
                    Class cls = e1.f1772a;
                    Object objN = u1.n(obj, j10);
                    Object objN2 = u1.n(obj2, j10);
                    this.f1874n.getClass();
                    u1.u(j10, obj, p0.b(objN, objN2));
                    break;
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                case 58:
                case 59:
                    if (q(i10, i6, obj2)) {
                        u1.u(j10, obj, u1.n(obj2, j10));
                        H(i10, i6, obj);
                    }
                    break;
                case 60:
                    u(i6, obj, obj2);
                    break;
                case 61:
                case 62:
                case 63:
                case 64:
                case 65:
                case 66:
                case 67:
                    if (q(i10, i6, obj2)) {
                        u1.u(j10, obj, u1.n(obj2, j10));
                        H(i10, i6, obj);
                    }
                    break;
                case 68:
                    u(i6, obj, obj2);
                    break;
            }
            i6 += 3;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void d(Object obj) {
        int[] iArr;
        int i6;
        int i10 = this.f1869i;
        while (true) {
            iArr = this.f1868h;
            i6 = this.f1870j;
            if (i10 >= i6) {
                break;
            }
            long jI = I(iArr[i10]) & 1048575;
            Object objN = u1.n(obj, jI);
            if (objN != null) {
                this.f1874n.getClass();
                ((o0) objN).f1836e = false;
                u1.u(jI, obj, objN);
            }
            i10++;
        }
        int length = iArr.length;
        while (i6 < length) {
            this.f1872l.a(obj, iArr[i6]);
            i6++;
        }
        this.f1873m.getClass();
        ((z) obj).unknownFields.f1821e = false;
    }

    /* JADX WARN: Code duplicated, block: B:102:0x0102 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:61:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:64:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:67:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:70:0x0104 A[LOOP:2: B:65:0x00f2->B:70:0x0104, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:89:0x0109 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x012a A[SYNTHETIC] */
    @Override // androidx.datastore.preferences.protobuf.d1
    public final boolean e(Object obj) {
        int i6;
        List list;
        d1 d1VarM;
        int i10;
        int i11 = -1;
        int i12 = 0;
        int i13 = 0;
        while (true) {
            boolean zP = true;
            if (i12 >= this.f1869i) {
                return true;
            }
            int i14 = this.f1868h[i12];
            int[] iArr = this.f1861a;
            int i15 = iArr[i14];
            int I = I(i14);
            boolean z2 = this.f1867g;
            if (z2) {
                i6 = 0;
            } else {
                int i16 = iArr[i14 + 2];
                int i17 = i16 & 1048575;
                i6 = 1 << (i16 >>> 20);
                if (i17 != i11) {
                    i13 = f1860p.getInt(obj, i17);
                    i11 = i17;
                }
            }
            if ((268435456 & I) != 0) {
                if (!(z2 ? p(i14, obj) : (i13 & i6) != 0)) {
                    return false;
                }
            }
            int i18 = (267386880 & I) >>> 20;
            if (i18 == 9 || i18 == 17) {
                if (z2) {
                    zP = p(i14, obj);
                } else if ((i6 & i13) == 0) {
                    zP = false;
                }
                if (zP && !m(i14).e(u1.n(obj, I & 1048575))) {
                    return false;
                }
            } else if (i18 == 27) {
                list = (List) u1.n(obj, I & 1048575);
                if (!list.isEmpty()) {
                    d1VarM = m(i14);
                    for (i10 = 0; i10 < list.size(); i10++) {
                        if (!d1VarM.e(list.get(i10))) {
                            zP = false;
                            break;
                        }
                    }
                }
                if (!zP) {
                    return false;
                }
            } else if (i18 == 60 || i18 == 68) {
                if (q(i15, i14, obj) && !m(i14).e(u1.n(obj, I & 1048575))) {
                    return false;
                }
            } else if (i18 == 49) {
                list = (List) u1.n(obj, I & 1048575);
                if (!list.isEmpty()) {
                    d1VarM = m(i14);
                    while (i10 < list.size()) {
                        if (!d1VarM.e(list.get(i10))) {
                            zP = false;
                            break;
                        }
                    }
                }
                if (!zP) {
                    return false;
                }
            } else if (i18 != 50) {
                continue;
            } else {
                Object objN = u1.n(obj, I & 1048575);
                this.f1874n.getClass();
                o0 o0Var = (o0) objN;
                if (!o0Var.isEmpty()) {
                    if (((c2) ((n0) this.f1862b[(i14 / 3) * 2]).f1828a.f24862c).f1741e == d2.f1754p) {
                        d1 d1VarA = null;
                        for (Object obj2 : o0Var.values()) {
                            if (d1VarA == null) {
                                d1VarA = z0.f1901c.a(obj2.getClass());
                            }
                            if (!d1VarA.e(obj2)) {
                                zP = false;
                                break;
                            }
                        }
                    }
                }
                if (!zP) {
                    return false;
                }
            }
            i12++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:108:0x01c8  */
    @Override // androidx.datastore.preferences.protobuf.d1
    public final boolean f(Object obj, Object obj2) {
        int[] iArr = this.f1861a;
        int length = iArr.length;
        int i6 = 0;
        while (true) {
            boolean zC = true;
            if (i6 >= length) {
                this.f1873m.getClass();
                return ((z) obj).unknownFields.equals(((z) obj2).unknownFields);
            }
            int I = I(i6);
            long j10 = I & 1048575;
            switch ((I & 267386880) >>> 20) {
                case 0:
                    if (!j(i6, obj, obj2) || Double.doubleToLongBits(u1.j(obj, j10)) != Double.doubleToLongBits(u1.j(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 1:
                    if (!j(i6, obj, obj2) || Float.floatToIntBits(u1.k(obj, j10)) != Float.floatToIntBits(u1.k(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 2:
                    if (!j(i6, obj, obj2) || u1.m(obj, j10) != u1.m(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 3:
                    if (!j(i6, obj, obj2) || u1.m(obj, j10) != u1.m(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 4:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 5:
                    if (!j(i6, obj, obj2) || u1.m(obj, j10) != u1.m(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 6:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 7:
                    if (!j(i6, obj, obj2) || u1.f(obj, j10) != u1.f(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 8:
                    if (!j(i6, obj, obj2) || !e1.C(u1.n(obj, j10), u1.n(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 9:
                    if (!j(i6, obj, obj2) || !e1.C(u1.n(obj, j10), u1.n(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 10:
                    if (!j(i6, obj, obj2) || !e1.C(u1.n(obj, j10), u1.n(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 11:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 12:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 13:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 14:
                    if (!j(i6, obj, obj2) || u1.m(obj, j10) != u1.m(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 15:
                    if (!j(i6, obj, obj2) || u1.l(obj, j10) != u1.l(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 16:
                    if (!j(i6, obj, obj2) || u1.m(obj, j10) != u1.m(obj2, j10)) {
                        zC = false;
                    }
                    break;
                case 17:
                    if (!j(i6, obj, obj2) || !e1.C(u1.n(obj, j10), u1.n(obj2, j10))) {
                        zC = false;
                    }
                    break;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    zC = e1.C(u1.n(obj, j10), u1.n(obj2, j10));
                    break;
                case 50:
                    zC = e1.C(u1.n(obj, j10), u1.n(obj2, j10));
                    break;
                case 51:
                case 52:
                case 53:
                case 54:
                case 55:
                case 56:
                case 57:
                case 58:
                case 59:
                case 60:
                case 61:
                case 62:
                case 63:
                case 64:
                case 65:
                case 66:
                case 67:
                case 68:
                    long j11 = iArr[i6 + 2] & 1048575;
                    if (!(u1.l(obj, j11) == u1.l(obj2, j11)) || !e1.C(u1.n(obj, j10), u1.n(obj2, j10))) {
                        zC = false;
                    }
                    break;
            }
            if (!zC) {
                return false;
            }
            i6 += 3;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final int g(Object obj) {
        return this.f1867g ? o(obj) : n(obj);
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final Object h() {
        this.f1871k.getClass();
        return ((z) this.f1865e).d(y.NEW_MUTABLE_INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:78:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:84:0x01f5 A[PHI: r3
      0x01f5: PHI (r3v31 int) = (r3v10 int), (r3v32 int) binds: [B:82:0x01f2, B:40:0x00da] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // androidx.datastore.preferences.protobuf.d1
    public final int i(Object obj) {
        int i6;
        int iA;
        int iHashCode;
        int[] iArr = this.f1861a;
        int length = iArr.length;
        int i10 = 0;
        for (int i11 = 0; i11 < length; i11 += 3) {
            int I = I(i11);
            int i12 = iArr[i11];
            long j10 = 1048575 & I;
            int i13 = 1231;
            switch ((I & 267386880) >>> 20) {
                case 0:
                    i6 = i10 * 53;
                    iA = b0.a(Double.doubleToLongBits(u1.j(obj, j10)));
                    i10 = iA + i6;
                    break;
                case 1:
                    i6 = i10 * 53;
                    iA = Float.floatToIntBits(u1.k(obj, j10));
                    i10 = iA + i6;
                    break;
                case 2:
                    i6 = i10 * 53;
                    iA = b0.a(u1.m(obj, j10));
                    i10 = iA + i6;
                    break;
                case 3:
                    i6 = i10 * 53;
                    iA = b0.a(u1.m(obj, j10));
                    i10 = iA + i6;
                    break;
                case 4:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 5:
                    i6 = i10 * 53;
                    iA = b0.a(u1.m(obj, j10));
                    i10 = iA + i6;
                    break;
                case 6:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 7:
                    i6 = i10 * 53;
                    boolean zF = u1.f(obj, j10);
                    Charset charset = b0.f1730a;
                    if (!zF) {
                        i13 = 1237;
                    }
                    iA = i13;
                    i10 = iA + i6;
                    break;
                case 8:
                    i6 = i10 * 53;
                    iA = ((String) u1.n(obj, j10)).hashCode();
                    i10 = iA + i6;
                    break;
                case 9:
                    Object objN = u1.n(obj, j10);
                    if (objN != null) {
                        iHashCode = objN.hashCode();
                    } else {
                        iHashCode = 37;
                    }
                    i10 = (i10 * 53) + iHashCode;
                    break;
                case 10:
                    i6 = i10 * 53;
                    iA = u1.n(obj, j10).hashCode();
                    i10 = iA + i6;
                    break;
                case 11:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 12:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 13:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 14:
                    i6 = i10 * 53;
                    iA = b0.a(u1.m(obj, j10));
                    i10 = iA + i6;
                    break;
                case 15:
                    i6 = i10 * 53;
                    iA = u1.l(obj, j10);
                    i10 = iA + i6;
                    break;
                case 16:
                    i6 = i10 * 53;
                    iA = b0.a(u1.m(obj, j10));
                    i10 = iA + i6;
                    break;
                case 17:
                    Object objN2 = u1.n(obj, j10);
                    if (objN2 != null) {
                        iHashCode = objN2.hashCode();
                    } else {
                        iHashCode = 37;
                    }
                    i10 = (i10 * 53) + iHashCode;
                    break;
                case 18:
                case 19:
                case 20:
                case 21:
                case 22:
                case 23:
                case 24:
                case 25:
                case 26:
                case 27:
                case 28:
                case 29:
                case 30:
                case 31:
                case 32:
                case 33:
                case 34:
                case 35:
                case 36:
                case 37:
                case 38:
                case 39:
                case 40:
                case 41:
                case 42:
                case 43:
                case 44:
                case 45:
                case 46:
                case 47:
                case 48:
                case 49:
                    i6 = i10 * 53;
                    iA = u1.n(obj, j10).hashCode();
                    i10 = iA + i6;
                    break;
                case 50:
                    i6 = i10 * 53;
                    iA = u1.n(obj, j10).hashCode();
                    i10 = iA + i6;
                    break;
                case 51:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(Double.doubleToLongBits(((Double) u1.n(obj, j10)).doubleValue()));
                        i10 = iA + i6;
                    }
                    break;
                case 52:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = Float.floatToIntBits(((Float) u1.n(obj, j10)).floatValue());
                        i10 = iA + i6;
                    }
                    break;
                case 53:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(z(obj, j10));
                        i10 = iA + i6;
                    }
                    break;
                case 54:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(z(obj, j10));
                        i10 = iA + i6;
                    }
                    break;
                case 55:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 56:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(z(obj, j10));
                        i10 = iA + i6;
                    }
                    break;
                case 57:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 58:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        boolean zBooleanValue = ((Boolean) u1.n(obj, j10)).booleanValue();
                        Charset charset2 = b0.f1730a;
                        if (!zBooleanValue) {
                            i13 = 1237;
                        }
                        iA = i13;
                        i10 = iA + i6;
                    }
                    break;
                case 59:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = ((String) u1.n(obj, j10)).hashCode();
                        i10 = iA + i6;
                    }
                    break;
                case 60:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = u1.n(obj, j10).hashCode();
                        i10 = iA + i6;
                    }
                    break;
                case 61:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = u1.n(obj, j10).hashCode();
                        i10 = iA + i6;
                    }
                    break;
                case 62:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 63:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 64:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 65:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(z(obj, j10));
                        i10 = iA + i6;
                    }
                    break;
                case 66:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = y(obj, j10);
                        i10 = iA + i6;
                    }
                    break;
                case 67:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = b0.a(z(obj, j10));
                        i10 = iA + i6;
                    }
                    break;
                case 68:
                    if (q(i12, i11, obj)) {
                        i6 = i10 * 53;
                        iA = u1.n(obj, j10).hashCode();
                        i10 = iA + i6;
                    }
                    break;
            }
        }
        this.f1873m.getClass();
        return ((z) obj).unknownFields.hashCode() + (i10 * 53);
    }

    public final boolean j(int i6, Object obj, Object obj2) {
        return p(i6, obj) == p(i6, obj2);
    }

    public final void k(Object obj, int i6, Object obj2) {
        int i10 = this.f1861a[i6];
        if (u1.n(obj, I(i6) & 1048575) == null) {
            return;
        }
        l(i6);
    }

    public final void l(int i6) {
        android.support.v4.media.e.w(this.f1862b[((i6 / 3) * 2) + 1]);
    }

    public final d1 m(int i6) {
        int i10 = (i6 / 3) * 2;
        Object[] objArr = this.f1862b;
        d1 d1Var = (d1) objArr[i10];
        if (d1Var != null) {
            return d1Var;
        }
        d1 d1VarA = z0.f1901c.a((Class) objArr[i10 + 1]);
        objArr[i10] = d1VarA;
        return d1VarA;
    }

    public final int n(Object obj) {
        int i6;
        int iK;
        int iJ;
        int i10;
        int iZ;
        int iB;
        int i11 = -1;
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        while (true) {
            int[] iArr = this.f1861a;
            if (i12 >= iArr.length) {
                this.f1873m.getClass();
                return ((z) obj).unknownFields.a() + i13;
            }
            int I = I(i12);
            int i15 = iArr[i12];
            int i16 = (267386880 & I) >>> 20;
            Unsafe unsafe = f1860p;
            if (i16 <= 17) {
                int i17 = iArr[i12 + 2];
                int i18 = i17 & 1048575;
                i6 = 1 << (i17 >>> 20);
                if (i18 != i11) {
                    i14 = unsafe.getInt(obj, i18);
                    i11 = i18;
                }
            } else {
                i6 = 0;
            }
            long j10 = I & 1048575;
            switch (i16) {
                case 0:
                    if ((i6 & i14) != 0) {
                        iK = o.k(i15);
                        i13 += iK;
                    }
                    break;
                case 1:
                    if ((i6 & i14) != 0) {
                        iK = o.o(i15);
                        i13 += iK;
                    }
                    break;
                case 2:
                    if ((i6 & i14) != 0) {
                        iK = o.s(i15, unsafe.getLong(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 3:
                    if ((i6 & i14) != 0) {
                        iK = o.C(i15, unsafe.getLong(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 4:
                    if ((i6 & i14) != 0) {
                        iK = o.q(i15, unsafe.getInt(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 5:
                    if ((i6 & i14) != 0) {
                        iK = o.n(i15);
                        i13 += iK;
                    }
                    break;
                case 6:
                    if ((i6 & i14) != 0) {
                        iK = o.m(i15);
                        i13 += iK;
                    }
                    break;
                case 7:
                    if ((i6 & i14) != 0) {
                        iK = o.i(i15);
                        i13 += iK;
                    }
                    break;
                case 8:
                    if ((i6 & i14) != 0) {
                        Object object = unsafe.getObject(obj, j10);
                        iJ = object instanceof h ? o.j(i15, (h) object) : o.x(i15, (String) object);
                        i13 = iJ + i13;
                    }
                    break;
                case 9:
                    if ((i6 & i14) != 0) {
                        iK = e1.o(i15, m(i12), unsafe.getObject(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 10:
                    if ((i6 & i14) != 0) {
                        iK = o.j(i15, (h) unsafe.getObject(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 11:
                    if ((i6 & i14) != 0) {
                        iK = o.A(i15, unsafe.getInt(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 12:
                    if ((i6 & i14) != 0) {
                        iK = o.l(i15, unsafe.getInt(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 13:
                    if ((i6 & i14) != 0) {
                        iK = o.t(i15);
                        i13 += iK;
                    }
                    break;
                case 14:
                    if ((i6 & i14) != 0) {
                        iK = o.u(i15);
                        i13 += iK;
                    }
                    break;
                case 15:
                    if ((i6 & i14) != 0) {
                        iK = o.v(i15, unsafe.getInt(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 16:
                    if ((i6 & i14) != 0) {
                        iK = o.w(i15, unsafe.getLong(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 17:
                    if ((i6 & i14) != 0) {
                        iK = o.p(i15, (b) unsafe.getObject(obj, j10), m(i12));
                        i13 += iK;
                    }
                    break;
                case 18:
                    iK = e1.h(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 19:
                    iK = e1.f(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 20:
                    iK = e1.m(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 21:
                    iK = e1.x(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 22:
                    iK = e1.k(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 23:
                    iK = e1.h(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 24:
                    iK = e1.f(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 25:
                    iK = e1.a(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 26:
                    iK = e1.u(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 27:
                    iK = e1.p(i15, (List) unsafe.getObject(obj, j10), m(i12));
                    i13 += iK;
                    break;
                case 28:
                    iK = e1.c(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 29:
                    iK = e1.v(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 30:
                    iK = e1.d(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 31:
                    iK = e1.f(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 32:
                    iK = e1.h(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 33:
                    iK = e1.q(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 34:
                    iK = e1.s(i15, (List) unsafe.getObject(obj, j10));
                    i13 += iK;
                    break;
                case 35:
                    i10 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 36:
                    i10 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 37:
                    i10 = e1.n((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 38:
                    i10 = e1.y((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 39:
                    i10 = e1.l((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 40:
                    i10 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 41:
                    i10 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 42:
                    i10 = e1.b((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 43:
                    i10 = e1.w((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 44:
                    i10 = e1.e((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 45:
                    i10 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 46:
                    i10 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 47:
                    i10 = e1.r((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 48:
                    i10 = e1.t((List) unsafe.getObject(obj, j10));
                    if (i10 > 0) {
                        iZ = o.z(i15);
                        iB = o.B(i10);
                        i13 = iB + iZ + i10 + i13;
                    }
                    break;
                case 49:
                    iK = e1.j(i15, (List) unsafe.getObject(obj, j10), m(i12));
                    i13 += iK;
                    break;
                case 50:
                    Object object2 = unsafe.getObject(obj, j10);
                    Object obj2 = this.f1862b[(i12 / 3) * 2];
                    this.f1874n.getClass();
                    iK = p0.a(i15, object2, obj2);
                    i13 += iK;
                    break;
                case 51:
                    if (q(i15, i12, obj)) {
                        iK = o.k(i15);
                        i13 += iK;
                    }
                    break;
                case 52:
                    if (q(i15, i12, obj)) {
                        iK = o.o(i15);
                        i13 += iK;
                    }
                    break;
                case 53:
                    if (q(i15, i12, obj)) {
                        iK = o.s(i15, z(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 54:
                    if (q(i15, i12, obj)) {
                        iK = o.C(i15, z(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 55:
                    if (q(i15, i12, obj)) {
                        iK = o.q(i15, y(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 56:
                    if (q(i15, i12, obj)) {
                        iK = o.n(i15);
                        i13 += iK;
                    }
                    break;
                case 57:
                    if (q(i15, i12, obj)) {
                        iK = o.m(i15);
                        i13 += iK;
                    }
                    break;
                case 58:
                    if (q(i15, i12, obj)) {
                        iK = o.i(i15);
                        i13 += iK;
                    }
                    break;
                case 59:
                    if (q(i15, i12, obj)) {
                        Object object3 = unsafe.getObject(obj, j10);
                        iJ = object3 instanceof h ? o.j(i15, (h) object3) : o.x(i15, (String) object3);
                        i13 = iJ + i13;
                    }
                    break;
                case 60:
                    if (q(i15, i12, obj)) {
                        iK = e1.o(i15, m(i12), unsafe.getObject(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 61:
                    if (q(i15, i12, obj)) {
                        iK = o.j(i15, (h) unsafe.getObject(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 62:
                    if (q(i15, i12, obj)) {
                        iK = o.A(i15, y(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 63:
                    if (q(i15, i12, obj)) {
                        iK = o.l(i15, y(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 64:
                    if (q(i15, i12, obj)) {
                        iK = o.t(i15);
                        i13 += iK;
                    }
                    break;
                case 65:
                    if (q(i15, i12, obj)) {
                        iK = o.u(i15);
                        i13 += iK;
                    }
                    break;
                case 66:
                    if (q(i15, i12, obj)) {
                        iK = o.v(i15, y(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 67:
                    if (q(i15, i12, obj)) {
                        iK = o.w(i15, z(obj, j10));
                        i13 += iK;
                    }
                    break;
                case 68:
                    if (q(i15, i12, obj)) {
                        iK = o.p(i15, (b) unsafe.getObject(obj, j10), m(i12));
                        i13 += iK;
                    }
                    break;
            }
            i12 += 3;
        }
    }

    public final int o(Object obj) {
        int iK;
        int iJ;
        int i6;
        int iZ;
        int iB;
        int i10 = 0;
        int i11 = 0;
        while (true) {
            int[] iArr = this.f1861a;
            if (i10 >= iArr.length) {
                this.f1873m.getClass();
                return ((z) obj).unknownFields.a() + i11;
            }
            int I = I(i10);
            int i12 = (267386880 & I) >>> 20;
            int i13 = iArr[i10];
            long j10 = I & 1048575;
            if (i12 >= u.f1854h.a() && i12 <= u.f1855i.a()) {
                int i14 = iArr[i10 + 2];
            }
            Unsafe unsafe = f1860p;
            switch (i12) {
                case 0:
                    if (p(i10, obj)) {
                        iK = o.k(i13);
                        i11 += iK;
                    }
                    break;
                case 1:
                    if (p(i10, obj)) {
                        iK = o.o(i13);
                        i11 += iK;
                    }
                    break;
                case 2:
                    if (p(i10, obj)) {
                        iK = o.s(i13, u1.m(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 3:
                    if (p(i10, obj)) {
                        iK = o.C(i13, u1.m(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 4:
                    if (p(i10, obj)) {
                        iK = o.q(i13, u1.l(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 5:
                    if (p(i10, obj)) {
                        iK = o.n(i13);
                        i11 += iK;
                    }
                    break;
                case 6:
                    if (p(i10, obj)) {
                        iK = o.m(i13);
                        i11 += iK;
                    }
                    break;
                case 7:
                    if (p(i10, obj)) {
                        iK = o.i(i13);
                        i11 += iK;
                    }
                    break;
                case 8:
                    if (p(i10, obj)) {
                        Object objN = u1.n(obj, j10);
                        iJ = objN instanceof h ? o.j(i13, (h) objN) : o.x(i13, (String) objN);
                        i11 = iJ + i11;
                    }
                    break;
                case 9:
                    if (p(i10, obj)) {
                        iK = e1.o(i13, m(i10), u1.n(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 10:
                    if (p(i10, obj)) {
                        iK = o.j(i13, (h) u1.n(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 11:
                    if (p(i10, obj)) {
                        iK = o.A(i13, u1.l(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 12:
                    if (p(i10, obj)) {
                        iK = o.l(i13, u1.l(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 13:
                    if (p(i10, obj)) {
                        iK = o.t(i13);
                        i11 += iK;
                    }
                    break;
                case 14:
                    if (p(i10, obj)) {
                        iK = o.u(i13);
                        i11 += iK;
                    }
                    break;
                case 15:
                    if (p(i10, obj)) {
                        iK = o.v(i13, u1.l(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 16:
                    if (p(i10, obj)) {
                        iK = o.w(i13, u1.m(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 17:
                    if (p(i10, obj)) {
                        iK = o.p(i13, (b) u1.n(obj, j10), m(i10));
                        i11 += iK;
                    }
                    break;
                case 18:
                    iK = e1.h(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 19:
                    iK = e1.f(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 20:
                    iK = e1.m(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 21:
                    iK = e1.x(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 22:
                    iK = e1.k(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 23:
                    iK = e1.h(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 24:
                    iK = e1.f(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 25:
                    iK = e1.a(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 26:
                    iK = e1.u(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 27:
                    iK = e1.p(i13, r(obj, j10), m(i10));
                    i11 += iK;
                    break;
                case 28:
                    iK = e1.c(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 29:
                    iK = e1.v(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 30:
                    iK = e1.d(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 31:
                    iK = e1.f(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 32:
                    iK = e1.h(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 33:
                    iK = e1.q(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 34:
                    iK = e1.s(i13, r(obj, j10));
                    i11 += iK;
                    break;
                case 35:
                    i6 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 36:
                    i6 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 37:
                    i6 = e1.n((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 38:
                    i6 = e1.y((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 39:
                    i6 = e1.l((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 40:
                    i6 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 41:
                    i6 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 42:
                    i6 = e1.b((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 43:
                    i6 = e1.w((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 44:
                    i6 = e1.e((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 45:
                    i6 = e1.g((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 46:
                    i6 = e1.i((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 47:
                    i6 = e1.r((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 48:
                    i6 = e1.t((List) unsafe.getObject(obj, j10));
                    if (i6 > 0) {
                        iZ = o.z(i13);
                        iB = o.B(i6);
                        i11 = iB + iZ + i6 + i11;
                    }
                    break;
                case 49:
                    iK = e1.j(i13, r(obj, j10), m(i10));
                    i11 += iK;
                    break;
                case 50:
                    Object objN2 = u1.n(obj, j10);
                    Object obj2 = this.f1862b[(i10 / 3) * 2];
                    this.f1874n.getClass();
                    iK = p0.a(i13, objN2, obj2);
                    i11 += iK;
                    break;
                case 51:
                    if (q(i13, i10, obj)) {
                        iK = o.k(i13);
                        i11 += iK;
                    }
                    break;
                case 52:
                    if (q(i13, i10, obj)) {
                        iK = o.o(i13);
                        i11 += iK;
                    }
                    break;
                case 53:
                    if (q(i13, i10, obj)) {
                        iK = o.s(i13, z(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 54:
                    if (q(i13, i10, obj)) {
                        iK = o.C(i13, z(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 55:
                    if (q(i13, i10, obj)) {
                        iK = o.q(i13, y(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 56:
                    if (q(i13, i10, obj)) {
                        iK = o.n(i13);
                        i11 += iK;
                    }
                    break;
                case 57:
                    if (q(i13, i10, obj)) {
                        iK = o.m(i13);
                        i11 += iK;
                    }
                    break;
                case 58:
                    if (q(i13, i10, obj)) {
                        iK = o.i(i13);
                        i11 += iK;
                    }
                    break;
                case 59:
                    if (q(i13, i10, obj)) {
                        Object objN3 = u1.n(obj, j10);
                        iJ = objN3 instanceof h ? o.j(i13, (h) objN3) : o.x(i13, (String) objN3);
                        i11 = iJ + i11;
                    }
                    break;
                case 60:
                    if (q(i13, i10, obj)) {
                        iK = e1.o(i13, m(i10), u1.n(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 61:
                    if (q(i13, i10, obj)) {
                        iK = o.j(i13, (h) u1.n(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 62:
                    if (q(i13, i10, obj)) {
                        iK = o.A(i13, y(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 63:
                    if (q(i13, i10, obj)) {
                        iK = o.l(i13, y(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 64:
                    if (q(i13, i10, obj)) {
                        iK = o.t(i13);
                        i11 += iK;
                    }
                    break;
                case 65:
                    if (q(i13, i10, obj)) {
                        iK = o.u(i13);
                        i11 += iK;
                    }
                    break;
                case 66:
                    if (q(i13, i10, obj)) {
                        iK = o.v(i13, y(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 67:
                    if (q(i13, i10, obj)) {
                        iK = o.w(i13, z(obj, j10));
                        i11 += iK;
                    }
                    break;
                case 68:
                    if (q(i13, i10, obj)) {
                        iK = o.p(i13, (b) u1.n(obj, j10), m(i10));
                        i11 += iK;
                    }
                    break;
            }
            i10 += 3;
        }
    }

    public final boolean p(int i6, Object obj) {
        boolean zEquals;
        if (!this.f1867g) {
            int i10 = this.f1861a[i6 + 2];
            return (u1.l(obj, (long) (i10 & 1048575)) & (1 << (i10 >>> 20))) != 0;
        }
        int I = I(i6);
        long j10 = I & 1048575;
        switch ((I & 267386880) >>> 20) {
            case 0:
                return u1.j(obj, j10) != 0.0d;
            case 1:
                return u1.k(obj, j10) != 0.0f;
            case 2:
                return u1.m(obj, j10) != 0;
            case 3:
                return u1.m(obj, j10) != 0;
            case 4:
                return u1.l(obj, j10) != 0;
            case 5:
                return u1.m(obj, j10) != 0;
            case 6:
                return u1.l(obj, j10) != 0;
            case 7:
                return u1.f(obj, j10);
            case 8:
                Object objN = u1.n(obj, j10);
                if (objN instanceof String) {
                    zEquals = ((String) objN).isEmpty();
                } else {
                    if (!(objN instanceof h)) {
                        throw new IllegalArgumentException();
                    }
                    zEquals = h.f1785h.equals(objN);
                }
                break;
            case 9:
                return u1.n(obj, j10) != null;
            case 10:
                zEquals = h.f1785h.equals(u1.n(obj, j10));
                break;
            case 11:
                return u1.l(obj, j10) != 0;
            case 12:
                return u1.l(obj, j10) != 0;
            case 13:
                return u1.l(obj, j10) != 0;
            case 14:
                return u1.m(obj, j10) != 0;
            case 15:
                return u1.l(obj, j10) != 0;
            case 16:
                return u1.m(obj, j10) != 0;
            case 17:
                return u1.n(obj, j10) != null;
            default:
                throw new IllegalArgumentException();
        }
        return !zEquals;
    }

    public final boolean q(int i6, int i10, Object obj) {
        return u1.l(obj, (long) (this.f1861a[i10 + 2] & 1048575)) == i6;
    }

    public final void s(Object obj, int i6, Object obj2, q qVar, c1 c1Var) {
        long jI = I(i6) & 1048575;
        Object objN = u1.n(obj, jI);
        p0 p0Var = this.f1874n;
        if (objN == null) {
            p0Var.getClass();
            objN = o0.f1835h.b();
            u1.u(jI, obj, objN);
        } else {
            p0Var.getClass();
            if (!((o0) objN).f1836e) {
                Object objB = o0.f1835h.b();
                p0.b(objB, objN);
                u1.u(jI, obj, objB);
                objN = objB;
            }
        }
        p0Var.getClass();
        c1Var.n((o0) objN, ((n0) obj2).f1828a, qVar);
    }

    public final void t(int i6, Object obj, Object obj2) {
        long jI = I(i6) & 1048575;
        if (p(i6, obj2)) {
            Object objN = u1.n(obj, jI);
            Object objN2 = u1.n(obj2, jI);
            if (objN != null && objN2 != null) {
                u1.u(jI, obj, b0.b(objN, objN2));
                G(i6, obj);
            } else if (objN2 != null) {
                u1.u(jI, obj, objN2);
                G(i6, obj);
            }
        }
    }

    public final void u(int i6, Object obj, Object obj2) {
        int I = I(i6);
        int i10 = this.f1861a[i6];
        long j10 = I & 1048575;
        if (q(i10, i6, obj2)) {
            Object objN = u1.n(obj, j10);
            Object objN2 = u1.n(obj2, j10);
            if (objN != null && objN2 != null) {
                u1.u(j10, obj, b0.b(objN, objN2));
                H(i10, i6, obj);
            } else if (objN2 != null) {
                u1.u(j10, obj, objN2);
                H(i10, i6, obj);
            }
        }
    }
}
