package o5;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f18575a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f18576b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f18577c;

    public c(String str, c cVar) {
        this.f18575a = str;
        this.f18576b = cVar;
        this.f18577c = cVar != null ? 1 + cVar.f18577c : 1;
    }
}
