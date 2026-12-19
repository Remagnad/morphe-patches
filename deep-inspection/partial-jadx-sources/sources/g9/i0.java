package g9;

import android.util.Log;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class i0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k0 f11778a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ c9.w0 f11779b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f11780c;

    public i0(k0 k0Var, c9.w0 w0Var, ProducerScope producerScope) {
        this.f11778a = k0Var;
        this.f11779b = w0Var;
        this.f11780c = producerScope;
    }

    public final void a(int i6) {
        k0 k0Var = this.f11778a;
        Log.d(k0Var.f11809l, "onRequestComplete: " + i6);
        ProducerScope producerScope = this.f11780c;
        if (i6 < 0) {
            producerScope.mo204trySendJP2dKIU(null);
        }
        String str = k0Var.f11733h;
        c9.w0 w0Var = this.f11779b;
        w0Var.o(str);
        w0Var.f4271d = w0Var.f4272e.size();
        producerScope.mo204trySendJP2dKIU(w0Var);
    }
}
