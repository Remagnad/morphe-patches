package g9;

import android.os.RemoteException;
import android.util.Log;
import com.netflix.partner.INetflixPartner;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.channels.ProduceKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11775e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11776h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f11777i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(l lVar, Continuation continuation) {
        super(2, continuation);
        this.f11777i = lVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i iVar = new i(this.f11777i, continuation);
        iVar.f11776h = obj;
        return iVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((ProducerScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ProducerScope producerScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11775e;
        l lVar = this.f11777i;
        if (i6 != 0) {
            if (i6 == 1) {
                producerScope = (ProducerScope) this.f11776h;
                uh.a.l0(obj);
            } else {
                if (i6 != 2 && i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        producerScope = (ProducerScope) this.f11776h;
        Flow flowTake = FlowKt.take(lVar.f11847k.b(), 1);
        this.f11776h = producerScope;
        this.f11775e = 1;
        obj = FlowKt.firstOrNull(flowTake, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        Boolean bool = (Boolean) obj;
        if (bool != null ? bool.booleanValue() : false) {
            f9.l0 l0Var = lVar.f11847k;
            String str = lVar.f11733h;
            h hVar = new h(producerScope, lVar);
            f9.i0 i0Var = l0Var.f10636u;
            String str2 = l0Var.f10617b;
            Log.d(str2, "requestRecommendations start");
            l0Var.f10621f = hVar;
            try {
                if (l0Var.f10624i != null) {
                    Log.d(str2, "recommendations use cached");
                    i0Var.onRecommendationComplete(l0Var.f10624i);
                } else {
                    INetflixPartner iNetflixPartner = l0Var.f10620e;
                    if (iNetflixPartner != null) {
                        iNetflixPartner.getRecommendations(str, 10, 10, i0Var);
                    }
                }
            } catch (Exception e3) {
                Log.e(str2, "recommendation error", e3);
                try {
                    i0Var.onRecommendationComplete(null);
                } catch (RemoteException e10) {
                    Log.e(str2, "recommendation error", e10);
                }
                Log.d(str2, "requestRecommendations end");
            }
            f9.y1 y1Var = f9.y1.f10789k;
            this.f11776h = null;
            this.f11775e = 3;
            if (ProduceKt.awaitClose(producerScope, y1Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            Log.i(lVar.f11850n, "netflix not connected");
            producerScope.mo204trySendJP2dKIU(null);
            f9.y1 y1Var2 = f9.y1.f10788j;
            this.f11776h = null;
            this.f11775e = 2;
            if (ProduceKt.awaitClose(producerScope, y1Var2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
