package de;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import com.honeyspace.ui.common.taskScene.SlimTaskSceneView;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f8770p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c f8771e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f8772h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TextView f8773i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ViewStubProxy f8774j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SlimTaskSceneView f8775k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TaskView f8776l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TaskViewModel f8777m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TaskListViewModel f8778n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ee.b f8779o;

    public g(Object obj, View view, c cVar, View view2, TextView textView, ViewStubProxy viewStubProxy, SlimTaskSceneView slimTaskSceneView, TaskView taskView) {
        super(obj, view, 5);
        this.f8771e = cVar;
        this.f8772h = view2;
        this.f8773i = textView;
        this.f8774j = viewStubProxy;
        this.f8775k = slimTaskSceneView;
        this.f8776l = taskView;
    }

    public abstract void c(ee.b bVar);

    public abstract void d(TaskListViewModel taskListViewModel);

    public abstract void e(TaskViewModel taskViewModel);
}
