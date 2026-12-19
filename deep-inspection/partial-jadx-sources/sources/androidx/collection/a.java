package androidx.collection;

/* JADX INFO: loaded from: classes.dex */
public final class a extends j {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f1398d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Object f1399e;

    public /* synthetic */ a(int i6, Object obj) {
        this.f1398d = i6;
        this.f1399e = obj;
    }

    @Override // androidx.collection.j
    public final void a() {
        int i6 = this.f1398d;
        Object obj = this.f1399e;
        switch (i6) {
            case 0:
                ((b) obj).clear();
                break;
            default:
                ((c) obj).clear();
                break;
        }
    }

    @Override // androidx.collection.j
    public final Object b(int i6, int i10) {
        int i11 = this.f1398d;
        Object obj = this.f1399e;
        switch (i11) {
            case 0:
                return ((b) obj).mArray[(i6 << 1) + i10];
            default:
                return ((c) obj).f1407h[i6];
        }
    }

    @Override // androidx.collection.j
    public final b c() {
        switch (this.f1398d) {
            case 0:
                return (b) this.f1399e;
            default:
                throw new UnsupportedOperationException("not a map");
        }
    }

    @Override // androidx.collection.j
    public final int d() {
        int i6 = this.f1398d;
        Object obj = this.f1399e;
        switch (i6) {
            case 0:
                return ((b) obj).mSize;
            default:
                return ((c) obj).f1408i;
        }
    }

    @Override // androidx.collection.j
    public final int e(Object obj) {
        int i6 = this.f1398d;
        Object obj2 = this.f1399e;
        switch (i6) {
            case 0:
                return ((b) obj2).indexOfKey(obj);
            default:
                return ((c) obj2).indexOf(obj);
        }
    }

    @Override // androidx.collection.j
    public final void f(int i6) {
        int i10 = this.f1398d;
        Object obj = this.f1399e;
        switch (i10) {
            case 0:
                ((b) obj).removeAt(i6);
                break;
            default:
                ((c) obj).w(i6);
                break;
        }
    }
}
