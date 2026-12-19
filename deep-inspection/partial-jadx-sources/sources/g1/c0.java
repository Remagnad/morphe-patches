package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Mutex f11441a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f11442b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f11443c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ k0 f11444d;

    public c0(Mutex mutex, kotlin.jvm.internal.v vVar, kotlin.jvm.internal.z zVar, k0 k0Var) {
        this.f11441a = mutex;
        this.f11442b = vVar;
        this.f11443c = zVar;
        this.f11444d = k0Var;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x00b3 A[Catch: all -> 0x0056, TRY_LEAVE, TryCatch #1 {all -> 0x0056, blocks: (B:21:0x0052, B:36:0x00ab, B:38:0x00b3), top: B:56:0x0052 }] */
    /* JADX WARN: Code duplicated, block: B:40:0x00c1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:43:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(g gVar, Continuation continuation) throws Throwable {
        b0 b0Var;
        Mutex mutex;
        kotlin.jvm.internal.v vVar;
        k0 k0Var;
        um.e eVar;
        kotlin.jvm.internal.z zVar;
        Mutex mutex2;
        Mutex mutex3;
        Object obj;
        if (continuation instanceof b0) {
            b0Var = (b0) continuation;
            int i6 = b0Var.f11438n;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                b0Var.f11438n = i6 - Integer.MIN_VALUE;
            } else {
                b0Var = new b0(this, continuation);
            }
        } else {
            b0Var = new b0(this, continuation);
        }
        Object obj2 = b0Var.f11436l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = b0Var.f11438n;
        try {
            if (i10 == 0) {
                uh.a.l0(obj2);
                b0Var.f11431e = gVar;
                mutex = this.f11441a;
                b0Var.f11432h = mutex;
                vVar = this.f11442b;
                b0Var.f11433i = vVar;
                kotlin.jvm.internal.z zVar2 = this.f11443c;
                b0Var.f11434j = zVar2;
                k0Var = this.f11444d;
                b0Var.f11435k = k0Var;
                b0Var.f11438n = 1;
                if (mutex.lock(null, b0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                eVar = gVar;
                zVar = zVar2;
            } else {
                if (i10 != 1) {
                    if (i10 != 2) {
                        if (i10 != 3) {
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                        }
                        obj = b0Var.f11433i;
                        zVar = (kotlin.jvm.internal.z) b0Var.f11432h;
                        mutex3 = (Mutex) b0Var.f11431e;
                        try {
                            uh.a.l0(obj2);
                            zVar.f16619e = obj;
                            Object obj3 = zVar.f16619e;
                            mutex3.unlock(null);
                            return obj3;
                        } catch (Throwable th2) {
                            th = th2;
                            mutex = mutex3;
                            mutex.unlock(null);
                            throw th;
                        }
                    }
                    k0Var = (k0) b0Var.f11433i;
                    zVar = (kotlin.jvm.internal.z) b0Var.f11432h;
                    mutex2 = (Mutex) b0Var.f11431e;
                    try {
                        uh.a.l0(obj2);
                        if (gi.k.d(obj2, zVar.f16619e)) {
                            mutex3 = mutex2;
                        } else {
                            b0Var.f11431e = mutex2;
                            b0Var.f11432h = zVar;
                            b0Var.f11433i = obj2;
                            b0Var.f11438n = 3;
                            if (k0Var.j(obj2, b0Var) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            obj = obj2;
                            mutex3 = mutex2;
                            zVar.f16619e = obj;
                        }
                        Object obj4 = zVar.f16619e;
                        mutex3.unlock(null);
                        return obj4;
                    } catch (Throwable th3) {
                        th = th3;
                        mutex = mutex2;
                        mutex.unlock(null);
                        throw th;
                    }
                }
                k0Var = b0Var.f11435k;
                zVar = b0Var.f11434j;
                vVar = (kotlin.jvm.internal.v) b0Var.f11433i;
                Mutex mutex4 = (Mutex) b0Var.f11432h;
                eVar = (um.e) b0Var.f11431e;
                uh.a.l0(obj2);
                mutex = mutex4;
            }
            if (vVar.f16615e) {
                throw new IllegalStateException("InitializerApi.updateData should not be called after initialization is complete.");
            }
            Object obj5 = zVar.f16619e;
            b0Var.f11431e = mutex;
            b0Var.f11432h = zVar;
            b0Var.f11433i = k0Var;
            b0Var.f11434j = null;
            b0Var.f11435k = null;
            b0Var.f11438n = 2;
            Object objInvoke = eVar.invoke(obj5, b0Var);
            if (objInvoke == coroutine_suspended) {
                return coroutine_suspended;
            }
            mutex2 = mutex;
            obj2 = objInvoke;
            if (gi.k.d(obj2, zVar.f16619e)) {
                b0Var.f11431e = mutex2;
                b0Var.f11432h = zVar;
                b0Var.f11433i = obj2;
                b0Var.f11438n = 3;
                if (k0Var.j(obj2, b0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                obj = obj2;
                mutex3 = mutex2;
                zVar.f16619e = obj;
            } else {
                mutex3 = mutex2;
            }
            Object obj6 = zVar.f16619e;
            mutex3.unlock(null);
            return obj6;
        } catch (Throwable th4) {
            th = th4;
            mutex.unlock(null);
            throw th;
        }
    }
}
