package f3;

import java.util.concurrent.Callable;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10199e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10200h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f10201i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ d0 f10202j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f10203k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String[] f10204l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Callable f10205m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(boolean z2, d0 d0Var, FlowCollector flowCollector, String[] strArr, Callable callable, Continuation continuation) {
        super(2, continuation);
        this.f10201i = z2;
        this.f10202j = d0Var;
        this.f10203k = flowCollector;
        this.f10204l = strArr;
        this.f10205m = callable;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f10201i, this.f10202j, this.f10203k, this.f10204l, this.f10205m, continuation);
        gVar.f10200h = obj;
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineContext coroutineContextS;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f10199e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f10200h;
            Channel channelChannel$default = ChannelKt.Channel$default(-1, null, null, 6, null);
            f fVar = new f(this.f10204l, channelChannel$default);
            channelChannel$default.mo204trySendJP2dKIU(nVar);
            n0 n0Var = (n0) coroutineScope.getCoroutineContext().get(n0.f10257j);
            if (n0Var == null || (coroutineContextS = n0Var.f10259h) == null) {
                boolean z2 = this.f10201i;
                d0 d0Var = this.f10202j;
                coroutineContextS = z2 ? k9.a.S(d0Var) : k9.a.Q(d0Var);
            }
            CoroutineContext coroutineContext = coroutineContextS;
            Channel channelChannel$default2 = ChannelKt.Channel$default(0, null, null, 7, null);
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineContext, null, new e(this.f10202j, fVar, channelChannel$default, this.f10205m, channelChannel$default2, null), 2, null);
            this.f10199e = 1;
            if (FlowKt.emitAll(this.f10203k, channelChannel$default2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
