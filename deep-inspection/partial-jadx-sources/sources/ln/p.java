package ln;

/* JADX INFO: loaded from: classes2.dex */
public enum p {
    OBJ('{', '}'),
    LIST('[', ']'),
    MAP('{', '}'),
    POLY_OBJ('[', ']');


    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte f17374e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final byte f17375h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final char f17376i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final char f17377j;

    p(char c3, char c7) {
        this.f17376i = c3;
        this.f17377j = c7;
        this.f17374e = c3 < '~' ? b.f17319b[c3] : (byte) 0;
        this.f17375h = c7 < '~' ? b.f17319b[c7] : (byte) 0;
    }
}
