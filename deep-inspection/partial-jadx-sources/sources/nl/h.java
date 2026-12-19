package nl;

import android.view.View;
import com.honeyspace.sdk.Honey;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.x;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f18248h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ m f18249i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f18250j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ x f18251k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ x f18252l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(m mVar, View view, x xVar, x xVar2, Continuation continuation) {
        super(2, continuation);
        this.f18249i = mVar;
        this.f18250j = view;
        this.f18251k = xVar;
        this.f18252l = xVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f18249i, this.f18250j, this.f18251k, this.f18252l, continuation);
        hVar.f18248h = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        StateFlow<Boolean> drawingFinishingState;
        Flow flowDrop;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18247e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f18248h;
            Honey honey = this.f18249i.f18286r;
            if (honey == null || (drawingFinishingState = honey.getDrawingFinishingState()) == null || (flowDrop = FlowKt.drop(drawingFinishingState, 1)) == null) {
                return null;
            }
            g gVar = new g(this.f18249i, this.f18250j, this.f18251k, this.f18252l, coroutineScope);
            this.f18247e = 1;
            if (flowDrop.collect(gVar, this) == coroutine_suspended) {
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
