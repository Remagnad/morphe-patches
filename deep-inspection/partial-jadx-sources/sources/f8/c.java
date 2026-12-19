package f8;

import android.icu.text.AlphabeticIndex;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import d8.f;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Locale;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public class c extends a {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f10429l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f10430m;

    public c(int i6) {
        this.f10429l = i6;
        if (i6 != 1) {
            this.f10430m = "ChineseProcessor";
        } else {
            this.f10430m = "JapaneseProcessor";
        }
    }

    public static void e(StringBuilder sb2, StringBuilder sb3, StringBuilder sb4) {
        if (sb2.length() > 0) {
            sb2.insert(0, ' ');
            sb4.insert(0, ' ');
        }
        if (sb3.length() > 0) {
            sb3.insert(0, ' ');
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0039  */
    public static void f(StringBuilder sb2, f fVar, f fVar2) {
        boolean z2;
        boolean z3;
        if (!n.s0(sb2)) {
            sb2.append(' ');
        }
        if (fVar == null) {
            z2 = false;
        } else {
            if (2 == fVar.f8387a) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            sb2.append(fVar.f8389c);
            sb2.append(' ');
            sb2.append(fVar.f8388b);
            return;
        }
        if (fVar2 != null) {
            z3 = 2 == fVar2.f8387a;
        }
        if (z3) {
            sb2.append(fVar2.f8389c);
            sb2.append(' ');
            sb2.append(fVar2.f8388b);
        } else if (fVar != null) {
            sb2.append(fVar.f8388b);
        } else if (fVar2 != null) {
            sb2.append(fVar2.f8388b);
        }
    }

    public static String g(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        String string = n.K0(n.y0(str, String.valueOf((char) 160), " ")).toString();
        if (!(string.length() > 0)) {
            return null;
        }
        Character.UnicodeBlock unicodeBlockOf = Character.UnicodeBlock.of(str.charAt(0));
        k.l(unicodeBlockOf, "unicodeBlock");
        if (!h(unicodeBlockOf)) {
            return null;
        }
        String strSubstring = string.substring(0, 1);
        k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
        return strSubstring;
    }

    public static boolean h(Character.UnicodeBlock unicodeBlock) {
        return unicodeBlock == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS || unicodeBlock == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A || unicodeBlock == Character.UnicodeBlock.CJK_UNIFIED_IDEOGRAPHS_EXTENSION_B || unicodeBlock == Character.UnicodeBlock.CJK_SYMBOLS_AND_PUNCTUATION || unicodeBlock == Character.UnicodeBlock.CJK_RADICALS_SUPPLEMENT || unicodeBlock == Character.UnicodeBlock.CJK_COMPATIBILITY || unicodeBlock == Character.UnicodeBlock.CJK_COMPATIBILITY_FORMS || unicodeBlock == Character.UnicodeBlock.CJK_COMPATIBILITY_IDEOGRAPHS || unicodeBlock == Character.UnicodeBlock.CJK_COMPATIBILITY_IDEOGRAPHS_SUPPLEMENT;
    }

    @Override // f8.a, f8.d
    public Iterator a(String str) {
        switch (this.f10429l) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                HashSet hashSet = new HashSet();
                ArrayList arrayListB = ((d8.b) d8.b.f8371k.getValue()).b(str);
                int size = arrayListB.size();
                StringBuilder sb2 = new StringBuilder();
                StringBuilder sb3 = new StringBuilder();
                StringBuilder sb4 = new StringBuilder();
                for (int i6 = size - 1; -1 < i6; i6--) {
                    Object obj = arrayListB.get(i6);
                    k.l(obj, "tokens[i]");
                    f fVar = (f) obj;
                    String str2 = "getPinyinNameLookupKeys() token.source = " + fVar.f8388b + ", token.target = " + fVar.f8389c + ", token.type = " + fVar.f8387a;
                    String str3 = this.f10430m;
                    k.m(str3, "TAG");
                    k.m(str2, OdmProviderContract.WorkHistory.COLUMN_LOG);
                    Log.i(str3, str2);
                    int i10 = fVar.f8387a;
                    if (4 != i10) {
                        String str4 = fVar.f8388b;
                        if (2 == i10) {
                            sb2.insert(0, fVar.f8389c);
                            sb3.insert(0, n.J0(fVar.f8389c));
                        } else if (1 == i10) {
                            if (sb2.length() > 0) {
                                sb2.insert(0, ' ');
                            }
                            if (sb4.length() > 0) {
                                sb4.insert(0, ' ');
                            }
                            sb2.insert(0, str4);
                            sb3.insert(0, n.J0(str4));
                        }
                        sb4.insert(0, str4);
                        hashSet.add(sb4.toString());
                        hashSet.add(sb2.toString());
                        hashSet.add(sb3.toString());
                    }
                }
                Iterator it = hashSet.iterator();
                k.l(it, "keys.iterator()");
                return it;
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                return null;
        }
    }

    @Override // f8.a, f8.d
    public String b(String str) {
        String strB;
        String strSubstring;
        int i6 = this.f10429l;
        String str2 = this.f10430m;
        switch (i6) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                String string = n.K0(n.y0(str, String.valueOf((char) 160), " ")).toString();
                if (!n.s0(string)) {
                    Character.UnicodeBlock unicodeBlockOf = Character.UnicodeBlock.of(str.charAt(0));
                    k.l(unicodeBlockOf, "unicodeBlock");
                    if (h(unicodeBlockOf)) {
                        d8.b bVar = (d8.b) d8.b.f8371k.getValue();
                        String strSubstring2 = string.substring(0, 1);
                        k.l(strSubstring2, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                        ArrayList arrayListB = bVar.b(strSubstring2);
                        if (arrayListB.size() > 0) {
                            StringBuilder sb2 = new StringBuilder();
                            f fVar = (f) m.H0(arrayListB);
                            if (2 == fVar.f8387a) {
                                sb2.append(fVar.f8389c);
                            } else {
                                sb2.append(fVar.f8388b);
                            }
                            String string2 = sb2.toString();
                            k.l(string2, "sb.toString()");
                            strSubstring = string2.substring(0, 1);
                            k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                        } else {
                            strSubstring = string.substring(0, 1);
                            k.l(strSubstring, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                        }
                        String str3 = "getHanziToPinyin(): Locale= " + Locale.getDefault() + ", key = " + strSubstring + ", name = " + str;
                        k.m(str2, "TAG");
                        k.m(str3, OdmProviderContract.WorkHistory.COLUMN_LOG);
                        Log.i(str2, str3);
                        return strSubstring;
                    }
                }
                return super.b(str);
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                String string3 = n.K0(n.y0(str, String.valueOf((char) 160), " ")).toString();
                if (n.s0(string3)) {
                    return str;
                }
                AlphabeticIndex.ImmutableIndex immutableIndex = a.f10416d;
                if (immutableIndex == null) {
                    k.Z("mAlphabeticIndex");
                    throw null;
                }
                int bucketIndex = immutableIndex.getBucketIndex(string3);
                if (bucketIndex >= 0) {
                    AlphabeticIndex.ImmutableIndex immutableIndex2 = a.f10416d;
                    if (immutableIndex2 == null) {
                        k.Z("mAlphabeticIndex");
                        throw null;
                    }
                    strB = immutableIndex2.getBucket(bucketIndex).getLabel();
                    AlphabeticIndex.ImmutableIndex immutableIndex3 = a.f10416d;
                    if (immutableIndex3 == null) {
                        k.Z("mAlphabeticIndex");
                        throw null;
                    }
                    String label = immutableIndex3.getBucket(bucketIndex).getLabel();
                    if (label == null ? true : k.d(label, this.f10424a) ? true : k.d(label, this.f10425b)) {
                        strB = string3.substring(0, 1);
                        k.l(strB, "(this as java.lang.Strin…ing(startIndex, endIndex)");
                    } else if (k.d(label, this.f10426c)) {
                        strB = "他";
                    } else {
                        k.l(strB, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    }
                } else {
                    strB = super.b(str);
                }
                String str4 = "getConsistKey(): Locale = " + Locale.getDefault() + ", key = " + str + ", name = " + str;
                k.m(str2, "TAG");
                k.m(str4, OdmProviderContract.WorkHistory.COLUMN_LOG);
                Log.i(str2, str4);
                return strB;
        }
    }

    @Override // f8.a, f8.d
    public String c(String str) {
        switch (this.f10429l) {
            case 0:
                k.m(str, FlagManager.EXTRA_NAME);
                ArrayList arrayListB = ((d8.b) d8.b.f8371k.getValue()).b(str);
                if (arrayListB.size() <= 0) {
                    return str;
                }
                StringBuilder sb2 = new StringBuilder();
                Iterator it = arrayListB.iterator();
                while (it.hasNext()) {
                    f(sb2, (f) it.next(), null);
                }
                String string = sb2.toString();
                k.l(string, "sb.toString()");
                return string;
            default:
                k.m(str, FlagManager.EXTRA_NAME);
                return str;
        }
    }

    @Override // f8.a
    public final AlphabeticIndex d() {
        switch (this.f10429l) {
            case 1:
                AlphabeticIndex alphabeticIndex = new AlphabeticIndex(Locale.getDefault());
                alphabeticIndex.setInflowLabel("inflow_label");
                return alphabeticIndex;
            default:
                return super.d();
        }
    }
}
