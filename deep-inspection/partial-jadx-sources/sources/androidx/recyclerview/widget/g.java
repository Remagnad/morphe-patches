package androidx.recyclerview.widget;

import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final f f3226h = new f();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x0 f3227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final fe.g f3228b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Executor f3229c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CopyOnWriteArrayList f3230d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f3231e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public List f3232f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f3233g;

    public g(k1 k1Var, nb.a aVar) {
        this(new y0(k1Var), new c(aVar).a());
    }

    public final void a(Runnable runnable) {
        Iterator it = this.f3230d.iterator();
        while (it.hasNext()) {
            ((v0) it.next()).f3483a.getClass();
        }
        if (runnable != null) {
            runnable.run();
        }
    }

    public final void b(List list) {
        int i6 = this.f3233g + 1;
        this.f3233g = i6;
        List list2 = this.f3231e;
        if (list == list2) {
            return;
        }
        x0 x0Var = this.f3227a;
        if (list == null) {
            int size = list2.size();
            this.f3231e = null;
            this.f3232f = Collections.emptyList();
            x0Var.n(0, size);
            a(null);
            return;
        }
        if (list2 != null) {
            ((Executor) this.f3228b.f11186i).execute(new e(this, list2, list, i6));
            return;
        }
        this.f3231e = list;
        this.f3232f = Collections.unmodifiableList(list);
        x0Var.i(0, list.size());
        a(null);
    }

    public g(y0 y0Var, fe.g gVar) {
        this.f3230d = new CopyOnWriteArrayList();
        this.f3232f = Collections.emptyList();
        this.f3227a = y0Var;
        this.f3228b = gVar;
        Executor executor = (Executor) gVar.f11185h;
        if (executor != null) {
            this.f3229c = executor;
        } else {
            this.f3229c = f3226h;
        }
    }
}
