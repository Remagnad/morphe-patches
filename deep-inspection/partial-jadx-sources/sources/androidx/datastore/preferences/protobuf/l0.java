package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s0[] f1815a;

    public l0(s0... s0VarArr) {
        this.f1815a = s0VarArr;
    }

    @Override // androidx.datastore.preferences.protobuf.s0
    public final r0 a(Class cls) {
        for (s0 s0Var : this.f1815a) {
            if (s0Var.b(cls)) {
                return s0Var.a(cls);
            }
        }
        throw new UnsupportedOperationException("No factory is available for message type: ".concat(cls.getName()));
    }

    @Override // androidx.datastore.preferences.protobuf.s0
    public final boolean b(Class cls) {
        for (s0 s0Var : this.f1815a) {
            if (s0Var.b(cls)) {
                return true;
            }
        }
        return false;
    }
}
