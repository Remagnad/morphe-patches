package jc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15251e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ fc.i f15252h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f15253i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(fc.i iVar, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f15252h = iVar;
        this.f15253i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f15252h, this.f15253i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15251e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<FolderItem.RemoveItem> removeItem = ((fc.f) this.f15252h).f10981j.getFolderEvent().getRemoveItem();
            FolderItem.RemoveItem removeItem2 = new FolderItem.RemoveItem(this.f15253i.getId(), false, 2, null);
            this.f15251e = 1;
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
