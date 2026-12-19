package o9;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ k0 f18733a;

    public u(k0 k0Var) {
        this.f18733a = k0Var;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public final Object a(List list, Continuation continuation) throws Throwable {
        t tVar;
        k0 k0Var;
        Mutex mutex;
        List list2;
        Mutex mutex2;
        if (continuation instanceof t) {
            tVar = (t) continuation;
            int i6 = tVar.f18732l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                tVar.f18732l = i6 - Integer.MIN_VALUE;
            } else {
                tVar = new t(this, continuation);
            }
        } else {
            tVar = new t(this, continuation);
        }
        Object obj = tVar.f18730j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = tVar.f18732l;
        mm.n nVar = mm.n.f17980a;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                String strConcat = "onRemoved: ".concat(nm.m.M0(list, ",", null, null, j8.j0.E, 30));
                k0Var = this.f18733a;
                LogTagBuildersKt.info(k0Var, strConcat);
                mutex = k0Var.f18692q;
                list2 = list;
                tVar.f18727e = list2;
                tVar.f18728h = mutex;
                tVar.f18729i = k0Var;
                tVar.f18732l = 1;
                if (mutex.lock(null, tVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    if (i10 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    mutex2 = (Mutex) tVar.f18727e;
                    try {
                        uh.a.l0(obj);
                        mutex = mutex2;
                        mutex.unlock(null);
                        return nVar;
                    } catch (Throwable th2) {
                        th = th2;
                        mutex2.unlock(null);
                        throw th;
                    }
                }
                k0Var = tVar.f18729i;
                Mutex mutex3 = tVar.f18728h;
                List list3 = (List) tVar.f18727e;
                uh.a.l0(obj);
                mutex = mutex3;
                list2 = list3;
            }
            p pVar = k0Var.f18688m;
            if (pVar != null) {
                ArrayList arrayList = new ArrayList(cn.n.u0(list2, 10));
                Iterator it = list2.iterator();
                while (it.hasNext()) {
                    arrayList.add(((l9.a) it.next()).f16767a.e());
                }
                ArrayList arrayListV0 = cn.n.v0(arrayList);
                tVar.f18727e = mutex;
                tVar.f18728h = null;
                tVar.f18729i = null;
                tVar.f18732l = 2;
                pVar.c(arrayListV0);
                if (nVar == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutex2 = mutex;
                mutex = mutex2;
            } else {
                nVar = null;
            }
            mutex.unlock(null);
            return nVar;
        } catch (Throwable th3) {
            th = th3;
            mutex2 = mutex;
            mutex2.unlock(null);
            throw th;
        }
    }
}
