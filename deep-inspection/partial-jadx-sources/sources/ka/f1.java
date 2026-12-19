package ka;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16258h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16258h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f1 f1Var = new f1(this.f16258h, continuation);
        f1Var.f16257e = obj;
        return f1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f1 f1Var = (f1) create((BaseItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f16257e;
        ApplistViewModel applistViewModelH = this.f16258h.h();
        applistViewModelH.getClass();
        gi.k.m(baseItem, "itemToRemove");
        Iterator<T> it = applistViewModelH.D.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((ha.e) next).c().getId() == baseItem.getId()));
        ha.e eVar = (ha.e) next;
        if (eVar != null) {
            ApplistViewModel.s0(applistViewModelH, uh.a.O(eVar), new ma.l(applistViewModelH, 4), 6);
        }
        return mm.n.f17980a;
    }
}
