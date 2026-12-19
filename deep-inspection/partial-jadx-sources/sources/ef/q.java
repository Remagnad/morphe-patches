package ef;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListHeaderContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q extends ViewDataBinding {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f9803p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s f9804e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ListHeaderContainer f9805h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f9806i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final u f9807j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final w f9808k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final a0 f9809l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final y f9810m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public WidgetListData f9811n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public WidgetListViewModel f9812o;

    public q(Object obj, View view, s sVar, ListHeaderContainer listHeaderContainer, View view2, u uVar, w wVar, a0 a0Var, y yVar) {
        super(obj, view, 5);
        this.f9804e = sVar;
        this.f9805h = listHeaderContainer;
        this.f9806i = view2;
        this.f9807j = uVar;
        this.f9808k = wVar;
        this.f9809l = a0Var;
        this.f9810m = yVar;
    }

    public abstract void c(WidgetListData widgetListData);

    public abstract void d(WidgetListViewModel widgetListViewModel);
}
