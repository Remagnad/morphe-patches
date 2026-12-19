package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13213e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13214h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q1 f13215i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13215i = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b1 b1Var = new b1(this.f13215i, continuation);
        b1Var.f13214h = obj;
        return b1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b1) create((AddFolderItemEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object objR;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13213e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            AddFolderItemEventData addFolderItemEventData = (AddFolderItemEventData) this.f13214h;
            q1 q1Var = this.f13215i;
            LogTagBuildersKt.info(q1Var, "setAddFolderItemEventHandler");
            HotseatViewModel hotseatViewModelK = q1Var.k();
            this.f13213e = 1;
            if (!hotseatViewModelK.f7000o.isHomeOnlySpace() ? (objR = hotseatViewModelK.r(addFolderItemEventData, this)) != IntrinsicsKt.getCOROUTINE_SUSPENDED() : (objR = hotseatViewModelK.s(addFolderItemEventData, this)) != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objR = nVar;
            }
            if (objR == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
