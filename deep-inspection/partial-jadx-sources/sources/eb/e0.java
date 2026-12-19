package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9351e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9352h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9352h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f9352h, continuation);
        e0Var.f9351e = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e0 e0Var = (e0) create((BaseItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f9351e;
        hb.i0 i0VarN = this.f9352h.n();
        i0VarN.getClass();
        gi.k.m(baseItem, "itemToRemove");
        Iterator<T> it = i0VarN.f13073k.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((cb.n) next).d().getId() == baseItem.getId()));
        cb.n nVar = (cb.n) next;
        if (nVar != null) {
            LogTagBuildersKt.info(i0VarN, "removed: " + nVar + " " + i0VarN.d0());
            i0VarN.f13071j.remove(nVar);
            i0VarN.R().c(nVar, "remove from app");
            hb.i0.Z0(i0VarN, uh.a.O(nVar));
            i0VarN.f13084p0.invoke(uh.a.O(nVar.c().getPackageName()));
        }
        return mm.n.f17980a;
    }
}
