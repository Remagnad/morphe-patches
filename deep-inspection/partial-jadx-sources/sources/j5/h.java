package j5;

/* JADX INFO: loaded from: classes.dex */
public enum h {
    AUTO_CLOSE_SOURCE(true),
    ALLOW_COMMENTS(false),
    ALLOW_YAML_COMMENTS(false),
    ALLOW_UNQUOTED_FIELD_NAMES(false),
    ALLOW_SINGLE_QUOTES(false),
    ALLOW_UNQUOTED_CONTROL_CHARS(false),
    ALLOW_BACKSLASH_ESCAPING_ANY_CHARACTER(false),
    ALLOW_NUMERIC_LEADING_ZEROS(false),
    ALLOW_NON_NUMERIC_NUMBERS(false),
    ALLOW_MISSING_VALUES(false),
    ALLOW_TRAILING_COMMA(false),
    STRICT_DUPLICATE_DETECTION(false),
    /* JADX INFO: Fake field, exist only in values array */
    IGNORE_UNDEFINED(false),
    INCLUDE_SOURCE_IN_LOCATION(true);


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f14833e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f14834h = 1 << ordinal();

    h(boolean z2) {
        this.f14833e = z2;
    }
}
