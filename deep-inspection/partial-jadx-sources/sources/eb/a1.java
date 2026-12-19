package eb;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9269e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9270h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FolderItem f9271i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(hb.i0 i0Var, FolderItem folderItem, Continuation continuation) {
        super(2, continuation);
        this.f9270h = i0Var;
        this.f9271i = folderItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a1(this.f9270h, this.f9271i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9269e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f9270h.X(), "RemoveFolder");
            if (event != null) {
                FolderItem folderItem = this.f9271i;
                gi.k.l(folderItem, "it");
                this.f9269e = 1;
                if (event.emit(folderItem, this) == coroutine_suspended) {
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
