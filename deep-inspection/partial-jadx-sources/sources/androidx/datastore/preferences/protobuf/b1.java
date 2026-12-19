package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class b1 implements r0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f1732a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f1733b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object[] f1734c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1735d;

    public b1(z zVar, String str, Object[] objArr) {
        this.f1732a = zVar;
        this.f1733b = str;
        this.f1734c = objArr;
        char cCharAt = str.charAt(0);
        if (cCharAt < 55296) {
            this.f1735d = cCharAt;
            return;
        }
        int i6 = cCharAt & 8191;
        int i10 = 1;
        int i11 = 13;
        while (true) {
            int i12 = i10 + 1;
            char cCharAt2 = str.charAt(i10);
            if (cCharAt2 < 55296) {
                this.f1735d = i6 | (cCharAt2 << i11);
                return;
            } else {
                i6 |= (cCharAt2 & 8191) << i11;
                i11 += 13;
                i10 = i12;
            }
        }
    }

    public final b a() {
        return this.f1732a;
    }

    public final Object[] b() {
        return this.f1734c;
    }

    public final String c() {
        return this.f1733b;
    }

    public final int d() {
        return (this.f1735d & 1) == 1 ? 1 : 2;
    }
}
