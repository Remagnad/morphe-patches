package jd;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.List;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArrayList;
import jc.c0;
import jc.q1;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;
import ld.j;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15463e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f15464h;

    public /* synthetic */ b(i iVar, int i6) {
        this.f15463e = i6;
        this.f15464h = iVar;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        n nVar = n.f17980a;
        int i6 = this.f15463e;
        i iVar = this.f15464h;
        switch (i6) {
            case 0:
                List list = (List) obj;
                LogTagBuildersKt.info(iVar, "getTaskListData() collected: " + list.size());
                kd.d dVar = iVar.f15495m;
                dVar.getClass();
                LogTagBuildersKt.info(dVar, "updateTaskList : " + list.size());
                j jVar = dVar.f16461k.f16849o;
                jVar.getClass();
                CopyOnWriteArrayList copyOnWriteArrayList = jVar.f16869m;
                copyOnWriteArrayList.clear();
                copyOnWriteArrayList.addAll(list);
                copyOnWriteArrayList.removeIf(new com.honeyspace.ui.common.widget.d(22, new q1(4, jVar)));
                break;
            default:
                Set set = (Set) obj;
                LogTagBuildersKt.info(iVar, "getDPSData() collected: " + set.size());
                kd.d dVar2 = iVar.f15495m;
                dVar2.getClass();
                LogTagBuildersKt.info(dVar2, "updateItems :  " + set.size());
                CopyOnWriteArrayList<od.a> copyOnWriteArrayList2 = dVar2.f16464n;
                copyOnWriteArrayList2.clear();
                copyOnWriteArrayList2.addAll(set);
                copyOnWriteArrayList2.removeIf(new com.honeyspace.ui.common.widget.d(18, c0.f15213t));
                for (od.a aVar : copyOnWriteArrayList2) {
                    CharSequence value = aVar.f18927a.getLabel().getValue();
                    LogTagBuildersKt.info(dVar2, "DPS items : " + ((Object) value) + ", " + aVar.f18927a.getComponent());
                }
                break;
        }
        return nVar;
    }
}
