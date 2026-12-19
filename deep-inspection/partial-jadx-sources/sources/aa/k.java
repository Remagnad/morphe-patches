package aa;

import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ InputViewModel f288e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f289h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(InputViewModel inputViewModel, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f288e = inputViewModel;
        this.f289h = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f288e, this.f289h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        InputViewModel inputViewModel = this.f288e;
        inputViewModel.f6352n.setValue(Boxing.boxBoolean((this.f289h || inputViewModel.f6357s.f11638a) ? false : true));
        return mm.n.f17980a;
    }
}
