package androidx.datastore.preferences.protobuf;

import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile q f1840b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final q f1841c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Map f1842a = Collections.emptyMap();

    static {
        try {
            Class.forName("androidx.datastore.preferences.protobuf.Extension");
        } catch (ClassNotFoundException unused) {
        }
        f1841c = new q();
    }

    public static q a() {
        q qVar = f1840b;
        if (qVar == null) {
            synchronized (q.class) {
                qVar = f1840b;
                if (qVar == null) {
                    Class cls = p.f1838a;
                    if (cls != null) {
                        try {
                            qVar = (q) cls.getDeclaredMethod("getEmptyRegistry", new Class[0]).invoke(null, new Object[0]);
                        } catch (Exception unused) {
                            qVar = f1841c;
                        }
                    } else {
                        qVar = f1841c;
                    }
                    f1840b = qVar;
                }
            }
        }
        return qVar;
    }
}
