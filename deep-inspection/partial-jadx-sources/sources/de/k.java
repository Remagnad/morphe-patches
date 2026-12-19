package de;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.tasklist.presentation.TaskListContainerView;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f8795e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final e f8796h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskListContainerView f8797i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TaskListViewModel f8798j;

    public k(Object obj, View view, a aVar, e eVar, TaskListContainerView taskListContainerView) {
        super(obj, view, 9);
        this.f8795e = aVar;
        this.f8796h = eVar;
        this.f8797i = taskListContainerView;
    }

    public abstract void c(TaskListViewModel taskListViewModel);
}
