package n3;

import android.content.Context;
import android.os.Bundle;
import android.os.Trace;
import androidx.fragment.app.y;
import com.sec.android.app.launcher.R;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static volatile a f18026d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Object f18027e = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Context f18030c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashSet f18029b = new HashSet();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f18028a = new HashMap();

    public a(Context context) {
        this.f18030c = context.getApplicationContext();
    }

    public static a c(Context context) {
        if (f18026d == null) {
            synchronized (f18027e) {
                if (f18026d == null) {
                    f18026d = new a(context);
                }
            }
        }
        return f18026d;
    }

    public final void a(Bundle bundle) {
        HashSet hashSet;
        String string = this.f18030c.getString(R.string.androidx_startup);
        if (bundle != null) {
            try {
                HashSet hashSet2 = new HashSet();
                Iterator<String> it = bundle.keySet().iterator();
                while (true) {
                    boolean zHasNext = it.hasNext();
                    hashSet = this.f18029b;
                    if (!zHasNext) {
                        break;
                    }
                    String next = it.next();
                    if (string.equals(bundle.getString(next, null))) {
                        Class<?> cls = Class.forName(next);
                        if (b.class.isAssignableFrom(cls)) {
                            hashSet.add(cls);
                        }
                    }
                }
                Iterator it2 = hashSet.iterator();
                while (it2.hasNext()) {
                    b((Class) it2.next(), hashSet2);
                }
            } catch (ClassNotFoundException e3) {
                throw new y(e3);
            }
        }
    }

    public final Object b(Class cls, HashSet hashSet) {
        Object objCreate;
        if (k9.a.W()) {
            try {
                Trace.beginSection(cls.getSimpleName());
            } catch (Throwable th2) {
                Trace.endSection();
                throw th2;
            }
        }
        if (hashSet.contains(cls)) {
            throw new IllegalStateException(String.format("Cannot initialize %s. Cycle detected.", cls.getName()));
        }
        HashMap map = this.f18028a;
        if (map.containsKey(cls)) {
            objCreate = map.get(cls);
        } else {
            hashSet.add(cls);
            try {
                b bVar = (b) cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                List<Class> listDependencies = bVar.dependencies();
                if (!listDependencies.isEmpty()) {
                    for (Class cls2 : listDependencies) {
                        if (!map.containsKey(cls2)) {
                            b(cls2, hashSet);
                        }
                    }
                }
                objCreate = bVar.create(this.f18030c);
                hashSet.remove(cls);
                map.put(cls, objCreate);
            } catch (Throwable th3) {
                throw new y(th3);
            }
        }
        Trace.endSection();
        return objCreate;
    }
}
