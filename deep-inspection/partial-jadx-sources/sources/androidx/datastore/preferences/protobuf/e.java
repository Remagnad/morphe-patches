package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class e extends f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1757e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f1758h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f1759i;

    public e(h hVar) {
        this.f1759i = hVar;
        this.f1758h = hVar.size();
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f1757e < this.f1758h;
    }
}
