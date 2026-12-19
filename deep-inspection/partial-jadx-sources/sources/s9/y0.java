package s9;

import android.content.Context;
import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes.dex */
public final class y0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22341a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Context f22342b;

    public y0(ContentsViewModel contentsViewModel, Context context) {
        this.f22341a = contentsViewModel;
        this.f22342b = context;
    }

    public final ArrayList a(List list) {
        String strConcat = "result onAdded: ".concat(nm.m.M0(list, null, null, null, j8.j0.H, 31));
        ContentsViewModel contentsViewModel = this.f22341a;
        LogTagBuildersKt.info(contentsViewModel, strConcat);
        ArrayList arrayListG0 = nm.m.G0((Iterable) BuildersKt.runBlocking(Dispatchers.getIO(), new w0(this.f22342b, contentsViewModel, list, null)));
        contentsViewModel.f6328m.addAll(arrayListG0);
        return arrayListG0;
    }

    public final ArrayList b(List list) {
        boolean z2;
        String strConcat = "result onRemoved: ".concat(nm.m.M0(list, null, null, null, j8.j0.I, 31));
        ContentsViewModel contentsViewModel = this.f22341a;
        LogTagBuildersKt.info(contentsViewModel, strConcat);
        ArrayList arrayList = contentsViewModel.f6328m;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            t9.a aVar = (t9.a) obj;
            if (list.isEmpty()) {
                z2 = false;
                break;
            }
            Iterator it = list.iterator();
            while (true) {
                if (!it.hasNext()) {
                    z2 = false;
                    break;
                }
                if (gi.k.d(((c9.w0) it.next()).f(), aVar.f22895s)) {
                    z2 = true;
                    break;
                }
            }
            if (z2) {
                arrayList2.add(obj);
            }
        }
        contentsViewModel.f6328m.removeAll(arrayList2);
        return arrayList2;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x008c  */
    /* JADX WARN: Code duplicated, block: B:29:0x009e A[LOOP:0: B:27:0x0096->B:29:0x009e, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:33:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:37:0x00f4  */
    /* JADX WARN: Code duplicated, block: B:38:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:44:0x00ea A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x00c7 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(List list, Continuation continuation) {
        x0 x0Var;
        List<t9.a> list2;
        int iQ;
        LinkedHashMap linkedHashMap;
        Bundle bundle;
        boolean z2;
        int i6;
        if (continuation instanceof x0) {
            x0Var = (x0) continuation;
            int i10 = x0Var.f22338k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                x0Var.f22338k = i10 - Integer.MIN_VALUE;
            } else {
                x0Var = new x0(this, continuation);
            }
        } else {
            x0Var = new x0(this, continuation);
        }
        Object objB = x0Var.f22336i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = x0Var.f22338k;
        if (i11 != 0) {
            if (i11 == 1) {
                list = x0Var.f22335h;
                this = (y0) x0Var.f22334e;
                uh.a.l0(objB);
            } else {
                if (i11 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                list2 = (List) x0Var.f22334e;
                uh.a.l0(objB);
            }
            List<t9.a> list3 = (List) objB;
            iQ = zn.a.Q(cn.n.u0(list2, 10));
            if (iQ < 16) {
                iQ = 16;
            }
            linkedHashMap = new LinkedHashMap(iQ);
            for (t9.a aVar : list2) {
                StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(aVar.f22895s, "_");
                sbQ.append(aVar.f22878b);
                String string = sbQ.toString();
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean(aVar.w, aVar.B);
                linkedHashMap.put(string, bundle2);
            }
            for (t9.a aVar2 : list3) {
                StringBuilder sbQ2 = com.honeyspace.ui.common.parser.a.q(aVar2.f22895s, "_");
                sbQ2.append(aVar2.f22878b);
                bundle = (Bundle) linkedHashMap.get(sbQ2.toString());
                if (bundle != null) {
                    z2 = bundle.getBoolean(aVar2.w);
                    aVar2.B = z2;
                    if (z2) {
                        i6 = aVar2.f22901z;
                    } else {
                        i6 = aVar2.f22899x;
                    }
                    aVar2.f22900y = i6;
                }
            }
            return mm.n.f17980a;
        }
        uh.a.l0(objB);
        LogTagBuildersKt.info(this.f22341a, "result onUpdated: ".concat(nm.m.M0(list, null, null, null, j8.j0.J, 31)));
        x0Var.f22334e = this;
        x0Var.f22335h = list;
        x0Var.f22338k = 1;
        objB = b(list);
        if (objB == coroutine_suspended) {
            return coroutine_suspended;
        }
        List list4 = (List) objB;
        x0Var.f22334e = list4;
        x0Var.f22335h = null;
        x0Var.f22338k = 2;
        ArrayList arrayListA = this.a(list);
        if (arrayListA == coroutine_suspended) {
            return coroutine_suspended;
        }
        objB = arrayListA;
        list2 = list4;
        List<t9.a> list5 = (List) objB;
        iQ = zn.a.Q(cn.n.u0(list2, 10));
        if (iQ < 16) {
            iQ = 16;
        }
        linkedHashMap = new LinkedHashMap(iQ);
        while (r12.hasNext()) {
            StringBuilder sbQ3 = com.honeyspace.ui.common.parser.a.q(aVar.f22895s, "_");
            sbQ3.append(aVar.f22878b);
            String string2 = sbQ3.toString();
            Bundle bundle3 = new Bundle();
            bundle3.putBoolean(aVar.w, aVar.B);
            linkedHashMap.put(string2, bundle3);
        }
        while (r12.hasNext()) {
            StringBuilder sbQ4 = com.honeyspace.ui.common.parser.a.q(aVar2.f22895s, "_");
            sbQ4.append(aVar2.f22878b);
            bundle = (Bundle) linkedHashMap.get(sbQ4.toString());
            if (bundle != null) {
                z2 = bundle.getBoolean(aVar2.w);
                aVar2.B = z2;
                if (z2) {
                    i6 = aVar2.f22901z;
                } else {
                    i6 = aVar2.f22899x;
                }
                aVar2.f22900y = i6;
            }
        }
        return mm.n.f17980a;
    }
}
