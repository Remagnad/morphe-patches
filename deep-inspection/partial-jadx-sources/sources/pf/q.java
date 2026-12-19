package pf;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20234e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20235h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f20236i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(lf.i0 i0Var, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f20235h = i0Var;
        this.f20236i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f20235h, this.f20236i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20234e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<FolderItem.RemoveItem> removeItem = ((lf.d0) this.f20235h).f16911m.getFolderEvent().getRemoveItem();
            FolderItem.RemoveItem removeItem2 = new FolderItem.RemoveItem(this.f20236i.getId(), false, 2, null);
            this.f20234e = 1;
            if (removeItem.emit(removeItem2, this) == coroutine_suspended) {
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
