package p7;

/* JADX INFO: loaded from: classes.dex */
public final class a extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final char f19728a;

    public a(char c3) {
        this.f19728a = c3;
    }

    @Override // g.b
    public final boolean n(char c3) {
        return c3 == this.f19728a;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("CharMatcher.is('");
        char[] cArr = {'\\', 'u', 0, 0, 0, 0};
        char c3 = this.f19728a;
        for (int i6 = 0; i6 < 4; i6++) {
            cArr[5 - i6] = "0123456789ABCDEF".charAt(c3 & 15);
            c3 = (char) (c3 >> 4);
        }
        sb2.append(String.copyValueOf(cArr));
        sb2.append("')");
        return sb2.toString();
    }
}
