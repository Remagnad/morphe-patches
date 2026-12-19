package kotlinx.coroutines;

import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class InvokeOnCancel extends CancelHandler {
    private final c handler;

    public InvokeOnCancel(c cVar) {
        this.handler = cVar;
    }

    @Override // kotlinx.coroutines.CancelHandler, kotlinx.coroutines.CancelHandlerBase, um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    public String toString() {
        return "InvokeOnCancel[" + DebugStringsKt.getClassSimpleName(this.handler) + '@' + DebugStringsKt.getHexAddress(this) + ']';
    }

    @Override // kotlinx.coroutines.CancelHandlerBase
    public void invoke(Throwable th2) {
        this.handler.invoke(th2);
    }
}
