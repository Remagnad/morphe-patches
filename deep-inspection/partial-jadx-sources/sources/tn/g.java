package tn;

import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final xn.i f23382a = xn.i.d("PRI * HTTP/2.0\r\n\r\nSM\r\n\r\n");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f23383b = {"DATA", "HEADERS", "PRIORITY", "RST_STREAM", "SETTINGS", "PUSH_PROMISE", "PING", "GOAWAY", "WINDOW_UPDATE", "CONTINUATION"};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String[] f23384c = new String[64];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String[] f23385d = new String[256];

    static {
        int i6 = 0;
        int i10 = 0;
        while (true) {
            String[] strArr = f23385d;
            if (i10 >= strArr.length) {
                break;
            }
            strArr[i10] = on.c.k("%8s", Integer.toBinaryString(i10)).replace(' ', '0');
            i10++;
        }
        String[] strArr2 = f23384c;
        strArr2[0] = "";
        strArr2[1] = "END_STREAM";
        int[] iArr = {1};
        strArr2[8] = "PADDED";
        strArr2[1 | 8] = com.honeyspace.ui.common.parser.a.m(new StringBuilder(), strArr2[1], "|PADDED");
        strArr2[4] = "END_HEADERS";
        strArr2[32] = "PRIORITY";
        strArr2[36] = "END_HEADERS|PRIORITY";
        int[] iArr2 = {4, 32, 36};
        for (int i11 = 0; i11 < 3; i11++) {
            int i12 = iArr2[i11];
            int i13 = iArr[0];
            String[] strArr3 = f23384c;
            int i14 = i13 | i12;
            strArr3[i14] = strArr3[i13] + '|' + strArr3[i12];
            StringBuilder sb2 = new StringBuilder();
            sb2.append(strArr3[i13]);
            sb2.append('|');
            strArr3[i14 | 8] = com.honeyspace.ui.common.parser.a.m(sb2, strArr3[i12], "|PADDED");
        }
        while (true) {
            String[] strArr4 = f23384c;
            if (i6 >= strArr4.length) {
                return;
            }
            if (strArr4[i6] == null) {
                strArr4[i6] = f23385d[i6];
            }
            i6++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0065  */
    public static String a(boolean z2, int i6, int i10, byte b3, byte b10) {
        String strReplace;
        String[] strArr = f23383b;
        String strK = b3 < strArr.length ? strArr[b3] : on.c.k("0x%02x", Byte.valueOf(b3));
        if (b10 == 0) {
            strReplace = "";
        } else {
            String[] strArr2 = f23385d;
            if (b3 == 2 || b3 == 3) {
                strReplace = strArr2[b10];
            } else if (b3 == 4 || b3 == 6) {
                strReplace = b10 == 1 ? "ACK" : strArr2[b10];
            } else if (b3 == 7 || b3 == 8) {
                strReplace = strArr2[b10];
            } else {
                String[] strArr3 = f23384c;
                String str = b10 < strArr3.length ? strArr3[b10] : strArr2[b10];
                if (b3 != 5 || (b10 & 4) == 0) {
                    strReplace = (b3 != 0 || (b10 & 32) == 0) ? str : str.replace("PRIORITY", "COMPRESSED");
                } else {
                    strReplace = str.replace("HEADERS", "PUSH_PROMISE");
                }
            }
        }
        Object[] objArr = new Object[5];
        objArr[0] = z2 ? "<<" : ">>";
        objArr[1] = Integer.valueOf(i6);
        objArr[2] = Integer.valueOf(i10);
        objArr[3] = strK;
        objArr[4] = strReplace;
        return on.c.k("%s 0x%08x %5d %-13s %s", objArr);
    }

    public static void b(String str, Object... objArr) {
        throw new IOException(on.c.k(str, objArr));
    }
}
