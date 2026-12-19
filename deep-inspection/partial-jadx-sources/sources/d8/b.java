package d8;

import android.util.Log;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import java.text.Collator;
import java.util.ArrayList;
import mm.j;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final j f8371k = k.G(q.a.D);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f8372j;

    public b(boolean z2) {
        this.f8372j = z2;
        StringBuilder sb2 = new StringBuilder("Self validation. Result: ");
        char[] cArr = c.f8373a;
        boolean z3 = false;
        char c3 = cArr[0];
        String strValueOf = String.valueOf(c3);
        for (int i6 = 0; i6 < 407; i6++) {
            char c7 = cArr[i6];
            if (c3 != c7) {
                String strValueOf2 = String.valueOf(c7);
                if (c.f8381i.compare(strValueOf, strValueOf2) >= 0) {
                    String str = "Internal error in Unihan table. The last string " + strValueOf + "  is greater than current string " + strValueOf2 + '.';
                    k.m(str, OdmProviderContract.WorkHistory.COLUMN_LOG);
                    Log.i("HanziToPinyin", str);
                    sb2.append(z3);
                    String string = sb2.toString();
                    k.m(string, OdmProviderContract.WorkHistory.COLUMN_LOG);
                    Log.i("HanziToPinyin", string);
                }
                strValueOf = strValueOf2;
            }
        }
        z3 = true;
        sb2.append(z3);
        String string2 = sb2.toString();
        k.m(string2, OdmProviderContract.WorkHistory.COLUMN_LOG);
        Log.i("HanziToPinyin", string2);
    }

    public static void a(StringBuilder sb2, ArrayList arrayList, int i6) {
        String string = sb2.toString();
        k.l(string, "sb.toString()");
        arrayList.add(new f(string, i6, string));
        sb2.setLength(0);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0163  */
    /* JADX WARN: Code duplicated, block: B:103:0x0169  */
    /* JADX WARN: Code duplicated, block: B:106:0x0177 A[LOOP:6: B:101:0x0166->B:106:0x0177, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:109:0x017d  */
    /* JADX WARN: Code duplicated, block: B:111:0x0180  */
    /* JADX WARN: Code duplicated, block: B:113:0x0183  */
    /* JADX WARN: Code duplicated, block: B:115:0x0186  */
    /* JADX WARN: Code duplicated, block: B:116:0x0188  */
    /* JADX WARN: Code duplicated, block: B:117:0x018f  */
    /* JADX WARN: Code duplicated, block: B:118:0x0196  */
    /* JADX WARN: Code duplicated, block: B:119:0x019d  */
    /* JADX WARN: Code duplicated, block: B:122:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:123:0x01a9  */
    /* JADX WARN: Code duplicated, block: B:125:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:128:0x01c1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:129:0x01c3  */
    /* JADX WARN: Code duplicated, block: B:130:0x01c6  */
    /* JADX WARN: Code duplicated, block: B:144:0x01fc  */
    /* JADX WARN: Code duplicated, block: B:146:0x0202  */
    /* JADX WARN: Code duplicated, block: B:147:0x0204  */
    /* JADX WARN: Code duplicated, block: B:149:0x0207  */
    /* JADX WARN: Code duplicated, block: B:151:0x020f  */
    /* JADX WARN: Code duplicated, block: B:152:0x0211  */
    /* JADX WARN: Code duplicated, block: B:154:0x0217  */
    /* JADX WARN: Code duplicated, block: B:155:0x0219  */
    /* JADX WARN: Code duplicated, block: B:157:0x021c  */
    /* JADX WARN: Code duplicated, block: B:184:0x0175 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:186:0x01cb A[EDGE_INSN: B:186:0x01cb->B:133:0x01cb BREAK  A[LOOP:7: B:124:0x01ac->B:131:0x01c8], SYNTHETIC] */
    public final ArrayList b(String str) {
        int i6;
        Collator collator;
        int iCompare;
        int i10;
        int i11;
        int i12;
        int i13;
        f fVar;
        int i14;
        int i15;
        char[] cArr;
        int i16;
        int i17;
        int i18;
        int i19;
        byte b3;
        String str2 = str;
        k.m(str2, "input");
        ArrayList arrayList = new ArrayList();
        if (this.f8372j) {
            int i20 = 0;
            int i21 = 1;
            if (!(str.length() == 0)) {
                int length = str.length();
                StringBuilder sb2 = new StringBuilder();
                int i22 = 0;
                int i23 = 1;
                while (i22 < length) {
                    char cCharAt = str2.charAt(i22);
                    if (cCharAt == ' ') {
                        if ((sb2.length() > 0 ? i21 : i20) != 0) {
                            a(sb2, arrayList, i23);
                        }
                        i10 = i21;
                    } else if (cCharAt < 256) {
                        if (i23 != i21) {
                            if ((sb2.length() > 0 ? i21 : i20) != 0) {
                                a(sb2, arrayList, i23);
                            }
                        }
                        sb2.append(Character.toUpperCase(cCharAt));
                        i10 = i21;
                        i23 = i10;
                    } else if (k.o(cCharAt, 13312) < 0) {
                        if (i23 != 3) {
                            if ((sb2.length() > 0 ? i21 : i20) != 0) {
                                a(sb2, arrayList, i23);
                            }
                        }
                        sb2.append(cCharAt);
                        i10 = i21;
                        i23 = 3;
                    } else {
                        f fVar2 = new f("", i20, "");
                        String strValueOf = String.valueOf(cCharAt);
                        int i24 = i20;
                        while (true) {
                            if (i24 >= 27) {
                                i6 = -1;
                                break;
                            }
                            if (k.d(strValueOf, String.valueOf(c.f8379g[i24]))) {
                                i6 = c.f8380h[i24];
                                break;
                            }
                            i24++;
                        }
                        if (i6 > -1) {
                            fVar2.f8387a = 2;
                            i10 = i21;
                        } else {
                            if (cCharAt < 256) {
                                fVar2.f8387a = i21;
                                k.m(strValueOf, "<set-?>");
                                fVar2.f8389c = strValueOf;
                            } else if (k.o(cCharAt, 13312) >= 0 && (iCompare = (collator = c.f8381i).compare(strValueOf, "阿")) >= 0) {
                                if (iCompare == 0) {
                                    fVar2.f8387a = 2;
                                    i6 = 0;
                                } else {
                                    iCompare = collator.compare(strValueOf, "蓙");
                                    if (iCompare > 0) {
                                        fVar2.f8387a = 3;
                                        k.m(strValueOf, "<set-?>");
                                        fVar2.f8389c = strValueOf;
                                    } else if (iCompare == 0) {
                                        fVar2.f8387a = 2;
                                        i6 = 406;
                                    }
                                }
                                fVar2.f8387a = 2;
                                if (i6 < 0) {
                                    String strValueOf2 = String.valueOf(cCharAt);
                                    char[] cArr2 = c.f8375c;
                                    int i25 = 0;
                                    while (true) {
                                        if (i25 >= 57) {
                                            i11 = 0;
                                            break;
                                        }
                                        if (k.d(strValueOf2, String.valueOf(cArr2[i25]))) {
                                            i11 = i21;
                                            break;
                                        }
                                        i25++;
                                    }
                                    if (i11 != 0) {
                                        i12 = i11;
                                        break;
                                    }
                                    char[] cArr3 = c.f8376d;
                                    int i26 = 0;
                                    while (true) {
                                        if (i26 >= 13) {
                                            i12 = i11;
                                            break;
                                        }
                                        if (k.d(strValueOf2, String.valueOf(cArr3[i26]))) {
                                            i12 = 2;
                                            i11 = 1;
                                            break;
                                        }
                                        i26++;
                                    }
                                    if (i11 == 0) {
                                        char[] cArr4 = c.f8377e;
                                        int i27 = 0;
                                        while (true) {
                                            if (i27 < 11) {
                                                if (k.d(strValueOf2, String.valueOf(cArr4[i27]))) {
                                                    i13 = 3;
                                                    i11 = 1;
                                                    break;
                                                }
                                                i27++;
                                            }
                                        }
                                        if (i11 == 0) {
                                            cArr = c.f8378f;
                                            for (i16 = 0; i16 < 5; i16++) {
                                                if (k.d(strValueOf2, String.valueOf(cArr[i16]))) {
                                                    i13 = 4;
                                                    break;
                                                }
                                            }
                                        }
                                        i10 = 1;
                                        if (i13 != 1) {
                                            fVar2.f8387a = 2;
                                            fVar2.f8389c = "LV";
                                        } else if (i13 != 2) {
                                            fVar2.f8387a = 2;
                                            fVar2.f8389c = "LVE";
                                        } else if (i13 != 3) {
                                            if (i13 != 4) {
                                                fVar = null;
                                            } else {
                                                fVar2.f8387a = 2;
                                                fVar2.f8389c = "NVE";
                                            }
                                            if (fVar != null) {
                                                fVar2 = fVar;
                                            } else {
                                                i14 = 406;
                                                i15 = 0;
                                                while (i15 <= i14) {
                                                    i6 = (i15 + i14) / 2;
                                                    iCompare = collator.compare(strValueOf, String.valueOf(c.f8373a[i6]));
                                                    if (iCompare == 0) {
                                                        break;
                                                    }
                                                    if (iCompare > 0) {
                                                        i15 = i6 + 1;
                                                    } else {
                                                        i14 = i6 - 1;
                                                    }
                                                }
                                            }
                                            i17 = fVar2.f8387a;
                                            if (i17 == 2) {
                                                if (sb2.length() > 0) {
                                                    i19 = i10;
                                                } else {
                                                    i19 = 0;
                                                }
                                                if (i19 != 0) {
                                                    a(sb2, arrayList, i23);
                                                }
                                                arrayList.add(fVar2);
                                                i23 = 2;
                                            } else {
                                                if (i23 != i17) {
                                                    if (sb2.length() > 0) {
                                                        i18 = i10;
                                                    } else {
                                                        i18 = 0;
                                                    }
                                                    if (i18 != 0) {
                                                        a(sb2, arrayList, i23);
                                                    }
                                                }
                                                sb2.append(cCharAt);
                                                i23 = fVar2.f8387a;
                                            }
                                        } else {
                                            fVar2.f8387a = 2;
                                            fVar2.f8389c = "NV";
                                        }
                                        fVar = fVar2;
                                        if (fVar != null) {
                                            fVar2 = fVar;
                                        } else {
                                            i14 = 406;
                                            i15 = 0;
                                            while (i15 <= i14) {
                                                i6 = (i15 + i14) / 2;
                                                iCompare = collator.compare(strValueOf, String.valueOf(c.f8373a[i6]));
                                                if (iCompare == 0) {
                                                    break;
                                                    break;
                                                }
                                                if (iCompare > 0) {
                                                    i15 = i6 + 1;
                                                } else {
                                                    i14 = i6 - 1;
                                                }
                                            }
                                        }
                                        i17 = fVar2.f8387a;
                                        if (i17 == 2) {
                                            if (sb2.length() > 0) {
                                                i19 = i10;
                                            } else {
                                                i19 = 0;
                                            }
                                            if (i19 != 0) {
                                                a(sb2, arrayList, i23);
                                            }
                                            arrayList.add(fVar2);
                                            i23 = 2;
                                        } else {
                                            if (i23 != i17) {
                                                if (sb2.length() > 0) {
                                                    i18 = i10;
                                                } else {
                                                    i18 = 0;
                                                }
                                                if (i18 != 0) {
                                                    a(sb2, arrayList, i23);
                                                }
                                            }
                                            sb2.append(cCharAt);
                                            i23 = fVar2.f8387a;
                                        }
                                    }
                                    i13 = i12;
                                    if (i11 == 0) {
                                        cArr = c.f8378f;
                                        while (i16 < 5) {
                                            if (k.d(strValueOf2, String.valueOf(cArr[i16]))) {
                                                i13 = 4;
                                                break;
                                            }
                                        }
                                    }
                                    i10 = 1;
                                    if (i13 != 1) {
                                        fVar2.f8387a = 2;
                                        fVar2.f8389c = "LV";
                                    } else if (i13 != 2) {
                                        fVar2.f8387a = 2;
                                        fVar2.f8389c = "LVE";
                                    } else if (i13 != 3) {
                                        if (i13 != 4) {
                                            fVar = null;
                                        } else {
                                            fVar2.f8387a = 2;
                                            fVar2.f8389c = "NVE";
                                        }
                                        if (fVar != null) {
                                            fVar2 = fVar;
                                        } else {
                                            i14 = 406;
                                            i15 = 0;
                                            while (i15 <= i14) {
                                                i6 = (i15 + i14) / 2;
                                                iCompare = collator.compare(strValueOf, String.valueOf(c.f8373a[i6]));
                                                if (iCompare == 0) {
                                                    break;
                                                    break;
                                                }
                                                if (iCompare > 0) {
                                                    i15 = i6 + 1;
                                                } else {
                                                    i14 = i6 - 1;
                                                }
                                            }
                                        }
                                        i17 = fVar2.f8387a;
                                        if (i17 == 2) {
                                            if (sb2.length() > 0) {
                                                i19 = i10;
                                            } else {
                                                i19 = 0;
                                            }
                                            if (i19 != 0) {
                                                a(sb2, arrayList, i23);
                                            }
                                            arrayList.add(fVar2);
                                            i23 = 2;
                                        } else {
                                            if (i23 != i17) {
                                                if (sb2.length() > 0) {
                                                    i18 = i10;
                                                } else {
                                                    i18 = 0;
                                                }
                                                if (i18 != 0) {
                                                    a(sb2, arrayList, i23);
                                                }
                                            }
                                            sb2.append(cCharAt);
                                            i23 = fVar2.f8387a;
                                        }
                                    } else {
                                        fVar2.f8387a = 2;
                                        fVar2.f8389c = "NV";
                                    }
                                    fVar = fVar2;
                                    if (fVar != null) {
                                        fVar2 = fVar;
                                    } else {
                                        i14 = 406;
                                        i15 = 0;
                                        while (i15 <= i14) {
                                            i6 = (i15 + i14) / 2;
                                            iCompare = collator.compare(strValueOf, String.valueOf(c.f8373a[i6]));
                                            if (iCompare == 0) {
                                                break;
                                                break;
                                            }
                                            if (iCompare > 0) {
                                                i15 = i6 + 1;
                                            } else {
                                                i14 = i6 - 1;
                                            }
                                        }
                                    }
                                    i17 = fVar2.f8387a;
                                    if (i17 == 2) {
                                        if (sb2.length() > 0) {
                                            i19 = i10;
                                        } else {
                                            i19 = 0;
                                        }
                                        if (i19 != 0) {
                                            a(sb2, arrayList, i23);
                                        }
                                        arrayList.add(fVar2);
                                        i23 = 2;
                                    } else {
                                        if (i23 != i17) {
                                            if (sb2.length() > 0) {
                                                i18 = i10;
                                            } else {
                                                i18 = 0;
                                            }
                                            if (i18 != 0) {
                                                a(sb2, arrayList, i23);
                                            }
                                        }
                                        sb2.append(cCharAt);
                                        i23 = fVar2.f8387a;
                                    }
                                } else {
                                    i10 = i21;
                                }
                                if (iCompare < 0) {
                                    i6--;
                                }
                            } else {
                                fVar2.f8387a = 3;
                                k.m(strValueOf, "<set-?>");
                                fVar2.f8389c = strValueOf;
                            }
                            i10 = i21;
                            i17 = fVar2.f8387a;
                            if (i17 == 2) {
                                if (sb2.length() > 0) {
                                    i19 = i10;
                                } else {
                                    i19 = 0;
                                }
                                if (i19 != 0) {
                                    a(sb2, arrayList, i23);
                                }
                                arrayList.add(fVar2);
                                i23 = 2;
                            } else {
                                if (i23 != i17) {
                                    if (sb2.length() > 0) {
                                        i18 = i10;
                                    } else {
                                        i18 = 0;
                                    }
                                    if (i18 != 0) {
                                        a(sb2, arrayList, i23);
                                    }
                                }
                                sb2.append(cCharAt);
                                i23 = fVar2.f8387a;
                            }
                        }
                        StringBuilder sb3 = new StringBuilder();
                        int i28 = 0;
                        while (true) {
                            byte[] bArr = c.f8374b[i6];
                            if (i28 >= bArr.length || (b3 = bArr[i28]) == 0) {
                                break;
                            }
                            sb3.append((char) (b3 & 65535));
                            i28++;
                        }
                        String string = sb3.toString();
                        k.l(string, "pinyin.toString()");
                        fVar2.f8389c = string;
                        i17 = fVar2.f8387a;
                        if (i17 == 2) {
                            if (sb2.length() > 0) {
                                i19 = i10;
                            } else {
                                i19 = 0;
                            }
                            if (i19 != 0) {
                                a(sb2, arrayList, i23);
                            }
                            arrayList.add(fVar2);
                            i23 = 2;
                        } else {
                            if (i23 != i17) {
                                if (sb2.length() > 0) {
                                    i18 = i10;
                                } else {
                                    i18 = 0;
                                }
                                if (i18 != 0) {
                                    a(sb2, arrayList, i23);
                                }
                            }
                            sb2.append(cCharAt);
                            i23 = fVar2.f8387a;
                        }
                    }
                    i22++;
                    str2 = str;
                    i21 = i10;
                    i20 = 0;
                }
                int i29 = i21;
                if (sb2.length() <= 0) {
                    i29 = 0;
                }
                if (i29 != 0) {
                    a(sb2, arrayList, i23);
                }
            }
        }
        return arrayList;
    }
}
