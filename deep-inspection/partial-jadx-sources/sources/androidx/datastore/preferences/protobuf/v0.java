package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class v0 implements d1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f1884a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m1 f1885b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final r f1886c;

    public v0(m1 m1Var, r rVar, b bVar) {
        this.f1885b = m1Var;
        rVar.getClass();
        this.f1886c = rVar;
        this.f1884a = bVar;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void a(Object obj, c1 c1Var, q qVar) {
        this.f1885b.getClass();
        z zVar = (z) obj;
        if (zVar.unknownFields == l1.f1816f) {
            zVar.unknownFields = l1.b();
        }
        this.f1886c.getClass();
        android.support.v4.media.e.w(obj);
        throw null;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void b(Object obj, j4.c cVar) {
        this.f1886c.getClass();
        android.support.v4.media.e.w(obj);
        throw null;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void c(Object obj, Object obj2) {
        e1.B(this.f1885b, obj, obj2);
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final void d(Object obj) {
        this.f1885b.getClass();
        ((z) obj).unknownFields.f1821e = false;
        this.f1886c.getClass();
        android.support.v4.media.e.w(obj);
        throw null;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final boolean e(Object obj) {
        this.f1886c.getClass();
        android.support.v4.media.e.w(obj);
        throw null;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final boolean f(Object obj, Object obj2) {
        m1 m1Var = this.f1885b;
        m1Var.getClass();
        l1 l1Var = ((z) obj).unknownFields;
        m1Var.getClass();
        return l1Var.equals(((z) obj2).unknownFields);
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final int g(Object obj) {
        this.f1885b.getClass();
        l1 l1Var = ((z) obj).unknownFields;
        int iJ = l1Var.f1820d;
        if (iJ == -1) {
            iJ = 0;
            for (int i6 = 0; i6 < l1Var.f1817a; i6++) {
                int i10 = l1Var.f1818b[i6] >>> 3;
                iJ += o.j(3, (h) l1Var.f1819c[i6]) + o.A(2, i10) + (o.z(1) * 2);
            }
            l1Var.f1820d = iJ;
        }
        return iJ + 0;
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final Object h() {
        return ((w) ((z) this.f1884a).d(y.NEW_BUILDER)).b();
    }

    @Override // androidx.datastore.preferences.protobuf.d1
    public final int i(Object obj) {
        this.f1885b.getClass();
        return ((z) obj).unknownFields.hashCode();
    }
}
