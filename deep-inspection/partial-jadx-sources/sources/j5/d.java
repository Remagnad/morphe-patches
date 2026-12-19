package j5;

/* JADX INFO: loaded from: classes.dex */
public enum d {
    AUTO_CLOSE_TARGET(true),
    AUTO_CLOSE_JSON_CONTENT(true),
    FLUSH_PASSED_TO_STREAM(true),
    QUOTE_FIELD_NAMES(true),
    QUOTE_NON_NUMERIC_NUMBERS(true),
    ESCAPE_NON_ASCII(false),
    WRITE_NUMBERS_AS_STRINGS(false),
    WRITE_BIGDECIMAL_AS_PLAIN(false),
    STRICT_DUPLICATE_DETECTION(false),
    /* JADX INFO: Fake field, exist only in values array */
    IGNORE_UNKNOWN(false);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f14811e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f14812h = 1 << ordinal();

    d(boolean z2) {
        this.f14811e = z2;
    }

    public final boolean a(int i6) {
        return (this.f14812h & i6) != 0;
    }
}
