package o9;

import android.content.Context;
import android.os.CancellationSignal;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.EntryPointAccessors;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.sync.Mutex;
import kotlinx.coroutines.sync.MutexKt;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements LogTag, r {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f18682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l9.b f18683h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final q f18684i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public g9.a f18685j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CancellationSignal f18686k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public CoroutineScope f18687l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public p f18688m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List f18689n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public List f18690o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public g9.v f18691p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Mutex f18692q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f18693r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final u f18694s;

    @Inject
    public k0(@ApplicationContext Context context, l9.b bVar, q qVar) {
        gi.k.m(context, "context");
        gi.k.m(bVar, "searchWorkerProvider");
        gi.k.m(qVar, "resultRankManager");
        this.f18682e = context;
        this.f18683h = bVar;
        this.f18684i = qVar;
        this.f18686k = new CancellationSignal();
        this.f18689n = new ArrayList();
        this.f18690o = new ArrayList();
        this.f18691p = new g9.v(context, this.f18686k, CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getIO())), this.f18685j);
        this.f18692q = MutexKt.Mutex$default(false, 1, null);
        this.f18694s = new u(this);
    }

    /* JADX WARN: Code duplicated, block: B:108:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:66:0x0173  */
    /* JADX WARN: Code duplicated, block: B:68:0x0176  */
    /* JADX WARN: Code duplicated, block: B:69:0x0177  */
    /* JADX WARN: Code duplicated, block: B:73:0x0190  */
    /* JADX WARN: Code duplicated, block: B:77:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Code duplicated, block: B:80:0x01af  */
    /* JADX WARN: Code duplicated, block: B:90:0x01b9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:93:0x01a9 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v12 */
    /* JADX WARN: Type inference failed for: r12v14, types: [g9.v] */
    /* JADX WARN: Type inference failed for: r12v15, types: [g9.v] */
    /* JADX WARN: Type inference failed for: r12v16 */
    /* JADX WARN: Type inference failed for: r12v17 */
    /* JADX WARN: Type inference failed for: r12v18 */
    /* JADX WARN: Type inference failed for: r1v0, types: [g9.v] */
    /* JADX WARN: Type inference failed for: r1v1, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v15 */
    /* JADX WARN: Type inference failed for: r1v16 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v2, types: [g9.v] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v5, types: [kotlinx.coroutines.sync.Mutex] */
    /* JADX WARN: Type inference failed for: r1v9 */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v7 */
    public static final Object a(k0 k0Var, List list, g9.v vVar, Continuation continuation) {
        w wVar;
        Integer num;
        Map map;
        ?? r10;
        int i6;
        k0 k0Var2;
        ?? r12;
        int i10;
        Mutex mutex;
        Map map2;
        p pVar;
        List list2;
        int i11;
        Map map3;
        ?? r11;
        k0 k0Var3;
        ?? r13;
        Map map4;
        ?? r14;
        List<l9.a> list3;
        CoroutineScope coroutineScope;
        k0 k0Var4 = k0Var;
        ?? r15 = vVar;
        k0Var.getClass();
        if (continuation instanceof w) {
            wVar = (w) continuation;
            int i12 = wVar.f18744n;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                wVar.f18744n = i12 - Integer.MIN_VALUE;
            } else {
                wVar = new w(k0Var4, continuation);
            }
        } else {
            wVar = new w(k0Var4, continuation);
        }
        w wVar2 = wVar;
        Object obj = wVar2.f18742l;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = wVar2.f18744n;
        boolean z2 = true;
        try {
            if (i13 != 0) {
                if (i13 == 1) {
                    Map map5 = wVar2.f18739i;
                    g9.v vVar2 = wVar2.f18738h;
                    k0 k0Var5 = wVar2.f18737e;
                    uh.a.l0(obj);
                    map = map5;
                    k0Var4 = k0Var5;
                    r10 = vVar2;
                } else {
                    if (i13 == 2) {
                        i10 = wVar2.f18741k;
                        Mutex mutex2 = wVar2.f18740j;
                        Map map6 = wVar2.f18739i;
                        g9.v vVar3 = wVar2.f18738h;
                        k0 k0Var6 = wVar2.f18737e;
                        uh.a.l0(obj);
                        map2 = map6;
                        r12 = vVar3;
                        k0Var2 = k0Var6;
                        mutex = mutex2;
                        pVar = k0Var2.f18688m;
                        r14 = mutex;
                        map4 = map2;
                        r13 = r12;
                        if (pVar != null) {
                            if (i10 != 0) {
                                z2 = false;
                            }
                            list2 = k0Var2.f18690o;
                            i11 = k0Var2.f18693r;
                            wVar2.f18737e = k0Var2;
                            wVar2.f18738h = r12;
                            wVar2.f18739i = map2;
                            wVar2.f18740j = mutex;
                            wVar2.f18744n = 3;
                            if (pVar.b(null, z2, list2, i11, wVar2) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            map3 = map2;
                            r11 = r12;
                            k0Var3 = k0Var2;
                            r15 = mutex;
                        }
                        r14.unlock(null);
                        list3 = (List) map4.get(Boxing.boxBoolean(false));
                        if (list3 != null) {
                            for (l9.a aVar : list3) {
                                coroutineScope = k0Var2.f18687l;
                                if (coroutineScope != null) {
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new z(k0Var2, aVar, r13, null), 3, null);
                                }
                            }
                        }
                        return mm.n.f17980a;
                    }
                    if (i13 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    Mutex mutex3 = wVar2.f18740j;
                    Map map7 = wVar2.f18739i;
                    g9.v vVar4 = wVar2.f18738h;
                    k0Var3 = wVar2.f18737e;
                    uh.a.l0(obj);
                    map3 = map7;
                    r15 = mutex3;
                    r11 = vVar4;
                }
                map4 = map3;
                r13 = r11;
                k0Var2 = k0Var3;
                r14 = r15;
                r14.unlock(null);
                list3 = (List) map4.get(Boxing.boxBoolean(false));
                if (list3 != null) {
                    while (r0.hasNext()) {
                        coroutineScope = k0Var2.f18687l;
                        if (coroutineScope != null) {
                            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new z(k0Var2, aVar, r13, null), 3, null);
                        }
                    }
                }
                return mm.n.f17980a;
            }
            uh.a.l0(obj);
            LogTagBuildersKt.info(k0Var4, "dispatchWorker: worker=" + list.size() + " stat=" + k0Var4.f18693r);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Object obj2 : list) {
                String str = ((l9.a) obj2).f16767a.f11732e;
                q qVar = k0Var4.f18684i;
                qVar.getClass();
                gi.k.m(str, "informantKey");
                Boolean boolBoxBoolean = Boxing.boxBoolean(gi.k.d(str, "SUGGESTED_APPS") || ((num = (Integer) qVar.f18724e.get(str)) != null && num.intValue() == qVar.f18722c));
                Object arrayList = linkedHashMap.get(boolBoxBoolean);
                if (arrayList == null) {
                    arrayList = new ArrayList();
                    linkedHashMap.put(boolBoxBoolean, arrayList);
                }
                ((List) arrayList).add(obj2);
            }
            CoroutineDispatcher io2 = Dispatchers.getIO();
            x xVar = new x(linkedHashMap, k0Var4, r15, null);
            wVar2.f18737e = k0Var4;
            wVar2.f18738h = r15;
            wVar2.f18739i = linkedHashMap;
            wVar2.f18744n = 1;
            r10 = r15;
            map = linkedHashMap;
            if (BuildersKt.withContext(io2, xVar, wVar2) == coroutine_suspended) {
                return coroutine_suspended;
            }
            List<l9.a> list4 = (List) map.get(Boxing.boxBoolean(true));
            if (list4 != null) {
                for (l9.a aVar2 : list4) {
                    CoroutineScope coroutineScope2 = k0Var4.f18687l;
                    if (coroutineScope2 != null) {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope2, null, null, new y(k0Var4, aVar2, r10, null), 3, null);
                    }
                }
            }
            List list5 = k0Var4.f18689n;
            if (!(list5 instanceof Collection) || !list5.isEmpty()) {
                Iterator it = list5.iterator();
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
            wVar2.f18737e = k0Var4;
            wVar2.f18738h = r10;
            wVar2.f18739i = map;
            Mutex mutex4 = k0Var4.f18692q;
            wVar2.f18740j = mutex4;
            wVar2.f18741k = i6;
            wVar2.f18744n = 2;
            if (mutex4.lock(null, wVar2) == coroutine_suspended) {
                return coroutine_suspended;
            }
            k0Var2 = k0Var4;
            r12 = r10;
            i10 = i6;
            mutex = mutex4;
            map2 = map;
            pVar = k0Var2.f18688m;
            r14 = mutex;
            map4 = map2;
            r13 = r12;
            if (pVar != null) {
                if (i10 != 0) {
                    z2 = false;
                }
                list2 = k0Var2.f18690o;
                i11 = k0Var2.f18693r;
                wVar2.f18737e = k0Var2;
                wVar2.f18738h = r12;
                wVar2.f18739i = map2;
                wVar2.f18740j = mutex;
                wVar2.f18744n = 3;
                if (pVar.b(null, z2, list2, i11, wVar2) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                map3 = map2;
                r11 = r12;
                k0Var3 = k0Var2;
                r15 = mutex;
                map4 = map3;
                r13 = r11;
                k0Var2 = k0Var3;
                r14 = r15;
            }
            r14.unlock(null);
            list3 = (List) map4.get(Boxing.boxBoolean(false));
            if (list3 != null) {
                while (r0.hasNext()) {
                    coroutineScope = k0Var2.f18687l;
                    if (coroutineScope != null) {
                        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new z(k0Var2, aVar, r13, null), 3, null);
                    }
                }
            }
            return mm.n.f17980a;
        } catch (Throwable th2) {
            r15.unlock(null);
            throw th2;
        }
    }

    public static final g9.w b(k0 k0Var) {
        return (g9.w) EntryPointAccessors.fromApplication(k0Var.f18682e, g9.w.class);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object c(k0 k0Var, l9.a aVar, g9.v vVar, Continuation continuation) {
        e0 e0Var;
        kotlin.jvm.internal.y yVar;
        Object objF;
        k0Var.getClass();
        if (continuation instanceof e0) {
            e0Var = (e0) continuation;
            int i6 = e0Var.f18639l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                e0Var.f18639l = i6 - Integer.MIN_VALUE;
            } else {
                e0Var = new e0(k0Var, continuation);
            }
        } else {
            e0Var = new e0(k0Var, continuation);
        }
        Object obj = e0Var.f18637j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = e0Var.f18639l;
        if (i10 != 0) {
            if (i10 == 1) {
                kotlin.jvm.internal.y yVar2 = e0Var.f18636i;
                aVar = e0Var.f18635h;
                k0 k0Var2 = e0Var.f18634e;
                uh.a.l0(obj);
                yVar = yVar2;
                k0Var = k0Var2;
                objF = obj;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        yVar = new kotlin.jvm.internal.y();
        yVar.f16618e = System.currentTimeMillis();
        LogTagBuildersKt.info(k0Var, "dispatchWorker: [S] work=" + aVar.f16767a.f11732e);
        e0Var.f18634e = k0Var;
        e0Var.f18635h = aVar;
        e0Var.f18636i = yVar;
        e0Var.f18639l = 1;
        objF = aVar.f16767a.f(vVar);
        if (objF == coroutine_suspended) {
            return coroutine_suspended;
        }
        g0 g0Var = new g0(aVar, k0Var, yVar);
        e0Var.f18634e = null;
        e0Var.f18635h = null;
        e0Var.f18636i = null;
        e0Var.f18639l = 2;
        if (((Flow) objF).collect(g0Var, e0Var) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object d(k0 k0Var, l9.a aVar, g9.v vVar, Continuation continuation) {
        h0 h0Var;
        k0Var.getClass();
        if (continuation instanceof h0) {
            h0Var = (h0) continuation;
            int i6 = h0Var.f18660k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                h0Var.f18660k = i6 - Integer.MIN_VALUE;
            } else {
                h0Var = new h0(k0Var, continuation);
            }
        } else {
            h0Var = new h0(k0Var, continuation);
        }
        Object objI = h0Var.f18658i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = h0Var.f18660k;
        mm.n nVar = mm.n.f17980a;
        if (i10 != 0) {
            if (i10 == 1) {
                aVar = h0Var.f18657h;
                k0Var = h0Var.f18656e;
                uh.a.l0(objI);
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(objI);
            }
            return nVar;
        }
        uh.a.l0(objI);
        LogTagBuildersKt.info(k0Var, "dispatchWorker: watch=" + aVar.f16767a.f11732e);
        h0Var.f18656e = k0Var;
        h0Var.f18657h = aVar;
        h0Var.f18660k = 1;
        objI = aVar.f16767a.i(vVar, h0Var);
        if (objI == coroutine_suspended) {
            return coroutine_suspended;
        }
        Flow flow = (Flow) objI;
        if (flow != null) {
            j0 j0Var = new j0(aVar, k0Var);
            h0Var.f18656e = null;
            h0Var.f18657h = null;
            h0Var.f18660k = 2;
            if (flow.collect(j0Var, h0Var) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return nVar;
    }

    public final void e() {
        this.f18686k.cancel();
        this.f18686k = new CancellationSignal();
        CoroutineScope coroutineScope = this.f18687l;
        if (coroutineScope != null) {
            CoroutineScopeKt.cancel(coroutineScope, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchDataManager";
    }
}
