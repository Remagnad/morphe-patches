package ga;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.applist.presentation.AppsMonetizeContainer;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f12104i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppsMonetizeContainer f12105e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f12106h;

    public g(Object obj, View view, AppsMonetizeContainer appsMonetizeContainer) {
        super(obj, view, 2);
        this.f12105e = appsMonetizeContainer;
    }

    public abstract void c(ApplistViewModel applistViewModel);
}
