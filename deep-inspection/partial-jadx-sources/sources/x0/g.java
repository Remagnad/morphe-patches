package x0;

import android.util.SparseIntArray;
import java.util.NoSuchElementException;
import nm.t;

/* JADX INFO: loaded from: classes.dex */
public final class g extends t {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25133e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25134h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Cloneable f25135i;

    public g(SparseIntArray sparseIntArray) {
        this.f25135i = sparseIntArray;
    }

    @Override // nm.t
    public final int a() {
        int i6 = this.f25133e;
        Object obj = this.f25135i;
        switch (i6) {
            case 0:
                int i10 = this.f25134h;
                this.f25134h = i10 + 1;
                return ((SparseIntArray) obj).valueAt(i10);
            default:
                try {
                    int i11 = this.f25134h;
                    this.f25134h = i11 + 1;
                    return ((int[]) obj)[i11];
                } catch (ArrayIndexOutOfBoundsException e3) {
                    this.f25134h--;
                    throw new NoSuchElementException(e3.getMessage());
                }
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i6 = this.f25133e;
        Object obj = this.f25135i;
        switch (i6) {
            case 0:
                return this.f25134h < ((SparseIntArray) obj).size();
            default:
                return this.f25134h < ((int[]) obj).length;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public g(int[] iArr) {
        this.f25135i = iArr;
    }
}
