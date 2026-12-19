package ac;

import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ HomeGridViewModel f351e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(HomeGridViewModel homeGridViewModel, Continuation continuation) {
        super(2, continuation);
        this.f351e = homeGridViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f351e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((String) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f351e.c();
        return n.f17980a;
    }
}
