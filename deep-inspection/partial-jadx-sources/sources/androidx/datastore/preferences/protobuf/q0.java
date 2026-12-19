package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public abstract class q0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final p0 f1843a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final p0 f1844b;

    static {
        p0 p0Var;
        try {
            p0Var = (p0) Class.forName("androidx.datastore.preferences.protobuf.MapFieldSchemaFull").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            p0Var = null;
        }
        f1843a = p0Var;
        f1844b = new p0();
    }
}
