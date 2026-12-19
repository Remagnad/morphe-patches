package an;

import java.util.NoSuchElementException;
import nm.t;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends t {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f536e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f537h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f538i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f539j;

    public b(int i6, int i10, int i11) {
        this.f536e = i11;
        this.f537h = i10;
        boolean z2 = true;
        if (i11 <= 0 ? i6 < i10 : i6 > i10) {
            z2 = false;
        }
        this.f538i = z2;
        this.f539j = z2 ? i6 : i10;
    }

    @Override // nm.t
    public final int a() {
        int i6 = this.f539j;
        if (i6 != this.f537h) {
            this.f539j = this.f536e + i6;
        } else {
            if (!this.f538i) {
                throw new NoSuchElementException();
            }
            this.f538i = false;
        }
        return i6;
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        return this.f538i;
    }
}
