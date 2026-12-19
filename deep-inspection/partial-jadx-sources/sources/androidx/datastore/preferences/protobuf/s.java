package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public abstract class s {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final r f1846a = new r();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final r f1847b;

    static {
        r rVar;
        try {
            rVar = (r) Class.forName("androidx.datastore.preferences.protobuf.ExtensionSchemaFull").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            rVar = null;
        }
        f1847b = rVar;
    }
}
