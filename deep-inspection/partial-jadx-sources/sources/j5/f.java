package j5;

import java.io.Serializable;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f14814e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f14815h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f14816i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14817j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient Object f14818k;

    public f(Object obj, long j10, long j11, int i6, int i10) {
        this.f14818k = obj;
        this.f14814e = j10;
        this.f14815h = j11;
        this.f14816i = i6;
        this.f14817j = i10;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || !(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        Object obj2 = fVar.f14818k;
        Object obj3 = this.f14818k;
        if (obj3 == null) {
            if (obj2 != null) {
                return false;
            }
        } else if (!obj3.equals(obj2)) {
            return false;
        }
        return this.f14816i == fVar.f14816i && this.f14817j == fVar.f14817j && this.f14815h == fVar.f14815h && this.f14814e == fVar.f14814e;
    }

    public final int hashCode() {
        Object obj = this.f14818k;
        return ((((obj == null ? 1 : obj.hashCode()) ^ this.f14816i) + this.f14817j) ^ ((int) this.f14815h)) + ((int) this.f14814e);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00c1  */
    public final String toString() {
        int length;
        int length2;
        StringBuilder sb2 = new StringBuilder(80);
        sb2.append("[Source: ");
        Object obj = this.f14818k;
        if (obj == null) {
            sb2.append("UNKNOWN");
        } else {
            Class<?> cls = obj instanceof Class ? (Class) obj : obj.getClass();
            String name = cls.getName();
            if (name.startsWith("java.")) {
                name = cls.getSimpleName();
            } else if (obj instanceof byte[]) {
                name = "byte[]";
            } else if (obj instanceof char[]) {
                name = "char[]";
            }
            sb2.append('(');
            sb2.append(name);
            sb2.append(')');
            int length3 = 0;
            String str = " chars";
            if (obj instanceof CharSequence) {
                CharSequence charSequence = (CharSequence) obj;
                length = charSequence.length();
                String string = charSequence.subSequence(0, Math.min(length, 500)).toString();
                sb2.append('\"');
                sb2.append(string);
                sb2.append('\"');
                length2 = string.length();
            } else {
                if (obj instanceof char[]) {
                    char[] cArr = (char[]) obj;
                    length = cArr.length;
                    String str2 = new String(cArr, 0, Math.min(length, 500));
                    sb2.append('\"');
                    sb2.append(str2);
                    sb2.append('\"');
                    length2 = str2.length();
                } else if (obj instanceof byte[]) {
                    byte[] bArr = (byte[]) obj;
                    int iMin = Math.min(bArr.length, 500);
                    String str3 = new String(bArr, 0, iMin, Charset.forName("UTF-8"));
                    sb2.append('\"');
                    sb2.append(str3);
                    sb2.append('\"');
                    length3 = bArr.length - iMin;
                    str = " bytes";
                }
                if (length3 > 0) {
                    sb2.append("[truncated ");
                    sb2.append(length3);
                    sb2.append(str);
                    sb2.append(']');
                }
            }
            length3 = length - length2;
            if (length3 > 0) {
                sb2.append("[truncated ");
                sb2.append(length3);
                sb2.append(str);
                sb2.append(']');
            }
        }
        sb2.append("; line: ");
        sb2.append(this.f14816i);
        sb2.append(", column: ");
        sb2.append(this.f14817j);
        sb2.append(']');
        return sb2.toString();
    }
}
