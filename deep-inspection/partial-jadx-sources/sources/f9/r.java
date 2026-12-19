package f9;

import android.content.Context;
import android.hardware.devicestate.DeviceStateManager;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10689e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10690h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f10691i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ s f10692j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(Context context, s sVar, Continuation continuation) {
        super(2, continuation);
        this.f10691i = context;
        this.f10692j = sVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r rVar = new r(this.f10691i, this.f10692j, continuation);
        rVar.f10690h = obj;
        return rVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10689e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ProducerScope producerScope = (ProducerScope) this.f10690h;
            s sVar = this.f10692j;
            DeviceStateManager.DeviceStateCallback foldStateListener = new DeviceStateManager.FoldStateListener(this.f10691i, new p8.e(2, sVar, producerScope));
            sVar.f10699c.registerCallback(ExecutorsKt.asExecutor(Dispatchers.getDefault()), foldStateListener);
            p pVar = new p(sVar, foldStateListener);
            this.f10689e = 1;
            if (ProduceKt.awaitClose(producerScope, pVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
