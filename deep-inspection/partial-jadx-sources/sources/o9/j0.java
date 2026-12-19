package o9;

import c9.w0;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l9.a f18676e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18677h;

    public j0(l9.a aVar, k0 k0Var) {
        this.f18676e = aVar;
        this.f18677h = k0Var;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(w0 w0Var, Continuation continuation) throws Throwable {
        i0 i0Var;
        int i6;
        w0 w0Var2;
        Mutex mutex;
        k0 k0Var;
        int i10;
        Throwable th2;
        Mutex mutex2;
        if (continuation instanceof i0) {
            i0Var = (i0) continuation;
            int i11 = i0Var.f18672m;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                i0Var.f18672m = i11 - Integer.MIN_VALUE;
            } else {
                i0Var = new i0(this, continuation);
            }
        } else {
            i0Var = new i0(this, continuation);
        }
        i0 i0Var2 = i0Var;
        Object obj = i0Var2.f18670k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = i0Var2.f18672m;
        mm.n nVar = mm.n.f17980a;
        try {
            if (i12 == 0) {
                uh.a.l0(obj);
                l9.a aVar = this.f18676e;
                aVar.f16768b = true;
                k0 k0Var2 = this.f18677h;
                if (!k0Var2.f18690o.contains(w0Var.f4268a)) {
                    LogTagBuildersKt.info(k0Var2, "dispatchWorker: skipped watch=" + aVar.f16767a.f11732e + " " + k0Var2.f18690o);
                    return nVar;
                }
                List list = k0Var2.f18689n;
                if (!(list instanceof Collection) || !list.isEmpty()) {
                    Iterator it = list.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            i6 = 0;
                            break;
                        }
                        if (!((l9.a) it.next()).f16768b) {
                            i6 = 1;
                            break;
                        }
                    }
                } else {
                    i6 = 0;
                    break;
                }
                i0Var2.f18666e = w0Var;
                Mutex mutex3 = k0Var2.f18692q;
                i0Var2.f18667h = mutex3;
                i0Var2.f18668i = k0Var2;
                i0Var2.f18669j = i6;
                i0Var2.f18672m = 1;
                if (mutex3.lock(null, i0Var2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                w0Var2 = w0Var;
                mutex = mutex3;
                int i13 = i6;
                k0Var = k0Var2;
                i10 = i13;
            } else {
                if (i12 != 1) {
                    if (i12 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    mutex2 = (Mutex) i0Var2.f18666e;
                    try {
                        uh.a.l0(obj);
                        mutex = mutex2;
                        mutex.unlock(null);
                        return nVar;
                    } catch (Throwable th3) {
                        th2 = th3;
                        mutex2.unlock(null);
                        throw th2;
                    }
                }
                i10 = i0Var2.f18669j;
                k0 k0Var3 = i0Var2.f18668i;
                Mutex mutex4 = i0Var2.f18667h;
                w0Var2 = (w0) i0Var2.f18666e;
                uh.a.l0(obj);
                k0Var = k0Var3;
                mutex = mutex4;
            }
            p pVar = k0Var.f18688m;
            if (pVar != null) {
                boolean z2 = i10 != 0;
                List list2 = k0Var.f18690o;
                int i14 = k0Var.f18693r;
                i0Var2.f18666e = mutex;
                i0Var2.f18667h = null;
                i0Var2.f18668i = null;
                i0Var2.f18672m = 2;
                if (pVar.b(w0Var2, z2, list2, i14, i0Var2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutex2 = mutex;
                mutex = mutex2;
            } else {
                nVar = null;
            }
            mutex.unlock(null);
            return nVar;
        } catch (Throwable th4) {
            Mutex mutex5 = mutex;
            th2 = th4;
            mutex2 = mutex5;
            mutex2.unlock(null);
            throw th2;
        }
    }
}
