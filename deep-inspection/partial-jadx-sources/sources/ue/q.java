package ue;

import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23945e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(TaskListViewModel taskListViewModel) {
        super(2);
        this.f23945e = taskListViewModel;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        int iIntValue = ((Number) obj).intValue();
        List list = (List) obj2;
        gi.k.m(list, "lockedTasks");
        TaskListViewModel taskListViewModel = this.f23945e;
        LogTagBuildersKt.info(taskListViewModel, "lock cache changed, userId = " + iIntValue + ", lockedTasks = " + list);
        if (iIntValue == -1) {
            Iterator it = taskListViewModel.F.iterator();
            while (it.hasNext()) {
                ((MutableLiveData) ((ee.b) it.next()).f9707c.f24860a).setValue(Boolean.FALSE);
            }
        } else {
            ArrayList arrayList = taskListViewModel.F;
            ArrayList<ee.b> arrayList2 = new ArrayList();
            for (Object obj3 : arrayList) {
                if (((Task) ((ee.b) obj3).f9705a.get(0)).key.userId == iIntValue) {
                    arrayList2.add(obj3);
                }
            }
            for (ee.b bVar : arrayList2) {
                ((MutableLiveData) bVar.f9707c.f24860a).setValue(Boolean.valueOf(taskListViewModel.U.h(list, bVar.f9705a)));
            }
        }
        taskListViewModel.y();
        return mm.n.f17980a;
    }
}
