package f8;

import android.util.Log;
import android.util.SparseIntArray;
import com.android.systemui.flags.FlagManager;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import d8.e;
import d8.f;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class b extends c {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ int f10427n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f10428o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(int i6) {
        super(0);
        this.f10427n = i6;
        if (i6 != 1) {
            this.f10428o = "ChineseHKProcessor";
        } else {
            super(0);
            this.f10428o = "ChineseTWProcessor";
        }
    }

    public static void i(StringBuilder sb2, StringBuilder sb3, StringBuilder sb4, StringBuilder sb5, String str) {
        sb2.insert(0, e.b(str));
        sb3.insert(0, e.a(str.charAt(0)));
        sb4.insert(0, str);
        sb5.insert(0, str.charAt(0));
    }

    public static void j(StringBuilder sb2, StringBuilder sb3, StringBuilder sb4, StringBuilder sb5, int i6, String str) {
        if (i6 == 0) {
            sb2.insert(0, e.b(str));
            sb4.insert(0, str);
        } else {
            SparseIntArray sparseIntArray = e.f8385a;
            sb2.insert(0, e.a(str.charAt(0)));
            sb4.insert(0, str.charAt(0));
        }
        sb3.insert(0, e.a(str.charAt(0)));
        sb5.insert(0, str.charAt(0));
    }

    @Override // f8.c, f8.a, f8.d
    public final Iterator a(String str) {
        int i6;
        boolean z2;
        int i10;
        StringBuilder sb2;
        int i11 = this.f10427n;
        String str2 = this.f10428o;
        switch (i11) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                HashSet hashSet = new HashSet();
                int length = str.length();
                i6 = length <= 30 ? length : 30;
                d8.d dVar = (d8.d) d8.d.f8383z.getValue();
                String strSubstring = str.substring(0, i6);
                k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                ArrayList arrayListQ = dVar.q(strSubstring);
                if (arrayListQ == null) {
                    return null;
                }
                int size = arrayListQ.size();
                StringBuilder sb3 = new StringBuilder();
                StringBuilder sb4 = new StringBuilder();
                StringBuilder sb5 = new StringBuilder();
                StringBuilder sb6 = new StringBuilder();
                StringBuilder sb7 = new StringBuilder();
                int i12 = size - 1;
                for (int i13 = -1; i13 < i12; i13 = -1) {
                    Object obj = arrayListQ.get(i12);
                    k.l(obj, "tokens[tokenIndex]");
                    f fVar = (f) obj;
                    String str3 = "findStrokeName() : token.source = " + fVar.f8388b + ", token.target = " + fVar.f8389c + ", token.type = " + fVar.f8387a;
                    k.m(str2, "TAG");
                    k.m(str3, OdmProviderContract.WorkHistory.COLUMN_LOG);
                    Log.i(str2, str3);
                    int i14 = fVar.f8387a;
                    if (3 == i14) {
                        StringBuilder sb8 = sb6;
                        j(sb3, sb4, sb8, sb7, i12, fVar.f8389c);
                        sb2 = sb8;
                    } else {
                        StringBuilder sb9 = sb6;
                        if (1 == i14) {
                            sb2 = sb9;
                            c.e(sb3, sb5, sb2);
                        } else {
                            sb2 = sb9;
                        }
                        j(sb3, sb4, sb2, sb7, i12, fVar.f8388b);
                    }
                    sb5.insert(0, fVar.f8388b);
                    hashSet.add(sb5.toString());
                    hashSet.add(sb4.toString());
                    hashSet.add(sb7.toString());
                    if (i12 == 0) {
                        hashSet.add(sb3.toString());
                        hashSet.add(sb2.toString());
                    }
                    i12--;
                    sb6 = sb2;
                }
                return hashSet.iterator();
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                HashSet hashSet2 = new HashSet();
                int length2 = str.length();
                i6 = length2 <= 30 ? length2 : 30;
                d8.a aVarB = d8.a.f8368y.b();
                String strSubstring2 = str.substring(0, i6);
                k.l(strSubstring2, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                ArrayList arrayListQ2 = aVarB.q(strSubstring2);
                if (arrayListQ2 == null) {
                    return null;
                }
                int size2 = arrayListQ2.size();
                StringBuilder sb10 = new StringBuilder();
                StringBuilder sb11 = new StringBuilder();
                StringBuilder sb12 = new StringBuilder();
                StringBuilder sb13 = new StringBuilder();
                StringBuilder sb14 = new StringBuilder();
                int i15 = size2 - 1;
                while (-1 < i15) {
                    Object obj2 = arrayListQ2.get(i15);
                    k.l(obj2, "tokens[i]");
                    f fVar2 = (f) obj2;
                    String str4 = "TraditionalChineseTW : token.source = " + fVar2.f8388b + ", token.target = " + fVar2.f8389c + ", token.type = " + fVar2.f8387a;
                    k.m(str2, "TAG");
                    k.m(str4, OdmProviderContract.WorkHistory.COLUMN_LOG);
                    Log.i(str2, str4);
                    int i16 = fVar2.f8387a;
                    String str5 = str2;
                    String str6 = fVar2.f8388b;
                    if (2 == i16) {
                        i(sb10, sb11, sb13, sb14, fVar2.f8389c);
                        i10 = 0;
                        z2 = true;
                    } else {
                        z2 = true;
                        if (1 == i16) {
                            c.e(sb10, sb12, sb13);
                            i(sb10, sb11, sb13, sb14, str6);
                        } else {
                            i(sb10, sb11, sb13, sb14, str6);
                        }
                        i10 = 0;
                    }
                    sb12.insert(i10, str6);
                    hashSet2.add(sb12.toString());
                    hashSet2.add(sb10.toString());
                    hashSet2.add(sb13.toString());
                    if (!k.d(sb11.toString(), sb10.toString())) {
                        hashSet2.add(sb11.toString());
                        hashSet2.add(sb14.toString());
                    }
                    i15--;
                    str2 = str5;
                }
                return hashSet2.iterator();
        }
    }

    @Override // f8.c, f8.a, f8.d
    public final String b(String str) {
        f fVar;
        String strValueOf;
        int i6 = this.f10427n;
        String str2 = this.f10428o;
        String strSubstring = "";
        switch (i6) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                String strG = c.g(str);
                if (strG != null) {
                    ArrayList arrayListQ = ((d8.d) d8.d.f8383z.getValue()).q(strG);
                    if (arrayListQ != null) {
                        Iterator it = arrayListQ.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                f fVar2 = (f) it.next();
                                if (3 == fVar2.f8387a) {
                                    strValueOf = String.valueOf(fVar2.f8389c.length());
                                    String str3 = "getHanziToStrokeString() result: " + strValueOf + ", name: = " + str;
                                    k.m(str2, "TAG");
                                    k.m(str3, OdmProviderContract.WorkHistory.COLUMN_LOG);
                                    Log.i(str2, str3);
                                } else {
                                    strSubstring = super.b(str);
                                }
                            } else {
                                strValueOf = strSubstring;
                            }
                        }
                    } else {
                        strValueOf = strSubstring;
                    }
                    if (strValueOf != null) {
                        return strValueOf;
                    }
                }
                return super.b(str);
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                String strG2 = c.g(str);
                if (strG2 == null) {
                    return super.b(str);
                }
                ArrayList arrayListQ2 = d8.a.f8368y.b().q(strG2);
                StringBuilder sb2 = new StringBuilder();
                if (arrayListQ2 != null && (fVar = (f) m.H0(arrayListQ2)) != null) {
                    if (2 == fVar.f8387a) {
                        sb2.append(fVar.f8389c);
                    } else {
                        sb2.append(fVar.f8388b);
                    }
                    String string = sb2.toString();
                    k.l(string, "sb.toString()");
                    strSubstring = string.substring(0, 1);
                    k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                }
                String str4 = "getHanziToBPMFString(): Locale = " + Locale.getDefault() + ",key= " + strSubstring + ", name = " + str;
                k.m(str2, "TAG");
                k.m(str4, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str2, str4);
                return strSubstring;
        }
    }

    @Override // f8.c, f8.a, f8.d
    public final String c(String str) {
        String strSubstring;
        switch (this.f10427n) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                if (!n.s0(str)) {
                    strSubstring = str.substring(0, 1);
                    k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                } else {
                    strSubstring = str;
                }
                ArrayList<f> arrayListQ = ((d8.d) d8.d.f8383z.getValue()).q(strSubstring);
                if (arrayListQ == null) {
                    return super.c(str);
                }
                StringBuilder sb2 = new StringBuilder();
                for (f fVar : arrayListQ) {
                    if (3 != fVar.f8387a) {
                        return super.c(str);
                    }
                    sb2.append(str);
                    sb2.append(' ');
                    sb2.appendCodePoint(164);
                    sb2.append(fVar.f8388b);
                    sb2.append(fVar.f8389c);
                }
                String string = sb2.toString();
                k.l(string, "sb.toString()");
                return string;
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                ArrayList arrayListQ2 = d8.a.f8368y.b().q(str);
                if (arrayListQ2 == null || arrayListQ2.size() <= 0) {
                    return super.c(str);
                }
                StringBuilder sb3 = new StringBuilder();
                Iterator it = arrayListQ2.iterator();
                while (it.hasNext()) {
                    c.f(sb3, null, (f) it.next());
                }
                String string2 = sb3.toString();
                k.l(string2, "sb.toString()");
                return string2;
        }
    }
}
