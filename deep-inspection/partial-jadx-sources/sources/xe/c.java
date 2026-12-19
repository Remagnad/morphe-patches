package xe;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f25625m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f25626e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f25627h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecyclerView f25628i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FrameLayout f25629j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public af.a f25630k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TaskSwitcherViewModel f25631l;

    public c(Object obj, View view, LinearLayout linearLayout, LinearLayout linearLayout2, RecyclerView recyclerView, FrameLayout frameLayout) {
        super(obj, view, 1);
        this.f25626e = linearLayout;
        this.f25627h = linearLayout2;
        this.f25628i = recyclerView;
        this.f25629j = frameLayout;
    }

    public abstract void c(af.a aVar);

    public abstract void d(TaskSwitcherViewModel taskSwitcherViewModel);
}
