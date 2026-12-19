package an;

/* JADX INFO: loaded from: classes2.dex */
public class a implements Iterable, vm.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f533e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f534h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f535i;

    public a(int i6, int i10, int i11) {
        if (i11 == 0) {
            throw new IllegalArgumentException("Step must be non-zero.");
        }
        if (i11 == Integer.MIN_VALUE) {
            throw new IllegalArgumentException("Step must be greater than Int.MIN_VALUE to avoid overflow on negation.");
        }
        this.f533e = i6;
        this.f534h = zn.a.A(i6, i10, i11);
        this.f535i = i11;
    }

    public boolean equals(Object obj) {
        if (obj instanceof a) {
            if (!isEmpty() || !((a) obj).isEmpty()) {
                a aVar = (a) obj;
                if (this.f533e != aVar.f533e || this.f534h != aVar.f534h || this.f535i != aVar.f535i) {
                }
            }
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return this.f535i + (((this.f533e * 31) + this.f534h) * 31);
    }

    public boolean isEmpty() {
        int i6 = this.f535i;
        int i10 = this.f534h;
        int i11 = this.f533e;
        if (i6 > 0) {
            if (i11 > i10) {
                return true;
            }
        } else if (i11 < i10) {
            return true;
        }
        return false;
    }

    public final int s() {
        return this.f533e;
    }

    public final int t() {
        return this.f534h;
    }

    public String toString() {
        StringBuilder sb2;
        int i6 = this.f534h;
        int i10 = this.f533e;
        int i11 = this.f535i;
        if (i11 > 0) {
            sb2 = new StringBuilder();
            sb2.append(i10);
            sb2.append("..");
            sb2.append(i6);
            sb2.append(" step ");
        } else {
            sb2 = new StringBuilder();
            sb2.append(i10);
            sb2.append(" downTo ");
            sb2.append(i6);
            sb2.append(" step ");
            i11 = -i11;
        }
        sb2.append(i11);
        return sb2.toString();
    }

    @Override // java.lang.Iterable
    /* JADX INFO: renamed from: u, reason: merged with bridge method [inline-methods] */
    public final b iterator() {
        return new b(this.f533e, this.f534h, this.f535i);
    }
}
