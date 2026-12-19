package aa;

import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ InputViewModel f290e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f291h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(InputViewModel inputViewModel, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f290e = inputViewModel;
        this.f291h = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f290e, this.f291h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        InputViewModel inputViewModel = this.f290e;
        inputViewModel.f6350l.setValue(Boxing.boxBoolean((this.f291h || inputViewModel.f6357s.f11638a) ? false : true));
        return mm.n.f17980a;
    }
}
