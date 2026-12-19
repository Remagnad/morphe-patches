package ie;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.util.function.Consumer;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements Consumer {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f14304a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f f14305b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ TaskView f14306c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f14307d;

    public /* synthetic */ a(f fVar, TaskView taskView, int i6, int i10) {
        this.f14304a = i10;
        this.f14305b = fVar;
        this.f14306c = taskView;
        this.f14307d = i6;
    }

    @Override // java.util.function.Consumer
    public final void accept(Object obj) {
        int i6 = this.f14307d;
        TaskView taskView = this.f14306c;
        int i10 = this.f14304a;
        f fVar = this.f14305b;
        switch (i10) {
            case 0:
                Boolean bool = (Boolean) obj;
                gi.k.m(fVar, "this$0");
                gi.k.m(bool, "apkRemoved");
                LogTagBuildersKt.info(fVar, "apkRemoved = " + bool);
                if (!bool.booleanValue()) {
                    TaskListViewModel taskListViewModel = fVar.getTaskListViewModel();
                    a aVar = new a(fVar, taskView, i6, 1);
                    taskListViewModel.getClass();
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(taskListViewModel), taskListViewModel.f7331n, null, new ue.i0(taskListViewModel, i6, aVar, null), 2, null);
                } else {
                    fVar.i(taskView, i6, false);
                }
                break;
            default:
                Boolean bool2 = (Boolean) obj;
                gi.k.m(fVar, "this$0");
                gi.k.m(bool2, "taskRemoved");
                LogTagBuildersKt.info(fVar, "taskRemoved = " + bool2);
                if (bool2.booleanValue()) {
                    fVar.i(taskView, i6, false);
                }
                break;
        }
    }
}
