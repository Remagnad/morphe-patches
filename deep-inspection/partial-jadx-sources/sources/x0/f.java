package x0;

import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import gi.k;
import java.util.Iterator;
import java.util.NoSuchElementException;
import nm.i;

/* JADX INFO: loaded from: classes.dex */
public class f implements Iterator, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25130e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25131h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f25132i;

    public /* synthetic */ f(int i6, Object obj) {
        this.f25130e = i6;
        this.f25132i = obj;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i6 = this.f25130e;
        Object obj = this.f25132i;
        switch (i6) {
            case 0:
                return this.f25131h < ((SparseArray) obj).size();
            case 1:
                return this.f25131h < ((ViewGroup) obj).getChildCount();
            case 2:
                return this.f25131h < ((nm.d) obj).s();
            case 3:
                return this.f25131h < ((Object[]) obj).length;
            default:
                return this.f25131h > 0;
        }
    }

    @Override // java.util.Iterator
    public final Object next() {
        int i6 = this.f25130e;
        Object obj = this.f25132i;
        switch (i6) {
            case 0:
                int i10 = this.f25131h;
                this.f25131h = i10 + 1;
                return ((SparseArray) obj).valueAt(i10);
            case 1:
                int i11 = this.f25131h;
                this.f25131h = i11 + 1;
                View childAt = ((ViewGroup) obj).getChildAt(i11);
                if (childAt != null) {
                    return childAt;
                }
                throw new IndexOutOfBoundsException();
            case 2:
                if (!hasNext()) {
                    throw new NoSuchElementException();
                }
                int i12 = this.f25131h;
                this.f25131h = i12 + 1;
                return ((nm.d) obj).get(i12);
            case 3:
                try {
                    int i13 = this.f25131h;
                    this.f25131h = i13 + 1;
                    return ((Object[]) obj)[i13];
                } catch (ArrayIndexOutOfBoundsException e3) {
                    this.f25131h--;
                    throw new NoSuchElementException(e3.getMessage());
                }
            default:
                hn.g gVar = (hn.g) ((i) obj).f18311h;
                int iF = gVar.f();
                int i14 = this.f25131h;
                this.f25131h = i14 - 1;
                return gVar.h(iF - i14);
        }
    }

    @Override // java.util.Iterator
    public final void remove() {
        switch (this.f25130e) {
            case 0:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            case 1:
                ViewGroup viewGroup = (ViewGroup) this.f25132i;
                int i6 = this.f25131h - 1;
                this.f25131h = i6;
                viewGroup.removeViewAt(i6);
                return;
            case 2:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            case 3:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
            default:
                throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }
    }

    public f(i iVar) {
        this.f25130e = 4;
        this.f25132i = iVar;
        this.f25131h = ((hn.g) iVar.f18311h).f();
    }

    public f(Object[] objArr) {
        this.f25130e = 3;
        k.m(objArr, "array");
        this.f25132i = objArr;
    }
}
