package md;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.NaviMode;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17785e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17786h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f17787i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f17788j;

    public j(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f17785e) {
            case 0:
                j jVar = new j((k) this.f17788j, (Continuation) obj3);
                jVar.f17787i = (Throwable) obj2;
                return jVar.invokeSuspend(nVar);
            default:
                j jVar2 = new j((Continuation) obj3);
                jVar2.f17787i = (FlowCollector) obj;
                jVar2.f17788j = (NaviMode) obj2;
                return jVar2.invokeSuspend(nVar);
        }
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        mm.n nVar = mm.n.f17980a;
        switch (this.f17785e) {
            case 0:
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.f17786h != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                Throwable th2 = (Throwable) this.f17787i;
                LogTagBuildersKt.errorInfo((k) this.f17788j, "Error occurs on setupPackageChangesCallback()=" + th2.getMessage());
                return nVar;
            default:
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i6 = this.f17786h;
                if (i6 != 0) {
                    if (i6 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                    return nVar;
                }
                uh.a.l0(obj);
                FlowCollector flowCollector = (FlowCollector) this.f17787i;
                int i10 = ll.c.f17280a[((NaviMode) this.f17788j).ordinal()];
                Boolean boolBoxBoolean = Boxing.boxBoolean(i10 == 1 || i10 == 2);
                this.f17787i = null;
                this.f17786h = 1;
                return flowCollector.emit(boolBoxBoolean, this) == coroutine_suspended ? coroutine_suspended : nVar;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(k kVar, Continuation continuation) {
        super(3, continuation);
        this.f17788j = kVar;
    }
}
