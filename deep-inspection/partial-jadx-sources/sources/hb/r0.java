package hb;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13147e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderViewModel f13148h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(FolderViewModel folderViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13148h = folderViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r0(this.f13148h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13147e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FolderViewModel folderViewModel = this.f13148h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent(folderViewModel.G0, "HideApps");
            if (event == null) {
                return mm.n.f17980a;
            }
            q0 q0Var = new q0(folderViewModel, 0);
            this.f13147e = 1;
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
