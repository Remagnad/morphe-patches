package hc;

import android.view.View;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h0 f13491e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PairAppsItem f13492h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f13493i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(h0 h0Var, PairAppsItem pairAppsItem, View view, Continuation continuation) {
        super(2, continuation);
        this.f13491e = h0Var;
        this.f13492h = pairAppsItem;
        this.f13493i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f13491e, this.f13492h, this.f13493i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        t tVar = (t) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        tVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        h0 h0Var = this.f13491e;
        fc.m mVar = (fc.m) h0Var.f13301h.K().getValue();
        if (mVar != null) {
            View view = this.f13493i;
            PairAppsItem pairAppsItem = this.f13492h;
            pairAppsItem.getSupplier().setValue(new PairAppsIconSupplier(h0Var.f13300e.getContext(), pairAppsItem, h0Var.f13304k.getIconSource(), mVar.f11011i.getIconSize(), view));
        }
        return mm.n.f17980a;
    }
}
