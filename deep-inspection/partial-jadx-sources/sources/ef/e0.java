package ef;

import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListRecyclerView;
import com.honeyspace.ui.honeypots.widgetlist.presentation.WidgetListContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ListRecyclerView f9736e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppCompatTextView f9737h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final i0 f9738i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final WidgetListContainer f9739j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WidgetListViewModel f9740k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WidgetExpandViewModel f9741l;

    public e0(Object obj, View view, ListRecyclerView listRecyclerView, AppCompatTextView appCompatTextView, i0 i0Var, WidgetListContainer widgetListContainer) {
        super(obj, view, 5);
        this.f9736e = listRecyclerView;
        this.f9737h = appCompatTextView;
        this.f9738i = i0Var;
        this.f9739j = widgetListContainer;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
