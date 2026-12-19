package kotlinx.coroutines;

import kotlinx.coroutines.selects.SelectInstance;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
final class SelectAwaitOnCompletion<T, R> extends JobNode {
    private final e block;
    private final SelectInstance<R> select;

    /* JADX WARN: Multi-variable type inference failed */
    public SelectAwaitOnCompletion(SelectInstance<? super R> selectInstance, e eVar) {
        this.select = selectInstance;
        this.block = eVar;
    }

    @Override // kotlinx.coroutines.JobNode, kotlinx.coroutines.CompletionHandlerBase, um.c
    public /* bridge */ /* synthetic */ Object invoke(Object obj) throws Throwable {
        invoke((Throwable) obj);
        return n.f17980a;
    }

    @Override // kotlinx.coroutines.CompletionHandlerBase
    public void invoke(Throwable th2) throws Throwable {
        if (this.select.trySelect()) {
            getJob().selectAwaitCompletion$kotlinx_coroutines_core(this.select, this.block);
        }
    }
}
