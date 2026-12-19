package w0;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final byte[] f24598e = new byte[1792];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CharSequence f24599a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24600b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f24601c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public char f24602d;

    static {
        for (int i6 = 0; i6 < 1792; i6++) {
            f24598e[i6] = Character.getDirectionality(i6);
        }
    }

    public b(CharSequence charSequence) {
        this.f24599a = charSequence;
        this.f24600b = charSequence.length();
    }

    public final byte a() {
        int i6 = this.f24601c - 1;
        CharSequence charSequence = this.f24599a;
        char cCharAt = charSequence.charAt(i6);
        this.f24602d = cCharAt;
        if (Character.isLowSurrogate(cCharAt)) {
            int iCodePointBefore = Character.codePointBefore(charSequence, this.f24601c);
            this.f24601c -= Character.charCount(iCodePointBefore);
            return Character.getDirectionality(iCodePointBefore);
        }
        this.f24601c--;
        char c3 = this.f24602d;
        return c3 < 1792 ? f24598e[c3] : Character.getDirectionality(c3);
    }
}
