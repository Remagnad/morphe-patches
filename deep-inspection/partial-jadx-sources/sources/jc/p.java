package jc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15354e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ fc.f f15355h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f15356i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(fc.f fVar, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f15355h = fVar;
        this.f15356i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f15355h, this.f15356i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15354e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = this.f15355h.f10981j.getFolderEvent().getAddItemToLastRank();
            FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(this.f15356i, true, true, false, false, 24, null);
            this.f15354e = 1;
            if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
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
