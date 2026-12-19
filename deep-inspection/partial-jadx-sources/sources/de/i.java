package de;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f8783o = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f8784e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f8785h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ViewStubProxy f8786i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final View f8787j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final TaskView f8788k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TaskViewModel f8789l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TaskListViewModel f8790m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ee.b f8791n;

    public i(Object obj, View view, c cVar, View view2, ViewStubProxy viewStubProxy, View view3, TaskView taskView) {
        super(obj, view, 4);
        this.f8784e = cVar;
        this.f8785h = view2;
        this.f8786i = viewStubProxy;
        this.f8787j = view3;
        this.f8788k = taskView;
    }

    public abstract void c(ee.b bVar);

    public abstract void d(TaskListViewModel taskListViewModel);

    public abstract void e(TaskViewModel taskViewModel);
}
