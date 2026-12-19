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
public final class g0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l9.a f18652e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ k0 f18653h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.y f18654i;

    public g0(l9.a aVar, k0 k0Var, kotlin.jvm.internal.y yVar) {
        this.f18652e = aVar;
        this.f18653h = k0Var;
        this.f18654i = yVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(w0 w0Var, Continuation continuation) throws Throwable {
        f0 f0Var;
        k0 k0Var;
        int i6;
        w0 w0Var2;
        g0 g0Var;
        int i10;
        Mutex mutex;
        Throwable th2;
        Mutex mutex2;
        g0 g0Var2;
        w0 w0Var3;
        if (continuation instanceof f0) {
            f0Var = (f0) continuation;
            int i11 = f0Var.f18651n;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                f0Var.f18651n = i11 - Integer.MIN_VALUE;
            } else {
                f0Var = new f0(this, continuation);
            }
        } else {
            f0Var = new f0(this, continuation);
        }
        f0 f0Var2 = f0Var;
        Object obj = f0Var2.f18649l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = f0Var2.f18651n;
        boolean z2 = true;
        try {
            if (i12 == 0) {
                uh.a.l0(obj);
                l9.a aVar = this.f18652e;
                aVar.f16768b = true;
                long jCurrentTimeMillis = System.currentTimeMillis() - this.f18654i.f16618e;
                g9.f0 f0Var3 = aVar.f16767a;
                String str = f0Var3.f11732e;
                k0Var = this.f18653h;
                LogTagBuildersKt.info(k0Var, "dispatchWorker: [E] " + jCurrentTimeMillis + " work=" + str + " state=" + k0Var.f18693r);
                if (k0Var.f18690o.contains(w0Var.f4268a)) {
                    List list = k0Var.f18689n;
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
                    f0Var2.f18644e = this;
                    f0Var2.f18645h = w0Var;
                    Mutex mutex3 = k0Var.f18692q;
                    f0Var2.f18646i = mutex3;
                    f0Var2.f18647j = k0Var;
                    f0Var2.f18648k = i6;
                    f0Var2.f18651n = 1;
                    if (mutex3.lock(null, f0Var2) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    w0Var2 = w0Var;
                    g0Var = this;
                    i10 = i6;
                    mutex = mutex3;
                } else {
                    String str2 = f0Var3.f11732e;
                    int size = w0Var.f4272e.size();
                    List list2 = k0Var.f18690o;
                    StringBuilder sbU = android.support.v4.media.e.u("dispatchWorker: [skip] work=", str2, "  contents=", size, " ");
                    sbU.append(list2);
                    LogTagBuildersKt.info(k0Var, sbU.toString());
                }
                return mm.n.f17980a;
            }
            if (i12 != 1) {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                mutex2 = f0Var2.f18646i;
                w0Var3 = f0Var2.f18645h;
                g0Var2 = f0Var2.f18644e;
                try {
                    uh.a.l0(obj);
                    mutex = mutex2;
                    w0Var2 = w0Var3;
                    g0Var = g0Var2;
                    mutex.unlock(null);
                    LogTagBuildersKt.info(g0Var.f18653h, "dispatchWorker: [emit] " + (System.currentTimeMillis() - g0Var.f18654i.f16618e) + " work=" + g0Var.f18652e.f16767a.f11732e + " contents=" + w0Var2.f4272e.size());
                    return mm.n.f17980a;
                } catch (Throwable th3) {
                    th2 = th3;
                    mutex2.unlock(null);
                    throw th2;
                }
            }
            i10 = f0Var2.f18648k;
            k0 k0Var2 = f0Var2.f18647j;
            Mutex mutex4 = f0Var2.f18646i;
            w0 w0Var4 = f0Var2.f18645h;
            g0 g0Var3 = f0Var2.f18644e;
            uh.a.l0(obj);
            k0Var = k0Var2;
            mutex = mutex4;
            w0Var2 = w0Var4;
            g0Var = g0Var3;
            p pVar = k0Var.f18688m;
            if (pVar != null) {
                if (i10 == 0) {
                    z2 = false;
                }
                List list3 = k0Var.f18690o;
                int i13 = k0Var.f18693r;
                f0Var2.f18644e = g0Var;
                f0Var2.f18645h = w0Var2;
                f0Var2.f18646i = mutex;
                f0Var2.f18647j = null;
                f0Var2.f18651n = 2;
                if (pVar.b(w0Var2, z2, list3, i13, f0Var2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                g0Var2 = g0Var;
                mutex2 = mutex;
                w0Var3 = w0Var2;
                mutex = mutex2;
                w0Var2 = w0Var3;
                g0Var = g0Var2;
            }
            mutex.unlock(null);
            LogTagBuildersKt.info(g0Var.f18653h, "dispatchWorker: [emit] " + (System.currentTimeMillis() - g0Var.f18654i.f16618e) + " work=" + g0Var.f18652e.f16767a.f11732e + " contents=" + w0Var2.f4272e.size());
            return mm.n.f17980a;
        } catch (Throwable th4) {
            th2 = th4;
            mutex2 = mutex;
            mutex2.unlock(null);
            throw th2;
        }
    }
}
