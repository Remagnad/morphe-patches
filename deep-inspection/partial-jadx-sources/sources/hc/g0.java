package hc;

import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13283e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderItem f13284h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FolderItem f13285i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(FolderItem folderItem, FolderItem folderItem2, Continuation continuation) {
        super(2, continuation);
        this.f13284h = folderItem;
        this.f13285i = folderItem2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g0(this.f13284h, this.f13285i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13283e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow<FolderItem> updateColor = this.f13284h.getFolderEvent().getUpdateColor();
            this.f13283e = 1;
            if (updateColor.emit(this.f13285i, this) == coroutine_suspended) {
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
