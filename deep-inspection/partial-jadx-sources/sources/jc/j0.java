package jc;

import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15300e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15301h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15301h = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j0 j0Var = new j0(this.f15301h, continuation);
        j0Var.f15300e = obj;
        return j0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j0 j0Var = (j0) create((HomeUpDataSource.IconViewData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        j0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f15301h.f6979a0.setValue(Boxing.boxFloat(((HomeUpDataSource.IconViewData) this.f15300e).getSizeScale()));
        return mm.n.f17980a;
    }
}
