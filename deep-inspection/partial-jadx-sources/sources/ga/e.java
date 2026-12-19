package ga;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.google.android.material.tabs.TabLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TabLayout f12100e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f12101h;

    public e(Object obj, View view, TabLayout tabLayout) {
        super(obj, view, 1);
        this.f12100e = tabLayout;
    }

    public abstract void c(ApplistViewModel applistViewModel);
}
