package de;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FloatingActionButton f8801e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ee.b f8802h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TaskListViewModel f8803i;

    public m(Object obj, View view, FloatingActionButton floatingActionButton) {
        super(obj, view, 5);
        this.f8801e = floatingActionButton;
    }
}
