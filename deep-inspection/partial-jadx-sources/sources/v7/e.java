package v7;

/* JADX INFO: loaded from: classes.dex */
public final class e extends g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f24237e;

    static {
        new e("");
    }

    public e(String str) {
        if (str == null) {
            throw new NullPointerException("string == null");
        }
        this.f24237e = str.intern();
        int length = str.length();
        byte[] bArr = new byte[length * 3];
        int i6 = 0;
        for (int i10 = 0; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            if (cCharAt != 0 && cCharAt < 128) {
                bArr[i6] = (byte) cCharAt;
                i6++;
            } else if (cCharAt < 2048) {
                bArr[i6] = (byte) (((cCharAt >> 6) & 31) | 192);
                bArr[i6 + 1] = (byte) ((cCharAt & '?') | 128);
                i6 += 2;
            } else {
                bArr[i6] = (byte) (((cCharAt >> '\f') & 15) | 224);
                bArr[i6 + 1] = (byte) (((cCharAt >> 6) & 63) | 128);
                bArr[i6 + 2] = (byte) ((cCharAt & '?') | 128);
                i6 += 3;
            }
        }
        byte[] bArr2 = new byte[i6];
        System.arraycopy(bArr, 0, bArr2, 0, i6);
        int length2 = bArr2.length;
        if (length2 < 0) {
            throw new IllegalArgumentException("end < start");
        }
        if (length2 > bArr2.length) {
            throw new IllegalArgumentException("end > bytes.length");
        }
    }

    @Override // x7.c
    public final String a() {
        String str = this.f24237e;
        int length = str.length();
        StringBuilder sb2 = new StringBuilder((length * 3) / 2);
        int i6 = 0;
        while (i6 < length) {
            char cCharAt = str.charAt(i6);
            if (cCharAt >= ' ' && cCharAt < 127) {
                if (cCharAt == '\'' || cCharAt == '\"' || cCharAt == '\\') {
                    sb2.append('\\');
                }
                sb2.append(cCharAt);
            } else if (cCharAt > 127) {
                sb2.append("\\u");
                sb2.append(Character.forDigit(cCharAt >> '\f', 16));
                sb2.append(Character.forDigit((cCharAt >> '\b') & 15, 16));
                sb2.append(Character.forDigit((cCharAt >> 4) & 15, 16));
                sb2.append(Character.forDigit(cCharAt & 15, 16));
            } else if (cCharAt == '\t') {
                sb2.append("\\t");
            } else if (cCharAt == '\n') {
                sb2.append("\\n");
            } else if (cCharAt != '\r') {
                char cCharAt2 = i6 < length + (-1) ? str.charAt(i6 + 1) : (char) 0;
                boolean z2 = cCharAt2 >= '0' && cCharAt2 <= '7';
                sb2.append('\\');
                for (int i10 = 6; i10 >= 0; i10 -= 3) {
                    char c3 = (char) (((cCharAt >> i10) & 7) + 48);
                    if (c3 != '0' || z2) {
                        sb2.append(c3);
                        z2 = true;
                    }
                }
                if (!z2) {
                    sb2.append('0');
                }
            } else {
                sb2.append("\\r");
            }
            i6++;
        }
        return sb2.toString();
    }

    @Override // v7.a
    public final int c(a aVar) {
        return this.f24237e.compareTo(((e) aVar).f24237e);
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof e)) {
            return false;
        }
        return this.f24237e.equals(((e) obj).f24237e);
    }

    public final int hashCode() {
        return this.f24237e.hashCode();
    }

    public final String toString() {
        return "string{\"" + a() + "\"}";
    }
}
