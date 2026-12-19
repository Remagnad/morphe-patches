package ef;

import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderLabelContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class w extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppCompatTextView f9823e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ListHeaderLabelContainer f9824h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppCompatTextView f9825i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WidgetListData f9826j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WidgetListViewModel f9827k;

    public w(Object obj, View view, AppCompatTextView appCompatTextView, ListHeaderLabelContainer listHeaderLabelContainer, AppCompatTextView appCompatTextView2) {
        super(obj, view, 0);
        this.f9823e = appCompatTextView;
        this.f9824h = listHeaderLabelContainer;
        this.f9825i = appCompatTextView2;
    }

    public abstract void c(WidgetListData widgetListData);

    public abstract void d(WidgetListViewModel widgetListViewModel);
}
