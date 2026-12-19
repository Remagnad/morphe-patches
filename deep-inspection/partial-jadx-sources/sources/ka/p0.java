package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16323e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f16324h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ y1 f16325i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16325i = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p0 p0Var = new p0(this.f16325i, continuation);
        p0Var.f16324h = obj;
        return p0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((AddFolderItemEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16323e;
        if (i6 == 0) {
            uh.a.l0(obj);
            AddFolderItemEventData addFolderItemEventData = (AddFolderItemEventData) this.f16324h;
            y1 y1Var = this.f16325i;
            LogTagBuildersKt.info(y1Var, "setAddFolderItemEventHandler");
            ApplistViewModel applistViewModelH = y1Var.h();
            this.f16323e = 1;
            if (applistViewModelH.l(addFolderItemEventData, this) == coroutine_suspended) {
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
