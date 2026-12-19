package ue;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f23884e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23885h;

    public j0(int i6, TaskListViewModel taskListViewModel) {
        this.f23884e = i6;
        this.f23885h = taskListViewModel;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        List list = (List) obj;
        mm.n nVar = mm.n.f17980a;
        TaskListViewModel taskListViewModel = this.f23885h;
        int i6 = this.f23884e;
        if (i6 != -1) {
            LogTagBuildersKt.info(taskListViewModel, "loadTaskListData excludeId: " + i6);
            ArrayList arrayList = new ArrayList();
            for (Object obj2 : list) {
                if (((GroupTask) obj2).getTask1().key.f4893id != i6) {
                    arrayList.add(obj2);
                }
            }
            TaskListViewModel.a(taskListViewModel, nm.m.W0(arrayList));
        } else {
            TaskListViewModel.a(taskListViewModel, list);
        }
        return nVar;
    }
}
