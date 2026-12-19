package jc;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15228e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15229h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15230i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15230i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d0 d0Var = new d0(this.f15230i, continuation);
        d0Var.f15229h = obj;
        return d0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((ChangeDialerEventData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15228e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ChangeDialerEventData changeDialerEventData = (ChangeDialerEventData) this.f15229h;
            if (changeDialerEventData.getChangeWorkspaceNeeded()) {
                int value = changeDialerEventData.getValue();
                HotseatViewModel hotseatViewModel = this.f15230i;
                DisplayType displayTypeF = hotseatViewModel.F();
                this.f15228e = 1;
                if (HotseatViewModel.c(hotseatViewModel, value, displayTypeF, this) == coroutine_suspended) {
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
