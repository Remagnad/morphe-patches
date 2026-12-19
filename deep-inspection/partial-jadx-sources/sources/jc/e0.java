package jc;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15246e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15247h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15248i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15248i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f15248i, continuation);
        e0Var.f15247h = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e0) create((Integer) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15246e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Integer num = (Integer) this.f15247h;
            if (num != null) {
                int iIntValue = num.intValue();
                HotseatViewModel hotseatViewModel = this.f15248i;
                if (hotseatViewModel.f7004q.needToChangeDialer(iIntValue, hotseatViewModel.F())) {
                    hotseatViewModel.f7004q.saveCurrentSetDialerPref(iIntValue, hotseatViewModel.F());
                    DisplayType displayTypeF = hotseatViewModel.F();
                    this.f15246e = 1;
                    if (HotseatViewModel.p(hotseatViewModel, iIntValue, displayTypeF, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
