package ef;

import android.view.View;
import androidx.appcompat.widget.AppCompatCheckBox;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class y extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppCompatCheckBox f9829e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WidgetListData f9830h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WidgetListViewModel f9831i;

    public y(Object obj, View view, AppCompatCheckBox appCompatCheckBox) {
        super(obj, view, 0);
        this.f9829e = appCompatCheckBox;
    }

    public abstract void c(WidgetListData widgetListData);

    public abstract void d(WidgetListViewModel widgetListViewModel);
}
