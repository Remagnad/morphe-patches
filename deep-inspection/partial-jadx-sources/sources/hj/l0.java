package hj;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PairAppsItem f13760e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f13761h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(PairAppsItem pairAppsItem, m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f13760e = pairAppsItem;
        this.f13761h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l0(this.f13760e, this.f13761h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l0 l0Var = (l0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        m0 m0Var = this.f13761h;
        PairAppsItem pairAppsItem = this.f13760e;
        pairAppsItem.setIcon(new MutableLiveData<>(m0.c(m0Var, pairAppsItem, null).get()));
        return mm.n.f17980a;
    }
}
