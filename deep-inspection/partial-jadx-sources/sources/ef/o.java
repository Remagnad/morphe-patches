package ef;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f9796k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f9797e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ListExpandContainer f9798h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WidgetExpandViewModel f9799i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WidgetListViewModel f9800j;

    public o(Object obj, View view, i iVar, ListExpandContainer listExpandContainer) {
        super(obj, view, 1);
        this.f9797e = iVar;
        this.f9798h = listExpandContainer;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
