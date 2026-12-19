package cn;

import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugProbesKt;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l {
    public abstract Object a(Object obj, Continuation continuation);

    /* JADX WARN: Code duplicated, block: B:11:0x002a  */
    public final Object b(b1 b1Var, Continuation continuation) {
        Object coroutine_suspended;
        Iterator it = b1Var.iterator();
        k kVar = (k) this;
        boolean zHasNext = it.hasNext();
        mm.n nVar = mm.n.f17980a;
        if (zHasNext) {
            kVar.f4717i = it;
            kVar.f4715e = 2;
            kVar.f4718j = continuation;
            coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (coroutine_suspended == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                DebugProbesKt.probeCoroutineSuspended(continuation);
            }
            if (coroutine_suspended != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                coroutine_suspended = nVar;
            }
        } else {
            coroutine_suspended = nVar;
        }
        return coroutine_suspended == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? coroutine_suspended : nVar;
    }
}
