package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15396e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f15397h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15398i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15398i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s0(this.f15398i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        HotseatViewModel hotseatViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15397h;
        if (i6 == 0) {
            uh.a.l0(obj);
            HotseatViewModel hotseatViewModel2 = this.f15398i;
            mm.f fVar = hotseatViewModel2.f6982d0;
            if (fVar != null) {
                this.f15396e = hotseatViewModel2;
                this.f15397h = 1;
                if (hotseatViewModel2.f6981c0.emit(fVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                hotseatViewModel = hotseatViewModel2;
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        hotseatViewModel = this.f15396e;
        uh.a.l0(obj);
        hotseatViewModel.f6982d0 = null;
        return mm.n.f17980a;
    }
}
