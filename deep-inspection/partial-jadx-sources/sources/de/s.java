package de;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s extends ViewDataBinding {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f8815p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f8816e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f8817h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f8818i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ViewStubProxy f8819j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final View f8820k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TaskView f8821l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TaskViewModel f8822m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TaskListViewModel f8823n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ee.b f8824o;

    public s(Object obj, View view, c cVar, View view2, TextView textView, ViewStubProxy viewStubProxy, View view3, TaskView taskView) {
        super(obj, view, 5);
        this.f8816e = cVar;
        this.f8817h = view2;
        this.f8818i = textView;
        this.f8819j = viewStubProxy;
        this.f8820k = view3;
        this.f8821l = taskView;
    }

    public abstract void c(ee.b bVar);

    public abstract void d(TaskListViewModel taskListViewModel);

    public abstract void e(TaskViewModel taskViewModel);
}
