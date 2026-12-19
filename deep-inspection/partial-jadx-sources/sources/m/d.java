package m;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Iterator, f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f17384e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f17385h = true;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f17386i;

    public d(g gVar) {
        this.f17386i = gVar;
    }

    @Override // m.f
    public final void a(c cVar) {
        c cVar2 = this.f17384e;
        if (cVar == cVar2) {
            c cVar3 = cVar2.f17383j;
            this.f17384e = cVar3;
            this.f17385h = cVar3 == null;
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (this.f17385h) {
            return this.f17386i.f17389e != null;
        }
        c cVar = this.f17384e;
        return (cVar == null || cVar.f17382i == null) ? false : true;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.f17385h) {
            this.f17385h = false;
            this.f17384e = this.f17386i.f17389e;
        } else {
            c cVar = this.f17384e;
            this.f17384e = cVar != null ? cVar.f17382i : null;
        }
        return this.f17384e;
    }
}
