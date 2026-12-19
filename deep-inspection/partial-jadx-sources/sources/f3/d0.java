package f3;

import android.database.Cursor;
import android.os.CancellationSignal;
import android.os.Looper;
import android.util.Log;
import f.s0;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executor;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: loaded from: classes.dex */
public abstract class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public volatile k3.b f10170a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Executor f10171b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public s0 f10172c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public k3.f f10173d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f10175f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public List f10176g;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Map f10180k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final LinkedHashMap f10181l;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u f10174e = e();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinkedHashMap f10177h = new LinkedHashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ReentrantReadWriteLock f10178i = new ReentrantReadWriteLock();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ThreadLocal f10179j = new ThreadLocal();

    public d0() {
        Map mapSynchronizedMap = Collections.synchronizedMap(new LinkedHashMap());
        gi.k.l(mapSynchronizedMap, "synchronizedMap(mutableMapOf())");
        this.f10180k = mapSynchronizedMap;
        this.f10181l = new LinkedHashMap();
    }

    public static Object q(Class cls, k3.f fVar) {
        if (cls.isInstance(fVar)) {
            return fVar;
        }
        if (fVar instanceof l) {
            return q(cls, ((l) fVar).getDelegate());
        }
        return null;
    }

    public final void a() {
        if (this.f10175f) {
            return;
        }
        if (!(!(Looper.getMainLooper().getThread() == Thread.currentThread()))) {
            throw new IllegalStateException("Cannot access database on the main thread since it may potentially lock the UI for a long period of time.".toString());
        }
    }

    public final void b() {
        if (!(k() || this.f10179j.get() == null)) {
            throw new IllegalStateException("Cannot access database on a different coroutine context inherited from a suspending transaction.".toString());
        }
    }

    public final void c() {
        a();
        a();
        k3.b writableDatabase = h().getWritableDatabase();
        this.f10174e.f(writableDatabase);
        if (writableDatabase.Q()) {
            writableDatabase.z();
        } else {
            writableDatabase.d();
        }
    }

    public final void d() {
        if (n()) {
            ReentrantReadWriteLock.WriteLock writeLock = this.f10178i.writeLock();
            gi.k.l(writeLock, "readWriteLock.writeLock()");
            writeLock.lock();
            try {
                this.f10174e.e();
                h().close();
            } finally {
                writeLock.unlock();
            }
        }
    }

    public abstract u e();

    public abstract k3.f f(k kVar);

    public List g(LinkedHashMap linkedHashMap) {
        gi.k.m(linkedHashMap, "autoMigrationSpecs");
        return nm.o.f18313e;
    }

    public final k3.f h() {
        k3.f fVar = this.f10173d;
        if (fVar != null) {
            return fVar;
        }
        gi.k.Z("internalOpenHelper");
        throw null;
    }

    public Set i() {
        return nm.q.f18315e;
    }

    public Map j() {
        return nm.p.f18314e;
    }

    public final boolean k() {
        return h().getWritableDatabase().O();
    }

    public final void l() {
        h().getWritableDatabase().H();
        if (k()) {
            return;
        }
        u uVar = this.f10174e;
        if (uVar.f10277f.compareAndSet(false, true)) {
            Executor executor = uVar.f10272a.f10171b;
            if (executor != null) {
                executor.execute(uVar.f10285n);
            } else {
                gi.k.Z("internalQueryExecutor");
                throw null;
            }
        }
    }

    public final void m(k3.b bVar) {
        gi.k.m(bVar, "db");
        u uVar = this.f10174e;
        uVar.getClass();
        synchronized (uVar.f10284m) {
            if (uVar.f10278g) {
                Log.e("ROOM", "Invalidation tracker is initialized twice :/.");
                return;
            }
            bVar.h("PRAGMA temp_store = MEMORY;");
            bVar.h("PRAGMA recursive_triggers='ON';");
            bVar.h("CREATE TEMP TABLE room_table_modification_log (table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)");
            uVar.f(bVar);
            uVar.f10279h = bVar.m("UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1");
            uVar.f10278g = true;
        }
    }

    public final boolean n() {
        k3.b bVar = this.f10170a;
        return gi.k.d(bVar != null ? Boolean.valueOf(bVar.isOpen()) : null, Boolean.TRUE);
    }

    public final Cursor o(k3.h hVar, CancellationSignal cancellationSignal) {
        gi.k.m(hVar, "query");
        a();
        b();
        return cancellationSignal != null ? h().getWritableDatabase().u(hVar, cancellationSignal) : h().getWritableDatabase().v(hVar);
    }

    public final void p() {
        h().getWritableDatabase().y();
    }
}
