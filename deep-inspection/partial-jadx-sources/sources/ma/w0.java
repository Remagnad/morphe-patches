package ma;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17710e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ha.d f17711h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f17712i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(ha.d dVar, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f17711h = dVar;
        this.f17712i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w0(this.f17711h, this.f17712i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17710e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<FolderItem.RemoveItem> removeItem = this.f17711h.f12936e.getFolderEvent().getRemoveItem();
            FolderItem.RemoveItem removeItem2 = new FolderItem.RemoveItem(this.f17712i.getId(), false, 2, null);
            this.f17710e = 1;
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
