package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public final class v implements s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v f1883a = new v();

    @Override // androidx.datastore.preferences.protobuf.s0
    public final r0 a(Class cls) {
        if (!z.class.isAssignableFrom(cls)) {
            throw new IllegalArgumentException("Unsupported message type: ".concat(cls.getName()));
        }
        try {
            return (r0) z.e(cls.asSubclass(z.class)).d(y.BUILD_MESSAGE_INFO);
        } catch (Exception e3) {
            throw new RuntimeException("Unable to get message info for ".concat(cls.getName()), e3);
        }
    }

    @Override // androidx.datastore.preferences.protobuf.s0
    public final boolean b(Class cls) {
        return z.class.isAssignableFrom(cls);
    }
}
