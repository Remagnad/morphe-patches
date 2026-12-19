package ef;

import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f9769e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WidgetExpandViewModel f9770h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WidgetListViewModel f9771i;

    public i(Object obj, View view, LinearLayout linearLayout) {
        super(obj, view, 0);
        this.f9769e = linearLayout;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
