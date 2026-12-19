package kotlinx.coroutines;

import kotlinx.coroutines.intrinsics.CancellableKt;
import kotlinx.coroutines.selects.SelectInstance;
import mm.n;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
final class SelectJoinOnCompletion<R> extends JobNode {
    private final c block;
    private final SelectInstance<R> select;

    /* JADX WARN: Multi-variable type inference failed */
    public SelectJoinOnCompletion(SelectInstance<? super R> selectInstance, c cVar) {
        this.select = selectInstance;
        this.block = cVar;
    }

    @Override // kotlinx.coroutines.JobNode, kotlinx.coroutines.CompletionHandlerBase, um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) throws Throwable {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    @Override // kotlinx.coroutines.CompletionHandlerBase
    public void invoke(Throwable th2) throws Throwable {
        if (this.select.trySelect()) {
            CancellableKt.startCoroutineCancellable(this.block, this.select.getCompletion());
        }
    }
}
