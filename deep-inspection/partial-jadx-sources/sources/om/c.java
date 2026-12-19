package om;

import gi.k;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends e implements Iterator, vm.a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f19520j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(f fVar, int i6) {
        super(fVar);
        this.f19520j = i6;
        if (i6 == 1) {
            k.m(fVar, "map");
            super(fVar);
        } else if (i6 != 2) {
            k.m(fVar, "map");
        } else {
            k.m(fVar, "map");
            super(fVar);
        }
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i6 = this.f19520j;
        f fVar = this.f19523e;
        switch (i6) {
            case 0:
                int i10 = this.f19524h;
                if (i10 >= fVar.f19531l) {
                    throw new NoSuchElementException();
                }
                this.f19524h = i10 + 1;
                this.f19525i = i10;
                d dVar = new d(fVar, i10);
                a();
                return dVar;
            case 1:
                int i11 = this.f19524h;
                if (i11 >= fVar.f19531l) {
                    throw new NoSuchElementException();
                }
                this.f19524h = i11 + 1;
                this.f19525i = i11;
                Object obj = fVar.f19526e[i11];
                a();
                return obj;
            default:
                int i12 = this.f19524h;
                if (i12 >= fVar.f19531l) {
                    throw new NoSuchElementException();
                }
                this.f19524h = i12 + 1;
                this.f19525i = i12;
                Object[] objArr = fVar.f19527h;
                k.j(objArr);
                Object obj2 = objArr[this.f19525i];
                a();
                return obj2;
        }
    }
}
