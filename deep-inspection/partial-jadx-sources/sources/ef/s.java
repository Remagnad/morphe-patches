package ef;

import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppCompatTextView f9815e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WidgetListData f9816h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WidgetListViewModel f9817i;

    public s(Object obj, View view, AppCompatTextView appCompatTextView) {
        super(obj, view, 0);
        this.f9815e = appCompatTextView;
    }

    public abstract void c(WidgetListData widgetListData);

    public abstract void d(WidgetListViewModel widgetListViewModel);
}
