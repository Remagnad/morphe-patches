package hj;

import android.content.Context;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PairAppsItem f13792e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f13793h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(PairAppsItem pairAppsItem, r0 r0Var, Continuation continuation) {
        super(2, continuation);
        this.f13792e = pairAppsItem;
        this.f13793h = r0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q0(this.f13792e, this.f13793h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q0 q0Var = (q0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        MutableLiveData<x0.h> supplier = this.f13792e.getSupplier();
        PairAppsItem pairAppsItem = this.f13792e;
        r0 r0Var = this.f13793h;
        r0Var.getClass();
        Context context = r0Var.f13797h.getContext();
        IconSource iconSource = r0Var.f13801l.getIconSource();
        T value = r0Var.f13798i.getValue();
        gi.k.j(value);
        supplier.setValue(new PairAppsIconSupplier(context, pairAppsItem, iconSource, ((IconStyle) value).getIconSize(), null, 16, null));
        return mm.n.f17980a;
    }
}
