package gh;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f12226a;

    public d(String str, String str2, long j10) {
        int length = 13 - (j10 + "").length();
        if (length > 0) {
            j10 = (long) (Math.pow(10.0d, length) * j10);
        }
        this.f12226a = j10;
    }
}
