package f9;

import java.util.LinkedHashSet;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f10706e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public y f10707h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f10708i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10709j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ y f10710k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f10711l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(y yVar, String str, Continuation continuation) {
        super(2, continuation);
        this.f10710k = yVar;
        this.f10711l = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f10710k, this.f10711l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Mutex mutex;
        String str;
        y yVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10709j;
        y yVar2 = this.f10710k;
        try {
            if (i6 != 0) {
                if (i6 == 1) {
                    str = this.f10708i;
                    yVar = this.f10707h;
                    mutex = this.f10706e;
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
            this.f10706e = mutex;
            this.f10707h = yVar2;
            str = this.f10711l;
            this.f10708i = str;
            this.f10709j = 1;
            if (mutex.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            yVar = yVar2;
            yVar.d().add(0, str);
            List listW0 = nm.m.W0(new LinkedHashSet(yVar.d()));
            List listSubList = listW0.subList(0, Integer.min(yVar.f10779c, listW0.size()));
            yVar.d().clear();
            yVar.d().addAll(listSubList);
            y.b(yVar);
            mutex.unlock(null);
            MutableSharedFlow mutableSharedFlow = yVar2.f10783g;
            int i10 = yVar2.f10784h;
            yVar2.f10784h = i10 + 1;
            Integer numBoxInt = Boxing.boxInt(i10);
            this.f10706e = null;
            this.f10707h = null;
            this.f10708i = null;
            this.f10709j = 2;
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
