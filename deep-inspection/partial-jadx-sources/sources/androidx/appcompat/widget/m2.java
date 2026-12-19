package androidx.appcompat.widget;

/* JADX INFO: loaded from: classes.dex */
public final class m2 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1164e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SearchView f1165h;

    public /* synthetic */ m2(SearchView searchView, int i6) {
        this.f1164e = i6;
        this.f1165h = searchView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f1164e;
        SearchView searchView = this.f1165h;
        switch (i6) {
            case 0:
                searchView.w();
                break;
            default:
                d1.b bVar = searchView.V;
                if (bVar instanceof c4) {
                    bVar.b(null);
                }
                break;
        }
    }
}
