package ef;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final s f9721e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u f9722h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final w f9723i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WidgetListViewModel f9724j;

    public c(Object obj, View view, s sVar, u uVar, w wVar) {
        super(obj, view, 3);
        this.f9721e = sVar;
        this.f9722h = uVar;
        this.f9723i = wVar;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
