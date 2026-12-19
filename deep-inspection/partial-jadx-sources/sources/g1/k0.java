package g1;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CompletableDeferred;
import kotlinx.coroutines.CompletableDeferredKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements h {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final LinkedHashSet f11496k = new LinkedHashSet();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final Object f11497l = new Object();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final um.a f11498a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f11499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final b f11500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CoroutineScope f11501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Flow f11502e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f11503f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final mm.j f11504g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MutableStateFlow f11505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public List f11506i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final w8.h0 f11507j;

    public k0(y yVar, List list, qh.a aVar, CoroutineScope coroutineScope) {
        qh.a aVar2 = qh.a.f20937i;
        this.f11498a = yVar;
        this.f11499b = aVar2;
        this.f11500c = aVar;
        this.f11501d = coroutineScope;
        this.f11502e = FlowKt.flow(new x(this, null));
        this.f11503f = ".tmp";
        this.f11504g = gi.k.G(new y(0, this));
        this.f11505h = StateFlowKt.MutableStateFlow(m0.f11515a);
        this.f11506i = nm.m.W0(list);
        this.f11507j = new w8.h0(coroutineScope, new androidx.compose.ui.platform.e(2, this), new s(this, null));
    }

    /* JADX WARN: Code duplicated, block: B:67:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [g1.k0, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r8v16 */
    /* JADX WARN: Type inference failed for: r8v17 */
    /* JADX WARN: Type inference failed for: r8v18 */
    /* JADX WARN: Type inference failed for: r8v19 */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v6 */
    /* JADX WARN: Type inference failed for: r8v8, types: [kotlinx.coroutines.CompletableDeferred] */
    /* JADX WARN: Type inference failed for: r9v11 */
    /* JADX WARN: Type inference failed for: r9v6, types: [g1.k0] */
    /* JADX WARN: Type inference failed for: r9v9 */
    public static final Object b(k0 k0Var, o oVar, Continuation continuation) {
        z zVar;
        o oVar2;
        CompletableDeferred completableDeferred;
        ?? r10;
        CompletableDeferred completableDeferred2;
        ?? r11;
        k0Var.getClass();
        if (continuation instanceof z) {
            zVar = (z) continuation;
            int i6 = zVar.f11554l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                zVar.f11554l = i6 - Integer.MIN_VALUE;
            } else {
                zVar = new z(k0Var, continuation);
            }
        } else {
            zVar = new z(k0Var, continuation);
        }
        Object objN = zVar.f11552j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = zVar.f11554l;
        boolean z2 = true;
        if (i10 != 0) {
            try {
                if (i10 != 1) {
                    if (i10 == 2) {
                        CompletableDeferred completableDeferred3 = zVar.f11551i;
                        k0 k0Var2 = zVar.f11550h;
                        oVar2 = (o) zVar.f11549e;
                        uh.a.l0(objN);
                        completableDeferred2 = completableDeferred3;
                        r10 = k0Var2;
                        try {
                            um.e eVar = oVar2.f11517a;
                            CoroutineContext coroutineContext = oVar2.f11520d;
                            zVar.f11549e = completableDeferred2;
                            zVar.f11550h = null;
                            zVar.f11551i = null;
                            zVar.f11554l = 3;
                            objN = r10.i(coroutineContext, eVar, zVar);
                            r11 = completableDeferred2;
                            if (objN == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            completableDeferred = completableDeferred2;
                            k0Var = completableDeferred;
                            objN = uh.a.n(th);
                            r11 = k0Var;
                        }
                    } else if (i10 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                }
                CompletableDeferred completableDeferred4 = (CompletableDeferred) zVar.f11549e;
                uh.a.l0(objN);
                r11 = completableDeferred4;
            } catch (Throwable th3) {
                th = th3;
                objN = uh.a.n(th);
                r11 = k0Var;
            }
        } else {
            uh.a.l0(objN);
            CompletableDeferred completableDeferred5 = oVar.f11518b;
            try {
                l0 l0Var = (l0) k0Var.f11505h.getValue();
                if (l0Var instanceof c) {
                    um.e eVar2 = oVar.f11517a;
                    CoroutineContext coroutineContext2 = oVar.f11520d;
                    zVar.f11549e = completableDeferred5;
                    zVar.f11554l = 1;
                    Object objI = k0Var.i(coroutineContext2, eVar2, zVar);
                    if (objI == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    objN = objI;
                    r11 = completableDeferred5;
                } else {
                    if (!(l0Var instanceof j)) {
                        z2 = l0Var instanceof m0;
                    }
                    if (!z2) {
                        if (l0Var instanceof i) {
                            throw ((i) l0Var).f11484a;
                        }
                        throw new androidx.fragment.app.y();
                    }
                    if (l0Var != oVar.f11519c) {
                        throw ((j) l0Var).f11488a;
                    }
                    zVar.f11549e = oVar;
                    zVar.f11550h = k0Var;
                    zVar.f11551i = completableDeferred5;
                    zVar.f11554l = 2;
                    if (k0Var.e(zVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    oVar2 = oVar;
                    r10 = k0Var;
                    completableDeferred2 = completableDeferred5;
                    um.e eVar3 = oVar2.f11517a;
                    CoroutineContext coroutineContext3 = oVar2.f11520d;
                    zVar.f11549e = completableDeferred2;
                    zVar.f11550h = null;
                    zVar.f11551i = null;
                    zVar.f11554l = 3;
                    objN = r10.i(coroutineContext3, eVar3, zVar);
                    r11 = completableDeferred2;
                    if (objN == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } catch (Throwable th4) {
                th = th4;
                completableDeferred = completableDeferred5;
                k0Var = completableDeferred;
                objN = uh.a.n(th);
                r11 = k0Var;
                CompletableDeferredKt.completeWith(r11, objN);
                return mm.n.f17980a;
            }
        }
        CompletableDeferredKt.completeWith(r11, objN);
        return mm.n.f17980a;
    }

    @Override // g1.h
    public final Object a(um.e eVar, Continuation continuation) throws Throwable {
        CompletableDeferred completableDeferredCompletableDeferred$default = CompletableDeferredKt.CompletableDeferred$default(null, 1, null);
        this.f11507j.y(new o(eVar, completableDeferredCompletableDeferred$default, (l0) this.f11505h.getValue(), continuation.getContext()));
        return completableDeferredCompletableDeferred$default.await(continuation);
    }

    public final File c() {
        return (File) this.f11504g.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:42:0x0103 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:43:0x0104  */
    /* JADX WARN: Code duplicated, block: B:47:0x0113  */
    /* JADX WARN: Code duplicated, block: B:58:0x00e9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:60:? A[LOOP:0: B:34:0x00c9->B:60:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(Continuation continuation) throws a, FileNotFoundException {
        a0 a0Var;
        kotlin.jvm.internal.z zVar;
        k0 k0Var;
        Mutex mutex;
        kotlin.jvm.internal.z zVar2;
        kotlin.jvm.internal.v vVar;
        k0 k0Var2;
        kotlin.jvm.internal.z zVar3;
        c0 c0Var;
        Iterator it;
        Mutex mutex2;
        kotlin.jvm.internal.v vVar2;
        k0 k0Var3;
        um.e eVar;
        if (continuation instanceof a0) {
            a0Var = (a0) continuation;
            int i6 = a0Var.f11430o;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                a0Var.f11430o = i6 - Integer.MIN_VALUE;
            } else {
                a0Var = new a0(this, continuation);
            }
        } else {
            a0Var = new a0(this, continuation);
        }
        Object obj = a0Var.f11428m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = a0Var.f11430o;
        if (i10 != 0) {
            if (i10 == 1) {
                zVar2 = (kotlin.jvm.internal.z) a0Var.f11425j;
                zVar = (kotlin.jvm.internal.z) a0Var.f11424i;
                Mutex mutex3 = (Mutex) a0Var.f11423h;
                k0Var = a0Var.f11422e;
                uh.a.l0(obj);
                mutex = mutex3;
            } else if (i10 == 2) {
                it = a0Var.f11427l;
                c0Var = a0Var.f11426k;
                vVar = (kotlin.jvm.internal.v) a0Var.f11425j;
                zVar3 = (kotlin.jvm.internal.z) a0Var.f11424i;
                mutex = (Mutex) a0Var.f11423h;
                k0Var2 = a0Var.f11422e;
                uh.a.l0(obj);
                while (it.hasNext()) {
                    eVar = (um.e) it.next();
                    a0Var.f11422e = k0Var2;
                    a0Var.f11423h = mutex;
                    a0Var.f11424i = zVar3;
                    a0Var.f11425j = vVar;
                    a0Var.f11426k = c0Var;
                    a0Var.f11427l = it;
                    a0Var.f11430o = 2;
                    if (eVar.invoke(c0Var, a0Var) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                zVar = zVar3;
                mutex2 = mutex;
                k0Var = k0Var2;
                k0Var.f11506i = null;
                a0Var.f11422e = k0Var;
                a0Var.f11423h = zVar;
                a0Var.f11424i = vVar;
                a0Var.f11425j = mutex2;
                a0Var.f11426k = null;
                a0Var.f11427l = null;
                a0Var.f11430o = 3;
                if (mutex2.lock(null, a0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                vVar2 = vVar;
                k0Var3 = k0Var;
            } else {
                if (i10 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                mutex2 = (Mutex) a0Var.f11425j;
                vVar2 = (kotlin.jvm.internal.v) a0Var.f11424i;
                zVar = (kotlin.jvm.internal.z) a0Var.f11423h;
                k0Var3 = a0Var.f11422e;
                uh.a.l0(obj);
            }
            try {
                vVar2.f16615e = true;
                mutex2.unlock(null);
                MutableStateFlow mutableStateFlow = k0Var3.f11505h;
                Object obj2 = zVar.f16619e;
                mutableStateFlow.setValue(new c(obj2 != null ? obj2.hashCode() : 0, obj2));
                return mm.n.f17980a;
            } catch (Throwable th2) {
                mutex2.unlock(null);
                throw th2;
            }
        }
        uh.a.l0(obj);
        MutableStateFlow mutableStateFlow2 = this.f11505h;
        if (!(gi.k.d(mutableStateFlow2.getValue(), m0.f11515a) || (mutableStateFlow2.getValue() instanceof j))) {
            throw new IllegalStateException("Check failed.".toString());
        }
        Mutex mutexMutex$default = MutexKt.Mutex$default(false, 1, null);
        zVar = new kotlin.jvm.internal.z();
        a0Var.f11422e = this;
        a0Var.f11423h = mutexMutex$default;
        a0Var.f11424i = zVar;
        a0Var.f11425j = zVar;
        a0Var.f11430o = 1;
        Object objH = h(a0Var);
        if (objH == coroutine_suspended) {
            return coroutine_suspended;
        }
        k0Var = this;
        mutex = mutexMutex$default;
        zVar2 = zVar;
        obj = objH;
        zVar2.f16619e = obj;
        vVar = new kotlin.jvm.internal.v();
        c0 c0Var2 = new c0(mutex, vVar, zVar, k0Var);
        List list = k0Var.f11506i;
        if (list == null) {
            mutex2 = mutex;
        } else {
            k0Var2 = k0Var;
            zVar3 = zVar;
            c0Var = c0Var2;
            it = list.iterator();
            while (it.hasNext()) {
                eVar = (um.e) it.next();
                a0Var.f11422e = k0Var2;
                a0Var.f11423h = mutex;
                a0Var.f11424i = zVar3;
                a0Var.f11425j = vVar;
                a0Var.f11426k = c0Var;
                a0Var.f11427l = it;
                a0Var.f11430o = 2;
                if (eVar.invoke(c0Var, a0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            zVar = zVar3;
            mutex2 = mutex;
            k0Var = k0Var2;
        }
        k0Var.f11506i = null;
        a0Var.f11422e = k0Var;
        a0Var.f11423h = zVar;
        a0Var.f11424i = vVar;
        a0Var.f11425j = mutex2;
        a0Var.f11426k = null;
        a0Var.f11427l = null;
        a0Var.f11430o = 3;
        if (mutex2.lock(null, a0Var) == coroutine_suspended) {
            return coroutine_suspended;
        }
        vVar2 = vVar;
        k0Var3 = k0Var;
        vVar2.f16615e = true;
        mutex2.unlock(null);
        MutableStateFlow mutableStateFlow3 = k0Var3.f11505h;
        Object obj3 = zVar.f16619e;
        mutableStateFlow3.setValue(new c(obj3 != null ? obj3.hashCode() : 0, obj3));
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v4, types: [java.lang.Object, mm.n] */
    public final Object e(Continuation continuation) {
        d0 d0Var;
        if (continuation instanceof d0) {
            d0Var = (d0) continuation;
            int i6 = d0Var.f11451j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                d0Var.f11451j = i6 - Integer.MIN_VALUE;
            } else {
                d0Var = new d0(this, continuation);
            }
        } else {
            d0Var = new d0(this, continuation);
        }
        Object obj = d0Var.f11449h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = d0Var.f11451j;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                d0Var.f11448e = this;
                d0Var.f11451j = 1;
                if (d(d0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                k0 k0Var = d0Var.f11448e;
                uh.a.l0(obj);
            }
            this = mm.n.f17980a;
            return this;
        } catch (Throwable th2) {
            this.f11505h.setValue(new j(th2));
            throw th2;
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    public final Object f(Continuation continuation) {
        e0 e0Var;
        if (continuation instanceof e0) {
            e0Var = (e0) continuation;
            int i6 = e0Var.f11460j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                e0Var.f11460j = i6 - Integer.MIN_VALUE;
            } else {
                e0Var = new e0(this, continuation);
            }
        } else {
            e0Var = new e0(this, continuation);
        }
        Object obj = e0Var.f11458h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = e0Var.f11460j;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                e0Var.f11457e = this;
                e0Var.f11460j = 1;
                Object objD = d(e0Var);
                this = objD;
                if (objD == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                k0 k0Var = e0Var.f11457e;
                uh.a.l0(obj);
                this = k0Var;
            }
        } catch (Throwable th2) {
            this.f11505h.setValue(new j(th2));
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:39:0x0078  */
    /* JADX WARN: Code duplicated, block: B:41:0x0085  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v11, types: [g1.k0] */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v2, types: [g1.f0] */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r5v0, types: [g1.k0] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3, types: [g1.k0] */
    public final Object g(Continuation continuation) throws FileNotFoundException {
        ?? f0Var;
        FileNotFoundException e3;
        FileInputStream fileInputStream;
        Throwable th2;
        if (continuation instanceof f0) {
            f0 f0Var2 = (f0) continuation;
            int i6 = f0Var2.f11466k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                f0Var2.f11466k = i6 - Integer.MIN_VALUE;
                f0Var = f0Var2;
            } else {
                f0Var = new f0(this, continuation);
            }
        } else {
            f0Var = new f0(this, continuation);
        }
        Object obj = f0Var.f11464i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = f0Var.f11466k;
        boolean z2 = true;
        try {
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                fileInputStream = f0Var.f11463h;
                f0Var = f0Var.f11462e;
                try {
                    uh.a.l0(obj);
                    k9.c.l(fileInputStream, null);
                    return obj;
                } catch (Throwable th3) {
                    th2 = th3;
                    try {
                        throw th2;
                    } catch (Throwable th4) {
                        k9.c.l(fileInputStream, th2);
                        throw th4;
                    }
                }
            }
            uh.a.l0(obj);
            try {
                FileInputStream fileInputStream2 = new FileInputStream(c());
                try {
                    k kVar = this.f11499b;
                    f0Var.f11462e = this;
                    f0Var.f11463h = fileInputStream2;
                    f0Var.f11466k = 1;
                    j1.a aVarZ = ((qh.a) kVar).z(fileInputStream2);
                    if (aVarZ == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    fileInputStream = fileInputStream2;
                    obj = aVarZ;
                    k9.c.l(fileInputStream, null);
                    return obj;
                } catch (Throwable th5) {
                    f0Var = this;
                    fileInputStream = fileInputStream2;
                    th2 = th5;
                    throw th2;
                }
            } catch (FileNotFoundException e10) {
                e3 = e10;
                if (!this.c().exists()) {
                    throw e3;
                }
                ((qh.a) this.f11499b).getClass();
                return new j1.a(z2);
            }
        } catch (FileNotFoundException e11) {
            e3 = e11;
            this = f0Var;
            if (!this.c().exists()) {
                throw e3;
            }
            ((qh.a) this.f11499b).getClass();
            return new j1.a(z2);
        }
    }

    @Override // g1.h
    public final Flow getData() {
        return this.f11502e;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object h(Continuation continuation) throws a, FileNotFoundException {
        g0 g0Var;
        a aVar;
        if (continuation instanceof g0) {
            g0Var = (g0) continuation;
            int i6 = g0Var.f11477k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                g0Var.f11477k = i6 - Integer.MIN_VALUE;
            } else {
                g0Var = new g0(this, continuation);
            }
        } else {
            g0Var = new g0(this, continuation);
        }
        Object objG = g0Var.f11475i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = g0Var.f11477k;
        try {
            if (i10 == 0) {
                uh.a.l0(objG);
                g0Var.f11473e = this;
                g0Var.f11477k = 1;
                objG = g(g0Var);
                if (objG == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    if (i10 == 2) {
                        a aVar2 = (a) g0Var.f11474h;
                        k0 k0Var = (k0) g0Var.f11473e;
                        uh.a.l0(objG);
                        try {
                            g0Var.f11473e = aVar2;
                            g0Var.f11474h = objG;
                            g0Var.f11477k = 3;
                            return k0Var.j(objG, g0Var) == coroutine_suspended ? coroutine_suspended : objG;
                        } catch (IOException e3) {
                            e = e3;
                            aVar = aVar2;
                        }
                    } else {
                        if (i10 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        Object obj = g0Var.f11474h;
                        aVar = (a) g0Var.f11473e;
                        try {
                            uh.a.l0(objG);
                            return obj;
                        } catch (IOException e10) {
                            e = e10;
                        }
                    }
                    k9.c.b(aVar, e);
                    throw aVar;
                }
                this = (k0) g0Var.f11473e;
                uh.a.l0(objG);
            }
            return objG;
        } catch (a e11) {
            b bVar = this.f11500c;
            g0Var.f11473e = this;
            g0Var.f11474h = e11;
            g0Var.f11477k = 2;
            ((qh.a) bVar).getClass();
            throw e11;
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x008f  */
    /* JADX WARN: Code duplicated, block: B:30:0x0094  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object i(CoroutineContext coroutineContext, um.e eVar, Continuation continuation) {
        h0 h0Var;
        k0 k0Var;
        Object obj;
        c cVar;
        k0 k0Var2;
        int iHashCode;
        if (continuation instanceof h0) {
            h0Var = (h0) continuation;
            int i6 = h0Var.f11483l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                h0Var.f11483l = i6 - Integer.MIN_VALUE;
            } else {
                h0Var = new h0(this, continuation);
            }
        } else {
            h0Var = new h0(this, continuation);
        }
        Object obj2 = h0Var.f11481j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = h0Var.f11483l;
        if (i10 != 0) {
            if (i10 == 1) {
                obj = h0Var.f11480i;
                cVar = (c) h0Var.f11479h;
                k0Var = h0Var.f11478e;
                uh.a.l0(obj2);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                obj = h0Var.f11479h;
                k0Var2 = h0Var.f11478e;
                uh.a.l0(obj2);
            }
            MutableStateFlow mutableStateFlow = k0Var2.f11505h;
            if (obj != null) {
                iHashCode = obj.hashCode();
            } else {
                iHashCode = 0;
            }
            mutableStateFlow.setValue(new c(iHashCode, obj));
            return obj;
        }
        uh.a.l0(obj2);
        c cVar2 = (c) this.f11505h.getValue();
        cVar2.a();
        Object obj3 = cVar2.f11439a;
        i0 i0Var = new i0(eVar, obj3, null);
        h0Var.f11478e = this;
        h0Var.f11479h = cVar2;
        h0Var.f11480i = obj3;
        h0Var.f11483l = 1;
        Object objWithContext = BuildersKt.withContext(coroutineContext, i0Var, h0Var);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        k0Var = this;
        obj = obj3;
        obj2 = objWithContext;
        cVar = cVar2;
        cVar.a();
        if (!gi.k.d(obj, obj2)) {
            h0Var.f11478e = k0Var;
            h0Var.f11479h = obj2;
            h0Var.f11480i = null;
            h0Var.f11483l = 2;
            if (k0Var.j(obj2, h0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
            k0Var2 = k0Var;
            obj = obj2;
            MutableStateFlow mutableStateFlow2 = k0Var2.f11505h;
            if (obj != null) {
                iHashCode = obj.hashCode();
            } else {
                iHashCode = 0;
            }
            mutableStateFlow2.setValue(new c(iHashCode, obj));
        }
        return obj;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0015  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v2 */
    /* JADX WARN: Type inference failed for: r10v3, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r10v5, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r10v7 */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2 */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.io.File, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r2v7 */
    /* JADX WARN: Type inference failed for: r9v8, types: [java.lang.StringBuilder] */
    public final Object j(Object obj, Continuation continuation) throws IOException {
        j0 j0Var;
        FileOutputStream fileOutputStream;
        k0 k0Var;
        ?? r10;
        FileOutputStream fileOutputStream2;
        FileOutputStream fileOutputStream3;
        if (continuation instanceof j0) {
            j0Var = (j0) continuation;
            int i6 = j0Var.f11495m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                j0Var.f11495m = i6 - Integer.MIN_VALUE;
            } else {
                j0Var = new j0(this, continuation);
            }
        } else {
            j0Var = new j0(this, continuation);
        }
        ?? file = j0Var.f11493k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = j0Var.f11495m;
        mm.n nVar = mm.n.f17980a;
        try {
            if (i10 == 0) {
                uh.a.l0(file);
                File fileC = c();
                File parentFile = fileC.getCanonicalFile().getParentFile();
                if (parentFile != null) {
                    parentFile.mkdirs();
                    if (!parentFile.isDirectory()) {
                        throw new IOException(gi.k.U(fileC, "Unable to create parent directories of "));
                    }
                }
                file = new File(gi.k.U(this.f11503f, c().getAbsolutePath()));
                fileOutputStream = new FileOutputStream((File) file);
                try {
                    k kVar = this.f11499b;
                    q qVar = new q(fileOutputStream);
                    j0Var.f11489e = this;
                    j0Var.f11490h = file;
                    j0Var.f11491i = fileOutputStream;
                    j0Var.f11492j = fileOutputStream;
                    j0Var.f11495m = 1;
                    ((qh.a) kVar).A(obj, qVar);
                    if (nVar == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    k0Var = this;
                    r10 = file;
                    fileOutputStream2 = fileOutputStream;
                    fileOutputStream3 = fileOutputStream2;
                } catch (Throwable th2) {
                    th = th2;
                    throw th;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                fileOutputStream2 = j0Var.f11492j;
                fileOutputStream3 = j0Var.f11491i;
                r10 = j0Var.f11490h;
                k0Var = j0Var.f11489e;
                try {
                    uh.a.l0(file);
                    r10 = r10;
                } catch (Throwable th3) {
                    th = th3;
                    fileOutputStream = fileOutputStream3;
                    file = r10;
                    try {
                        throw th;
                    } catch (Throwable th4) {
                        k9.c.l(fileOutputStream, th);
                        throw th4;
                    }
                }
            }
            fileOutputStream2.getFD().sync();
            try {
                k9.c.l(fileOutputStream3, null);
                if (r10.renameTo(k0Var.c())) {
                    return nVar;
                }
                throw new IOException("Unable to rename " + r10 + ".This likely means that there are multiple instances of DataStore for this file. Ensure that you are only creating a single instance of datastore for this file.");
            } catch (IOException e3) {
                e = e3;
                file = r10;
                if (file.exists()) {
                    file.delete();
                }
                throw e;
            }
        } catch (IOException e10) {
            e = e10;
        }
    }
}
