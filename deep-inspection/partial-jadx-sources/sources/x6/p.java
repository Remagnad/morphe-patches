package x6;

import android.os.Handler;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
public final class p implements Handler.Callback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ r f25218e;

    public p(r rVar) {
        this.f25218e = rVar;
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        if (message.what != 0) {
            return false;
        }
        r rVar = this.f25218e;
        q qVar = (q) message.obj;
        synchronized (rVar.f25223a) {
            if (rVar.f25225c == qVar || rVar.f25226d == qVar) {
                rVar.a(qVar, 2);
            }
        }
        return true;
    }
}
