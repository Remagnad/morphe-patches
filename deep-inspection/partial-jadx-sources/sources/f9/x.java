package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f10769e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f10770h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f10771i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10772j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y f10773k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f10774l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(y yVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f10773k = yVar;
        this.f10774l = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x(this.f10773k, this.f10774l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Mutex mutex;
        String str;
        y yVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10772j;
        y yVar2 = this.f10773k;
        try {
            if (i6 != 0) {
                if (i6 == 1) {
                    str = this.f10771i;
                    yVar = this.f10770h;
                    mutex = this.f10769e;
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
            mutex = yVar2.f10781e;
            this.f10769e = mutex;
            this.f10770h = yVar2;
            str = this.f10774l;
            this.f10771i = str;
            this.f10772j = 1;
            if (mutex.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            yVar = yVar2;
            yVar.d().remove(str);
            y.b(yVar);
            mutex.unlock(null);
            MutableSharedFlow mutableSharedFlow = yVar2.f10783g;
            int i10 = yVar2.f10784h;
            yVar2.f10784h = i10 + 1;
            Integer numBoxInt = Boxing.boxInt(i10);
            this.f10769e = null;
            this.f10770h = null;
            this.f10771i = null;
            this.f10772j = 2;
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
