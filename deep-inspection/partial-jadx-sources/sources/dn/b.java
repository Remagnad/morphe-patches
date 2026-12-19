package dn;

import androidx.appcompat.widget.b3;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9101e = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f9102h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9103i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public an.c f9104j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f9105k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ c f9106l;

    public b(c cVar) {
        this.f9106l = cVar;
        int i6 = cVar.f9108b;
        int length = cVar.f9107a.length();
        if (length < 0) {
            throw new IllegalArgumentException(b3.d("Cannot coerce value to an empty range: maximum ", length, " is less than minimum 0."));
        }
        if (i6 < 0) {
            i6 = 0;
        } else if (i6 > length) {
            i6 = length;
        }
        this.f9102h = i6;
        this.f9103i = i6;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0022 A[ADDED_TO_REGION, REMOVE] */
    /* JADX WARN: Code duplicated, block: B:17:0x0075  */
    /* JADX WARN: Code duplicated, block: B:9:0x001a  */
    public final void a() {
        mm.f fVar;
        int i6 = this.f9103i;
        if (i6 < 0) {
            this.f9101e = 0;
            this.f9104j = null;
            return;
        }
        c cVar = this.f9106l;
        int i10 = cVar.f9109c;
        if (i10 > 0) {
            int i11 = this.f9105k + 1;
            this.f9105k = i11;
            if (i11 >= i10) {
                this.f9104j = new an.c(this.f9102h, n.n0(cVar.f9107a));
                this.f9103i = -1;
            } else if (i6 > cVar.f9107a.length() && (fVar = (mm.f) cVar.f9110d.invoke(cVar.f9107a, Integer.valueOf(this.f9103i))) != null) {
                int iIntValue = ((Number) fVar.f17966e).intValue();
                int iIntValue2 = ((Number) fVar.f17967h).intValue();
                this.f9104j = k9.c.X0(this.f9102h, iIntValue);
                int i12 = iIntValue + iIntValue2;
                this.f9102h = i12;
                this.f9103i = i12 + (iIntValue2 == 0 ? 1 : 0);
            } else {
                this.f9104j = new an.c(this.f9102h, n.n0(cVar.f9107a));
                this.f9103i = -1;
            }
        } else if (i6 > cVar.f9107a.length()) {
            this.f9104j = new an.c(this.f9102h, n.n0(cVar.f9107a));
            this.f9103i = -1;
        } else {
            int iIntValue3 = ((Number) fVar.f17966e).intValue();
            int iIntValue4 = ((Number) fVar.f17967h).intValue();
            this.f9104j = k9.c.X0(this.f9102h, iIntValue3);
            int i13 = iIntValue3 + iIntValue4;
            this.f9102h = i13;
            this.f9103i = i13 + (iIntValue4 == 0 ? 1 : 0);
        }
        this.f9101e = 1;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        if (this.f9101e == -1) {
            a();
        }
        return this.f9101e == 1;
    }

    @Override // java.util.Iterator
    public final Object next() {
        if (this.f9101e == -1) {
            a();
        }
        if (this.f9101e == 0) {
            throw new NoSuchElementException();
        }
        an.c cVar = this.f9104j;
        gi.k.k(cVar, "null cannot be cast to non-null type kotlin.ranges.IntRange");
        this.f9104j = null;
        this.f9101e = -1;
        return cVar;
    }

    @Override // java.util.Iterator
    public final void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }
}
