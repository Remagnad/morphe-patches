package fm;

/* JADX INFO: loaded from: classes2.dex */
public enum k {
    /* JADX INFO: Fake field, exist only in values array */
    QUERY_HINT_RESULTS("query_hint"),
    /* JADX INFO: Fake field, exist only in values array */
    AUTOSUGGEST_RESULTS("autosuggest"),
    UNSPECIFIED("unspecified");


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f11299e;

    k(String str) {
        this.f11299e = str;
    }

    @Override // java.lang.Enum
    public final String toString() {
        return this.f11299e;
    }
}
