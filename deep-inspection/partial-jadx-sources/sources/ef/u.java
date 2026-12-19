package ef;

import android.view.View;
import androidx.appcompat.widget.AppCompatImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppCompatImageView f9819e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WidgetListData f9820h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WidgetListViewModel f9821i;

    public u(Object obj, View view, AppCompatImageView appCompatImageView) {
        super(obj, view, 0);
        this.f9819e = appCompatImageView;
    }

    public abstract void c(WidgetListData widgetListData);

    public abstract void d(WidgetListViewModel widgetListViewModel);
}
