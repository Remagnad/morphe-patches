package nb;

import com.honeyspace.sdk.HoneySharedDataKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f18154e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l f18155h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ f f18156i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(l lVar, f fVar, Continuation continuation) {
        super(2, continuation);
        this.f18155h = lVar;
        this.f18156i = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f18155h, this.f18156i, continuation);
        jVar.f18154e = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f18154e;
        if (num == null || num.intValue() != 1) {
            MutableStateFlow state = HoneySharedDataKt.getState(this.f18155h.f18158e, "HistoryCount");
            if (state != null) {
                state.setValue(Boxing.boxInt(0));
            }
            this.f18156i.b(null);
        }
        return n.f17980a;
    }
}
