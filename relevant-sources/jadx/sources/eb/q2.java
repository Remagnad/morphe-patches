package eb;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.iconview.PairAppsIconSupplier;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ cb.l f9528e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r2 f9529h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f9530i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q2(cb.l lVar, r2 r2Var, View view, Continuation continuation) {
        super(2, continuation);
        this.f9528e = lVar;
        this.f9529h = r2Var;
        this.f9530i = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q2(this.f9528e, this.f9529h, this.f9530i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q2 q2Var = (q2) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q2Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        cb.l lVar = this.f9528e;
        MutableLiveData<x0.h> supplier = lVar.f4436e.getSupplier();
        r2 r2Var = this.f9529h;
        Context context = r2Var.f9546h.getContext();
        PairAppsItem pairAppsItem = lVar.f4436e;
        IconSource iconSource = r2Var.f9548j.getIconSource();
        IconStyle iconStyle = r2Var.f9545e.I;
        supplier.setValue(new PairAppsIconSupplier(context, pairAppsItem, iconSource, iconStyle != null ? iconStyle.getIconSize() : 0, null, 16, null));
        PairAppsItem pairAppsItem2 = lVar.f4436e;
        x0.h value = pairAppsItem2.getSupplier().getValue();
        Drawable drawable = value != null ? (Drawable) value.get() : null;
        View view = this.f9530i;
        gi.k.k(view, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        ((IconView) view).setIcon(drawable);
        pairAppsItem2.getIcon().setValue(drawable);
        return mm.n.f17980a;
    }
}
