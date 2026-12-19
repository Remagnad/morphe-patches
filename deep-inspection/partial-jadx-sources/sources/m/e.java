package m;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class e implements Iterator, f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f17387e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f17388h;

    public e(c cVar, c cVar2) {
        this.f17387e = cVar2;
        this.f17388h = cVar;
    }

    @Override // m.f
    public final void a(c cVar) {
        c cVar2;
        if (this.f17387e == cVar && cVar == this.f17388h) {
            this.f17388h = null;
            this.f17387e = null;
        }
        c cVar3 = this.f17387e;
        if (cVar3 == cVar) {
            switch (((b) this).f17379i) {
                case 0:
                    cVar2 = cVar3.f17383j;
                    break;
                default:
                    cVar2 = cVar3.f17382i;
                    break;
            }
            this.f17387e = cVar2;
        }
        if (this.f17388h == cVar) {
            this.f17388h = b();
        }
    }

    public final c b() {
        c cVar = this.f17388h;
        c cVar2 = this.f17387e;
        if (cVar == cVar2 || cVar2 == null) {
            return null;
        }
        switch (((b) this).f17379i) {
            case 0:
                return cVar.f17382i;
            default:
                return cVar.f17383j;
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f17388h != null;
    }

    @Override // java.util.Iterator
    public final Object next() {
        c cVar = this.f17388h;
        this.f17388h = b();
        return cVar;
    }
}
