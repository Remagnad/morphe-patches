package hb;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class t0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13155e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13156h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13156h = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t0(this.f13156h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13155e;
        int i10 = 1;
        if (i6 == 0) {
            uh.a.l0(obj);
            FolderViewModel folderViewModel = this.f13156h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent(folderViewModel.G0, "RemoveFromHome");
            if (event == null) {
                return mm.n.f17980a;
            }
            q0 q0Var = new q0(folderViewModel, i10);
            this.f13155e = 1;
            if (event.collect(q0Var, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new androidx.fragment.app.y();
    }
}
