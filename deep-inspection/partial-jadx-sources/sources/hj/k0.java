package hj;

import android.view.View;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PairAppsItem f13755e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f13756h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13757i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(PairAppsItem pairAppsItem, m0 m0Var, View view, Continuation continuation) {
        super(2, continuation);
        this.f13755e = pairAppsItem;
        this.f13756h = m0Var;
        this.f13757i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k0(this.f13755e, this.f13756h, this.f13757i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        PairAppsItem pairAppsItem = this.f13755e;
        pairAppsItem.getSupplier().setValue(m0.c(this.f13756h, pairAppsItem, this.f13757i));
        return mm.n.f17980a;
    }
}
