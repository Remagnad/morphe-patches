package z1;

/* JADX INFO: loaded from: classes.dex */
public final class b implements a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f26207e;

    public b(c cVar) {
        this.f26207e = cVar;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        return this.f26207e.compare(obj2, obj);
    }
}
