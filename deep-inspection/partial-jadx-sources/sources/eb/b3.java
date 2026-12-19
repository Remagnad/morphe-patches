package eb;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9291e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenFullFolderContainer f9292h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b3(OpenFullFolderContainer openFullFolderContainer, Continuation continuation) {
        super(2, continuation);
        this.f9292h = openFullFolderContainer;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b3(this.f9292h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9291e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f9292h.getHoneySharedData(), "CloseFolderBy");
            if (event != null) {
                this.f9291e = 1;
                if (event.emit("2", this) == coroutine_suspended) {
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
