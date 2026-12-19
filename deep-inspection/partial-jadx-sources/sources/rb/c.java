package rb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HomeView f21574e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public HomescreenViewModel f21575h;

    public c(Object obj, View view, HomeView homeView) {
        super(obj, view, 5);
        this.f21574e = homeView;
    }

    public abstract void c(HomescreenViewModel homescreenViewModel);
}
