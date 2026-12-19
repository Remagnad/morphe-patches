package y0;

import android.view.Menu;
import android.view.MenuItem;
import java.util.HashMap;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Runnable f25880a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CopyOnWriteArrayList f25881b = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f25882c = new HashMap();

    public o(Runnable runnable) {
        this.f25880a = runnable;
    }

    public final boolean a(MenuItem menuItem) {
        Iterator it = this.f25881b.iterator();
        while (it.hasNext()) {
            if (((androidx.fragment.app.p0) ((q) it.next())).f2181a.p(menuItem)) {
                return true;
            }
        }
        return false;
    }

    public final void b(Menu menu) {
        Iterator it = this.f25881b.iterator();
        while (it.hasNext()) {
            ((androidx.fragment.app.p0) ((q) it.next())).f2181a.t(menu);
        }
    }

    public final void c(q qVar) {
        this.f25881b.remove(qVar);
        n nVar = (n) this.f25882c.remove(qVar);
        if (nVar != null) {
            nVar.f25874a.removeObserver(nVar.f25875b);
            nVar.f25875b = null;
        }
        this.f25880a.run();
    }
}
