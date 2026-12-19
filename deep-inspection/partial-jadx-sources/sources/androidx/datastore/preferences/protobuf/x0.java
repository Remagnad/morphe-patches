package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public abstract class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final w0 f1891a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final w0 f1892b;

    static {
        w0 w0Var;
        try {
            w0Var = (w0) Class.forName("androidx.datastore.preferences.protobuf.NewInstanceSchemaFull").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            w0Var = null;
        }
        f1891a = w0Var;
        f1892b = new w0();
    }
}
