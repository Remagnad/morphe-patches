package k;

import android.content.Context;
import android.util.Log;
import android.view.MenuItem;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f15877a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f15878b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f15879c;

    public d(Context context) {
        this.f15877a = context;
    }

    public final k3.j c() {
        ((f3.d0) this.f15877a).a();
        return ((AtomicBoolean) this.f15878b).compareAndSet(false, true) ? (k3.j) ((mm.d) this.f15879c).getValue() : d();
    }

    public final k3.j d() {
        String strE = e();
        f3.d0 d0Var = (f3.d0) this.f15877a;
        d0Var.getClass();
        gi.k.m(strE, "sql");
        d0Var.a();
        d0Var.b();
        return d0Var.h().getWritableDatabase().m(strE);
    }

    public abstract String e();

    public final MenuItem f(MenuItem menuItem) {
        if (!(menuItem instanceof t0.b)) {
            return menuItem;
        }
        t0.b bVar = (t0.b) menuItem;
        if (((androidx.collection.k) this.f15878b) == null) {
            this.f15878b = new androidx.collection.k();
        }
        MenuItem menuItem2 = (MenuItem) ((androidx.collection.k) this.f15878b).get(bVar);
        if (menuItem2 != null) {
            return menuItem2;
        }
        t tVar = new t((Context) this.f15877a, bVar);
        ((androidx.collection.k) this.f15878b).put(bVar, tVar);
        return tVar;
    }

    public Object g(Object obj, Method method, Object[] objArr) {
        try {
            return y7.a.a(obj, method, objArr);
        } catch (Throwable th2) {
            th2.printStackTrace();
            return null;
        }
    }

    public final void h(k3.j jVar) {
        gi.k.m(jVar, "statement");
        if (jVar == ((k3.j) ((mm.d) this.f15879c).getValue())) {
            ((AtomicBoolean) this.f15878b).set(false);
        }
    }

    public d(String str) {
        this.f15877a = null;
        this.f15878b = null;
        this.f15879c = null;
        this.f15877a = str;
        try {
            this.f15878b = Class.forName(str);
        } catch (ClassNotFoundException e3) {
            Log.e("Edge.AbstractProxyReflection", "Unable to instantiate class " + e3);
        }
        Object obj = this.f15878b;
        if (((Class) obj) == null) {
            Log.i("Edge.AbstractProxyReflection", "There's no " + ((String) this.f15877a));
            return;
        }
        try {
            this.f15879c = Proxy.newProxyInstance(((Class) obj).getClassLoader(), new Class[]{(Class) this.f15878b}, new ck.a(this));
            Log.i("Edge.AbstractProxyReflection", "Create proxy instance for interface : " + ((String) this.f15877a));
        } catch (Exception e10) {
            Log.e("Edge.AbstractProxyReflection", e10.toString());
        }
    }

    public d(f3.d0 d0Var) {
        gi.k.m(d0Var, "database");
        this.f15877a = d0Var;
        this.f15878b = new AtomicBoolean(false);
        this.f15879c = gi.k.G(new g1.y(4, this));
    }
}
