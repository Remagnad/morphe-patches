package bd;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final StackedWidgetContainer f3755e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final StackedWidgetFastRecyclerView f3756h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PageIndicatorBinding f3757i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public StackedWidgetViewModel f3758j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public FastRecyclerViewModel f3759k;

    public c(Object obj, View view, StackedWidgetContainer stackedWidgetContainer, StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView, PageIndicatorBinding pageIndicatorBinding) {
        super(obj, view, 2);
        this.f3755e = stackedWidgetContainer;
        this.f3756h = stackedWidgetFastRecyclerView;
        this.f3757i = pageIndicatorBinding;
    }

    public abstract void c(FastRecyclerViewModel fastRecyclerViewModel);

    public abstract void d(StackedWidgetViewModel stackedWidgetViewModel);
}
