package f9;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.ArrayList;
import java.util.Iterator;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/* JADX INFO: loaded from: classes.dex */
public final class e2 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f10501e;

    @Inject
    public e2(j jVar) {
        gi.k.m(jVar, "appLaunchHistoryManager");
        this.f10501e = jVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(int i6, int i10, Continuation continuation) {
        d2 d2Var;
        if (continuation instanceof d2) {
            d2Var = (d2) continuation;
            int i11 = d2Var.f10495i;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                d2Var.f10495i = i11 - Integer.MIN_VALUE;
            } else {
                d2Var = new d2(this, continuation);
            }
        } else {
            d2Var = new d2(this, continuation);
        }
        Object objB = d2Var.f10493e;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = d2Var.f10495i;
        if (i12 == 0) {
            uh.a.l0(objB);
            d2Var.f10495i = 1;
            objB = this.f10501e.b(i6 * i10, d2Var);
            if (objB == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(objB);
        }
        Iterable iterable = (Iterable) objB;
        ArrayList arrayList = new ArrayList(cn.n.u0(iterable, 10));
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            arrayList.add((ComponentKey) ((mm.f) it.next()).f17966e);
        }
        return arrayList;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SuggestedAppManager";
    }
}
