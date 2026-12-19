package pm;

import gi.k;
import java.lang.reflect.Method;
import ym.d;

/* JADX INFO: loaded from: classes2.dex */
public class b {
    public void a(Throwable th2, Throwable th3) {
        k.m(th2, "cause");
        k.m(th3, "exception");
        Method method = a.f20415a;
        if (method != null) {
            method.invoke(th2, th3);
        }
    }

    public d b() {
        return new ym.b();
    }
}
