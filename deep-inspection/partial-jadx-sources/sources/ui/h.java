package ui;

import android.os.CancellationSignal;
import f3.d0;
import f3.l0;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d0 f24117a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w8.e f24118b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final fe.e f24119c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final f f24120d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final f f24121e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final f f24122f;

    public h(d0 d0Var) {
        this.f24117a = d0Var;
        this.f24118b = new w8.e(this, d0Var, 4);
        this.f24119c = new fe.e(this, d0Var, 1);
        this.f24120d = new f(d0Var, 0);
        this.f24121e = new f(d0Var, 1);
        this.f24122f = new f(d0Var, 2);
        new f(d0Var, 3);
    }

    public final Object a(int i6, Continuation continuation) {
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE id == ?");
        l0VarY.x(1, i6);
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 8), continuation);
    }

    public final Object b(int i6, Continuation continuation) {
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE container_id == ? ORDER BY position");
        l0VarY.x(1, i6);
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 9), continuation);
    }

    public final Object c(int i6, Continuation continuation) {
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE position == ? AND container_id == -1 ORDER BY position");
        l0VarY.x(1, i6);
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 10), continuation);
    }

    public final Object d(Continuation continuation) {
        l0 l0VarY = l0.Y(0, "SELECT * FROM item WHERE container_id == -1 ORDER BY position");
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 1), continuation);
    }

    public final Object e(int i6, ContinuationImpl continuationImpl) {
        l0 l0VarY = l0.Y(1, "SELECT * FROM item WHERE id == ? AND type == 2");
        l0VarY.x(1, i6);
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 11), continuationImpl);
    }

    public final Object f(int i6, int i10, ContinuationImpl continuationImpl) {
        l0 l0VarY = l0.Y(2, "SELECT * FROM item WHERE id == ? AND container_id == ?");
        l0VarY.x(1, i6);
        l0VarY.x(2, i10);
        return k.v(this.f24117a, new CancellationSignal(), new e(this, l0VarY, 12), continuationImpl);
    }

    public final Object g(i iVar, Continuation continuation) {
        return k.w(this.f24117a, new g(this, iVar, 0), continuation);
    }

    public final Object h(i iVar, Continuation continuation) {
        return k.w(this.f24117a, new g(this, iVar, 1), continuation);
    }
}
