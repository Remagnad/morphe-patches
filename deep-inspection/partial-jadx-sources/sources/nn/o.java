package nn;

import com.honeyspace.common.constants.ParserConstants;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes2.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String[] f18437a;

    public o(c4.c cVar) {
        ArrayList arrayList = cVar.f3982a;
        this.f18437a = (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public static void a(String str) {
        if (str.isEmpty()) {
            throw new IllegalArgumentException("name is empty");
        }
        int length = str.length();
        for (int i6 = 0; i6 < length; i6++) {
            char cCharAt = str.charAt(i6);
            if (cCharAt <= ' ' || cCharAt >= 127) {
                throw new IllegalArgumentException(on.c.k("Unexpected char %#04x at %d in header name: %s", Integer.valueOf(cCharAt), Integer.valueOf(i6), str));
            }
        }
    }

    public static void b(String str, String str2) {
        if (str == null) {
            throw new NullPointerException(android.support.v4.media.e.r("value for name ", str2, " == null"));
        }
        int length = str.length();
        for (int i6 = 0; i6 < length; i6++) {
            char cCharAt = str.charAt(i6);
            if ((cCharAt <= 31 && cCharAt != '\t') || cCharAt >= 127) {
                throw new IllegalArgumentException(on.c.k("Unexpected char %#04x at %d in %s value: %s", Integer.valueOf(cCharAt), Integer.valueOf(i6), str2, str));
            }
        }
    }

    public final String c(String str) {
        String[] strArr = this.f18437a;
        int length = strArr.length;
        do {
            length -= 2;
            if (length < 0) {
                return null;
            }
        } while (!str.equalsIgnoreCase(strArr[length]));
        return strArr[length + 1];
    }

    public final String d(int i6) {
        return this.f18437a[i6 * 2];
    }

    public final c4.c e() {
        c4.c cVar = new c4.c(2);
        Collections.addAll(cVar.f3982a, this.f18437a);
        return cVar;
    }

    public final boolean equals(Object obj) {
        return (obj instanceof o) && Arrays.equals(((o) obj).f18437a, this.f18437a);
    }

    public final String f(int i6) {
        return this.f18437a[(i6 * 2) + 1];
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f18437a);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        int length = this.f18437a.length / 2;
        for (int i6 = 0; i6 < length; i6++) {
            sb2.append(d(i6));
            sb2.append(": ");
            sb2.append(f(i6));
            sb2.append(ParserConstants.NEW_LINE);
        }
        return sb2.toString();
    }
}
