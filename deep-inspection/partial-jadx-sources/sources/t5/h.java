package t5;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class h extends g {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte[] f22772h;

    public h(byte[] bArr) {
        super(Arrays.copyOfRange(bArr, 0, 25));
        this.f22772h = bArr;
    }

    @Override // t5.g
    public final byte[] Z() {
        return this.f22772h;
    }
}
