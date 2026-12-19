package ue;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.common.util.GroupTask;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.Iterator;
import java.util.List;
import java.util.function.Consumer;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f23859e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23860h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f23861i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Consumer f23862j;

    public h0(CoroutineScope coroutineScope, TaskListViewModel taskListViewModel, int i6, Consumer consumer) {
        this.f23859e = coroutineScope;
        this.f23860h = taskListViewModel;
        this.f23861i = i6;
        this.f23862j = consumer;
    }

    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        mm.n nVar;
        CoroutineScope coroutineScope = this.f23859e;
        Iterator it = ((List) obj).iterator();
        loop0: while (true) {
            boolean zHasNext = it.hasNext();
            nVar = mm.n.f17980a;
            TaskListViewModel taskListViewModel = this.f23860h;
            Consumer consumer = this.f23862j;
            if (!zHasNext) {
                BuildersKt__Builders_commonKt.launch$default(this.f23859e, taskListViewModel.f7333o, null, new g0(consumer, null), 2, null);
                break;
            }
            Iterator<T> it2 = ((GroupTask) it.next()).getTasks().iterator();
            while (it2.hasNext()) {
                if (((Task) it2.next()).key.f4893id == this.f23861i) {
                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, taskListViewModel.f7333o, null, new f0(consumer, null), 2, null);
                    break loop0;
                }
            }
        }
        return nVar;
    }
}
