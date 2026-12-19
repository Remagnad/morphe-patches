package nm;

import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements Iterable, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18310e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f18311h;

    public /* synthetic */ i(int i6, Object obj) {
        this.f18310e = i6;
        this.f18311h = obj;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        int i6 = this.f18310e;
        Object obj = this.f18311h;
        switch (i6) {
            case 0:
                return zn.a.O((Object[]) obj);
            case 1:
                return new s((Iterator) ((um.a) obj).mo181invoke());
            case 2:
                return ((cn.j) obj).iterator();
            default:
                return new x0.f(this);
        }
    }

    public i(gf.a aVar) {
        this.f18310e = 1;
        this.f18311h = aVar;
    }
}
