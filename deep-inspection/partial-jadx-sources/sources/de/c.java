package de;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.tasklist.presentation.DigitalWellBeing;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import java.time.Duration;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DigitalWellBeing f8758e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Duration f8759h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f8760i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TaskListViewModel f8761j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f8762k;

    public c(Object obj, View view, DigitalWellBeing digitalWellBeing) {
        super(obj, view, 2);
        this.f8758e = digitalWellBeing;
    }

    public abstract void c(Duration duration);

    public abstract void d(String str);

    public abstract void e(TaskListViewModel taskListViewModel);

    public abstract void f(Integer num);
}
