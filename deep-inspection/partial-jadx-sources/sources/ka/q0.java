package ka;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16347e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16348h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16348h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q0 q0Var = new q0(this.f16348h, continuation);
        q0Var.f16347e = obj;
        return q0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q0 q0Var = (q0) create((BaseItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        q0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f16347e;
        y1 y1Var = this.f16348h;
        ApplistViewModel applistViewModelH = y1Var.h();
        applistViewModelH.getClass();
        gi.k.m(baseItem, ParserConstants.TAG_ITEM);
        ha.c cVar = new ha.c((AppItem) baseItem, -1, -1);
        applistViewModelH.m(applistViewModelH.C, cVar);
        applistViewModelH.f6671n.gotoScreen(AppScreen.Normal.INSTANCE);
        int i6 = cVar.f12931h;
        ga.c cVar2 = y1Var.f16424v;
        if (cVar2 != null) {
            cVar2.f12092h.snapToPage(i6);
            return mm.n.f17980a;
        }
        gi.k.Z("applistContainerBinding");
        throw null;
    }
}
