package x6;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static r f25222e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f25223a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f25224b = new Handler(Looper.getMainLooper(), new p(this));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public q f25225c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public q f25226d;

    public static r b() {
        if (f25222e == null) {
            f25222e = new r();
        }
        return f25222e;
    }

    public final boolean a(q qVar, int i6) {
        h hVar = (h) qVar.f25219a.get();
        if (hVar == null) {
            return false;
        }
        this.f25224b.removeCallbacksAndMessages(qVar);
        Handler handler = m.f25196q;
        handler.sendMessage(handler.obtainMessage(1, i6, 0, hVar.f25181a));
        return true;
    }

    public final boolean c(h hVar) {
        q qVar = this.f25225c;
        if (qVar != null) {
            return hVar != null && qVar.f25219a.get() == hVar;
        }
        return false;
    }

    public final void d(q qVar) {
        int i6 = qVar.f25220b;
        if (i6 == -2) {
            return;
        }
        if (i6 <= 0) {
            i6 = i6 == -1 ? 1500 : 2750;
        }
        Handler handler = this.f25224b;
        handler.removeCallbacksAndMessages(qVar);
        handler.sendMessageDelayed(Message.obtain(handler, 0, qVar), i6);
    }

    public final void e() {
        q qVar = this.f25226d;
        if (qVar != null) {
            this.f25225c = qVar;
            this.f25226d = null;
            h hVar = (h) qVar.f25219a.get();
            if (hVar == null) {
                this.f25225c = null;
            } else {
                Handler handler = m.f25196q;
                handler.sendMessage(handler.obtainMessage(0, hVar.f25181a));
            }
        }
    }
}
