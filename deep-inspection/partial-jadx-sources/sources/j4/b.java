package j4;

/* JADX INFO: loaded from: classes.dex */
public enum b {
    JSON(".json"),
    ZIP(".zip");


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f14776e;

    b(String str) {
        this.f14776e = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f14776e;
    }
}
