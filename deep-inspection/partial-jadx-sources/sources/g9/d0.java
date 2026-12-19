package g9;

import android.util.Log;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.JobKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class d0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ f0 f11707e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v f11708h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f11709i;

    public d0(f0 f0Var, v vVar, FlowCollector flowCollector) {
        this.f11707e = f0Var;
        this.f11708h = vVar;
        this.f11709i = flowCollector;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:33:0x00f3 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:34:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:37:0x00fa  */
    /* JADX WARN: Code duplicated, block: B:42:0x010e  */
    /* JADX WARN: Code duplicated, block: B:48:0x0124 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:? A[LOOP:0: B:40:0x0108->B:50:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:52:0x00de A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:? A[LOOP:1: B:26:0x00be->B:54:?, LOOP_END, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object a(int i6, Continuation continuation) {
        c0 c0Var;
        f0 f0Var;
        List list;
        v vVar;
        Object obj;
        FlowCollector flowCollector;
        Iterator it;
        Object obj2;
        c9.w0 w0Var;
        List list2;
        Iterator it2;
        c9.w0 w0Var2;
        if (continuation instanceof c0) {
            c0Var = (c0) continuation;
            int i10 = c0Var.f11690o;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c0Var.f11690o = i10 - Integer.MIN_VALUE;
            } else {
                c0Var = new c0(this, continuation);
            }
        } else {
            c0Var = new c0(this, continuation);
        }
        Object objG = c0Var.f11688m;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = c0Var.f11690o;
        if (i11 != 0) {
            if (i11 == 1) {
                this = (d0) c0Var.f11682e;
                uh.a.l0(objG);
            } else {
                if (i11 == 2) {
                    it = c0Var.f11687l;
                    list = c0Var.f11686k;
                    flowCollector = (FlowCollector) c0Var.f11685j;
                    vVar = (v) c0Var.f11684i;
                    f0Var = (f0) c0Var.f11683h;
                    obj = c0Var.f11682e;
                    uh.a.l0(objG);
                    while (it.hasNext()) {
                        w0Var = (c9.w0) it.next();
                        c0Var.f11682e = obj;
                        c0Var.f11683h = f0Var;
                        c0Var.f11684i = vVar;
                        c0Var.f11685j = flowCollector;
                        c0Var.f11686k = list;
                        c0Var.f11687l = it;
                        c0Var.f11690o = 2;
                        if (flowCollector.emit(w0Var, c0Var) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                    c0Var.f11682e = obj;
                    c0Var.f11683h = flowCollector;
                    objG = null;
                    c0Var.f11684i = null;
                    c0Var.f11685j = null;
                    c0Var.f11686k = null;
                    c0Var.f11687l = null;
                    c0Var.f11690o = 3;
                    f0Var.getClass();
                    if (coroutine_suspended == null) {
                        return coroutine_suspended;
                    }
                    obj2 = obj;
                    list2 = (List) objG;
                    if (list2 != null) {
                        it2 = list2.iterator();
                    }
                    return mm.n.f17980a;
                }
                if (i11 == 3) {
                    FlowCollector flowCollector2 = (FlowCollector) c0Var.f11683h;
                    Object obj3 = c0Var.f11682e;
                    uh.a.l0(objG);
                    flowCollector = flowCollector2;
                    obj2 = obj3;
                    list2 = (List) objG;
                    if (list2 != null && JobKt.isActive(c0Var.getContext())) {
                        it2 = list2.iterator();
                    }
                    return mm.n.f17980a;
                }
                if (i11 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it2 = (Iterator) c0Var.f11685j;
                list2 = (List) c0Var.f11684i;
                flowCollector = (FlowCollector) c0Var.f11683h;
                obj2 = c0Var.f11682e;
                uh.a.l0(objG);
            }
            while (it2.hasNext()) {
                w0Var2 = (c9.w0) it2.next();
                c0Var.f11682e = obj2;
                c0Var.f11683h = flowCollector;
                c0Var.f11684i = list2;
                c0Var.f11685j = it2;
                c0Var.f11690o = 4;
                if (flowCollector.emit(w0Var2, c0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objG);
        f0 f0Var2 = this.f11707e;
        Log.i(f0Var2.f11734i, "query: reTriggered " + f0Var2.f11732e + " " + i6);
        c0Var.f11682e = this;
        c0Var.f11690o = 1;
        objG = f0Var2.g(this.f11708h, c0Var);
        if (objG == coroutine_suspended) {
            return coroutine_suspended;
        }
        f0Var = this.f11707e;
        list = (List) objG;
        if (JobKt.isActive(c0Var.getContext())) {
            Iterator it3 = list.iterator();
            vVar = this.f11708h;
            obj = objG;
            flowCollector = this.f11709i;
            it = it3;
            while (it.hasNext()) {
                w0Var = (c9.w0) it.next();
                c0Var.f11682e = obj;
                c0Var.f11683h = f0Var;
                c0Var.f11684i = vVar;
                c0Var.f11685j = flowCollector;
                c0Var.f11686k = list;
                c0Var.f11687l = it;
                c0Var.f11690o = 2;
                if (flowCollector.emit(w0Var, c0Var) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            c0Var.f11682e = obj;
            c0Var.f11683h = flowCollector;
            objG = null;
            c0Var.f11684i = null;
            c0Var.f11685j = null;
            c0Var.f11686k = null;
            c0Var.f11687l = null;
            c0Var.f11690o = 3;
            f0Var.getClass();
            if (coroutine_suspended == null) {
                return coroutine_suspended;
            }
            obj2 = obj;
            list2 = (List) objG;
            if (list2 != null) {
                it2 = list2.iterator();
                while (it2.hasNext()) {
                    w0Var2 = (c9.w0) it2.next();
                    c0Var.f11682e = obj2;
                    c0Var.f11683h = flowCollector;
                    c0Var.f11684i = list2;
                    c0Var.f11685j = it2;
                    c0Var.f11690o = 4;
                    if (flowCollector.emit(w0Var2, c0Var) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        }
        return mm.n.f17980a;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final /* bridge */ /* synthetic */ Object emit(Object obj, Continuation continuation) {
        return a(((Number) obj).intValue(), continuation);
    }
}
