package jc;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15317e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15318h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15319i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15319i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f15319i, continuation);
        l0Var.f15318h = obj;
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l0) create((PackageOperation) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15317e;
        mm.n nVar = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.f15318h;
            HotseatViewModel hotseatViewModel = this.f15319i;
            if (!((Boolean) hotseatViewModel.f6991j0.getValue()).booleanValue()) {
                HoneyState honeyState = hotseatViewModel.f6999n0;
                if (!(honeyState instanceof HomeScreen.Edit ? true : gi.k.d(honeyState, HomeScreen.Drag.INSTANCE) ? true : gi.k.d(honeyState, HomeScreen.Grid.INSTANCE))) {
                    this.f15317e = 1;
                    if (HotseatViewModel.m(hotseatViewModel, packageOperation, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
            hotseatViewModel.f6990j.pendingPackageOperation(packageOperation);
            return nVar;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        uh.a.l0(obj);
        return nVar;
    }
}
