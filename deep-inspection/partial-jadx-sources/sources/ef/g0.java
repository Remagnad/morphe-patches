package ef;

import android.view.View;
import android.widget.LinearLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ExpandedWidgetViewTablet;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.WidgetListContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ListRecyclerView f9754e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppCompatTextView f9755h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i0 f9756i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c0 f9757j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinearLayout f9758k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ExpandedWidgetViewTablet f9759l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final WidgetListContainer f9760m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WidgetListViewModel f9761n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public WidgetExpandViewModel f9762o;

    public g0(Object obj, View view, ListRecyclerView listRecyclerView, AppCompatTextView appCompatTextView, i0 i0Var, c0 c0Var, LinearLayout linearLayout, ExpandedWidgetViewTablet expandedWidgetViewTablet, WidgetListContainer widgetListContainer) {
        super(obj, view, 6);
        this.f9754e = listRecyclerView;
        this.f9755h = appCompatTextView;
        this.f9756i = i0Var;
        this.f9757j = c0Var;
        this.f9758k = linearLayout;
        this.f9759l = expandedWidgetViewTablet;
        this.f9760m = widgetListContainer;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
