package jj;

import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import dj.y;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15691e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15692h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15693i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f15694j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(AppsEdgeViewModel appsEdgeViewModel, int i6, int i10, Continuation continuation) {
        super(2, continuation);
        this.f15692h = appsEdgeViewModel;
        this.f15693i = i6;
        this.f15694j = i10;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f15692h, this.f15693i, this.f15694j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15691e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            fj.a aVar = this.f15692h.f7768h;
            this.f15691e = 1;
            Object objR = ((y) aVar).f9074j.r(this.f15693i, this.f15694j, this);
            if (objR != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objR = nVar;
            }
            if (objR == coroutine_suspended) {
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
