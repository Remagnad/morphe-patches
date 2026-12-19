package ln;

import com.honeyspace.common.constants.ParserConstants;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f17368a;

    static {
        String[] strArr = new String[128];
        for (int i6 = 0; i6 <= 31; i6++) {
            strArr[i6] = "\\u" + c(i6 >> 12) + c(i6 >> 8) + c(i6 >> 4) + c(i6);
        }
        strArr[34] = "\\\"";
        strArr[92] = "\\\\";
        strArr[9] = "\\t";
        strArr[8] = "\\b";
        strArr[10] = "\\n";
        strArr[13] = "\\r";
        strArr[12] = "\\f";
        f17368a = strArr;
    }

    public static final void a(StringBuilder sb2, String str) {
        String str2;
        gi.k.m(sb2, "$this$printQuoted");
        gi.k.m(str, "value");
        sb2.append('\"');
        int length = str.length();
        int i6 = 0;
        for (int i10 = 0; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            String[] strArr = f17368a;
            if (cCharAt < strArr.length && (str2 = strArr[cCharAt]) != null) {
                sb2.append((CharSequence) str, i6, i10);
                sb2.append(str2);
                i6 = i10 + 1;
            }
        }
        sb2.append((CharSequence) str, i6, length);
        sb2.append('\"');
    }

    public static final Boolean b(String str) {
        gi.k.m(str, "$this$toBooleanStrictOrNull");
        if (dn.n.k0(str, ParserConstants.VALUE_TRUE, true)) {
            return Boolean.TRUE;
        }
        if (dn.n.k0(str, "false", true)) {
            return Boolean.FALSE;
        }
        return null;
    }

    public static final char c(int i6) {
        int i10 = i6 & 15;
        return (char) (i10 < 10 ? i10 + 48 : (i10 - 10) + 97);
    }
}
