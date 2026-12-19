package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13042e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13043h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13043h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e0 e0Var = new e0(this.f13043h, continuation);
        e0Var.f13042e = obj;
        return e0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e0 e0Var = (e0) create((FolderItem.RemoveItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        FolderItem.RemoveItem removeItem = (FolderItem.RemoveItem) this.f13042e;
        i0 i0Var = this.f13043h;
        Iterator<T> it = i0Var.f13071j.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((cb.n) next).d().getId() == removeItem.getId()));
        cb.n nVar = (cb.n) next;
        if (nVar != null) {
            LogTagBuildersKt.info(i0Var, "setRemoveItemFlow " + nVar + " " + i0Var.d0());
            i0Var.f13071j.remove(nVar);
            if (removeItem.getRemoveDb()) {
                i0Var.R().c(nVar, "removeItemFlow");
            }
            i0Var.c1(true);
        }
        return mm.n.f17980a;
    }
}
