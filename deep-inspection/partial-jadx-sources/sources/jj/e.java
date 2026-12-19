package jj;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15659e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15660h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeItem f15661i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(AppsEdgeViewModel appsEdgeViewModel, AppsEdgeItem appsEdgeItem, Continuation continuation) {
        super(2, continuation);
        this.f15660h = appsEdgeViewModel;
        this.f15661i = appsEdgeItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f15660h, this.f15661i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15659e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15660h.f7774n, "DeleteFavorite");
            if (event != null) {
                Integer numBoxInt = Boxing.boxInt(this.f15661i.getItem().getId());
                this.f15659e = 1;
                if (event.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
