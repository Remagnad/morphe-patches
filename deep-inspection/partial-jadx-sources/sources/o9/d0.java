package o9;

import android.content.Context;
import android.os.CancellationSignal;
import f9.e2;
import f9.k2;
import f9.m0;
import f9.u1;
import f9.v0;
import g9.b2;
import g9.c1;
import g9.d3;
import g9.g2;
import g9.g3;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.sync.Mutex;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Mutex f18628e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public k0 f18629h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f18630i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k0 f18631j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(k0 k0Var, Continuation continuation) {
        super(2, continuation);
        this.f18631j = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f18631j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        k0 k0Var;
        Mutex mutex;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18630i;
        try {
            if (i6 != 0) {
                if (i6 == 1) {
                    k0Var = this.f18629h;
                    mutex = this.f18628e;
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return mm.n.f17980a;
            }
            uh.a.l0(obj);
            k0Var = this.f18631j;
            Mutex mutex2 = k0Var.f18692q;
            this.f18628e = mutex2;
            this.f18629h = k0Var;
            this.f18630i = 1;
            if (mutex2.lock(null, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            mutex = mutex2;
            p pVar = k0Var.f18688m;
            if (pVar != null) {
                List list = pVar.f18717f;
                gi.k.l(list, "_searchResults");
                synchronized (list) {
                    pVar.f18717f.clear();
                }
            }
            mutex.unlock(null);
            k0 k0Var2 = this.f18631j;
            l9.b bVar = k0Var2.f18683h;
            g9.w wVarB = k0.b(k0Var2);
            bVar.getClass();
            gi.k.m(wVarB, "dataModelDependencies");
            ArrayList arrayList = new ArrayList();
            gl.t tVar = (gl.t) wVarB;
            arrayList.add(new l9.a(new g3((k2) tVar.f12491j0.get(), "")));
            arrayList.add(new l9.a(new c1((e2) tVar.f12507n0.get(), tVar.m0(), bVar.f16770h, (f9.j) tVar.f12503m0.get(), bVar.f16772j, bVar.f16773k, bVar.f16774l, bVar.f16775m)));
            arrayList.add(new l9.a(new g2((v0) tVar.f12519q0.get(), tVar.m0())));
            arrayList.add(new l9.a(new d3((u1) tVar.f12515p0.get(), tVar.m0(), (f9.f0) tVar.f12546y0.get())));
            arrayList.add(new l9.a(new b2(tVar.m0(), (m0) tVar.f12543x0.get(), bVar.f16770h)));
            arrayList.add(new l9.a(new g2((f9.y) tVar.f12499l0.get(), tVar.m0())));
            k0Var2.f18689n = arrayList;
            k0 k0Var3 = this.f18631j;
            List list2 = k0Var3.f18689n;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(list2, 10));
            Iterator it = list2.iterator();
            while (it.hasNext()) {
                arrayList2.add(((l9.a) it.next()).f16767a.e());
            }
            k0Var3.f18690o = nm.m.R0(cn.n.v0(arrayList2), new s(this.f18631j, 2));
            k0 k0Var4 = this.f18631j;
            Context context = k0Var4.f18682e;
            CancellationSignal cancellationSignal = k0Var4.f18686k;
            CoroutineScope coroutineScope = k0Var4.f18687l;
            gi.k.j(coroutineScope);
            k0Var4.f18691p = new g9.v(context, cancellationSignal, coroutineScope, this.f18631j.f18685j);
            k0 k0Var5 = this.f18631j;
            List list3 = k0Var5.f18689n;
            g9.v vVar = k0Var5.f18691p;
            this.f18628e = null;
            this.f18629h = null;
            this.f18630i = 2;
            if (k0.a(k0Var5, list3, vVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return mm.n.f17980a;
        } catch (Throwable th2) {
            mutex.unlock(null);
            throw th2;
        }
    }
}
