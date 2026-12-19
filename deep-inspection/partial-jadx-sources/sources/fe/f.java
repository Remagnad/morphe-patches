package fe;

import f3.d0;
import f3.m;
import java.util.concurrent.Callable;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f11180a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ee.c f11181b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ g f11182c;

    public /* synthetic */ f(g gVar, ee.c cVar, int i6) {
        this.f11180a = i6;
        this.f11182c = gVar;
        this.f11181b = cVar;
    }

    public final n a() {
        n nVar = n.f17980a;
        int i6 = this.f11180a;
        ee.c cVar = this.f11181b;
        g gVar = this.f11182c;
        switch (i6) {
            case 0:
                ((d0) gVar.f11185h).c();
                try {
                    ((m) gVar.f11186i).k(cVar);
                    ((d0) gVar.f11185h).p();
                    return nVar;
                } finally {
                    ((d0) gVar.f11185h).l();
                }
            default:
                ((d0) gVar.f11185h).c();
                try {
                    ((m) gVar.f11187j).j(cVar);
                    ((d0) gVar.f11185h).p();
                    return nVar;
                } finally {
                    ((d0) gVar.f11185h).l();
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        int i6 = this.f11180a;
        n nVar = n.f17980a;
        switch (i6) {
            case 0:
                a();
                break;
            default:
                a();
                break;
        }
        return nVar;
    }
}
