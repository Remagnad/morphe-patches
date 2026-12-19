package nb;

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
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ PairAppsItem f18135e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f18136h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(PairAppsItem pairAppsItem, f fVar, Continuation continuation) {
        super(2, continuation);
        this.f18135e = pairAppsItem;
        this.f18136h = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f18135e, this.f18136h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((CoroutineScope) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        MutableLiveData<x0.h> supplier = this.f18135e.getSupplier();
        PairAppsItem pairAppsItem = this.f18135e;
        f fVar = this.f18136h;
        fVar.getClass();
        Context context = fVar.f18137h.getContext();
        IconSource iconSource = fVar.f18142m.getIconSource();
        T value = fVar.f18138i.getValue();
        gi.k.j(value);
        supplier.setValue(new PairAppsIconSupplier(context, pairAppsItem, iconSource, ((IconStyle) value).getIconSize(), null, 16, null));
        return n.f17980a;
    }
}
