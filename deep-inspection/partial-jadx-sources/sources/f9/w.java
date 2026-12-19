package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class w extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f10756e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f10757h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10758i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y f10759j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(y yVar, Continuation continuation) {
        super(2, continuation);
        this.f10759j = yVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w(this.f10759j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Mutex mutex;
        y yVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10758i;
        y yVar2 = this.f10759j;
        try {
            if (i6 != 0) {
                if (i6 == 1) {
                    yVar = this.f10757h;
                    mutex = this.f10756e;
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return mm.n.f17980a;
            }
            uh.a.l0(obj);
            Mutex mutex2 = yVar2.f10781e;
            this.f10756e = mutex2;
            this.f10757h = yVar2;
            this.f10758i = 1;
            if (mutex2.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            mutex = mutex2;
            yVar = yVar2;
            yVar.d().clear();
            y.b(yVar);
            mutex.unlock(null);
            MutableSharedFlow mutableSharedFlow = yVar2.f10783g;
            int i10 = yVar2.f10784h;
            yVar2.f10784h = i10 + 1;
            Integer numBoxInt = Boxing.boxInt(i10);
            this.f10756e = null;
            this.f10757h = null;
            this.f10758i = 2;
            if (mutableSharedFlow.emit(numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return mm.n.f17980a;
        } catch (Throwable th2) {
            mutex.unlock(null);
            throw th2;
        }
    }
}
