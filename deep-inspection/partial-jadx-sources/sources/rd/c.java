package rd;

import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f21641e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SuggestedAppsViewModel f21642h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(SuggestedAppsViewModel suggestedAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f21642h = suggestedAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f21642h, continuation);
        cVar.f21641e = ((Boolean) obj).booleanValue();
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        this.f21642h.f7171y = this.f21641e;
        return n.f17980a;
    }
}
