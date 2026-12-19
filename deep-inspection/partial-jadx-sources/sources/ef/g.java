package ef;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.AddWidgetView;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AddWidgetView f9746e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoordinatorLayout f9747h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f9748i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FrameLayout f9749j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final c f9750k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f9751l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public WidgetListViewModel f9752m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WidgetExpandViewModel f9753n;

    public g(Object obj, View view, AddWidgetView addWidgetView, CoordinatorLayout coordinatorLayout, LinearLayout linearLayout, FrameLayout frameLayout, c cVar, e eVar) {
        super(obj, view, 4);
        this.f9746e = addWidgetView;
        this.f9747h = coordinatorLayout;
        this.f9748i = linearLayout;
        this.f9749j = frameLayout;
        this.f9750k = cVar;
        this.f9751l = eVar;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
