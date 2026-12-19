package ka;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.HideAppsSharedEventData;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16381e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16382h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16382h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        v0 v0Var = new v0(this.f16382h, continuation);
        v0Var.f16381e = obj;
        return v0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        v0 v0Var = (v0) create((HideAppsSharedEventData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        v0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HideAppsSharedEventData hideAppsSharedEventData = (HideAppsSharedEventData) this.f16381e;
        y1 y1Var = this.f16382h;
        y1Var.h().Q(hideAppsSharedEventData.getHiddenType(), hideAppsSharedEventData.getHideItems());
        ApplistViewModel applistViewModelH = y1Var.h();
        HiddenType hiddenType = hideAppsSharedEventData.getHiddenType();
        List<ComponentKey> showItems = hideAppsSharedEventData.getShowItems();
        applistViewModelH.getClass();
        gi.k.m(hiddenType, "hiddenType");
        gi.k.m(showItems, "showItems");
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModelH), null, null, new ma.e1(applistViewModelH, showItems, hiddenType, null), 3, null);
        return mm.n.f17980a;
    }
}
