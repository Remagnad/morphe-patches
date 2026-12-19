package ga;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistContainer;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f12090n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ApplistContainer f12091e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ApplistFastRecyclerView f12092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final PageIndicatorBinding f12093i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final e f12094j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f12095k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ApplistViewModel f12096l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public FastRecyclerViewModel f12097m;

    public c(Object obj, View view, ApplistContainer applistContainer, ApplistFastRecyclerView applistFastRecyclerView, PageIndicatorBinding pageIndicatorBinding, e eVar, FrameLayout frameLayout) {
        super(obj, view, 12);
        this.f12091e = applistContainer;
        this.f12092h = applistFastRecyclerView;
        this.f12093i = pageIndicatorBinding;
        this.f12094j = eVar;
        this.f12095k = frameLayout;
    }

    public abstract void c(FastRecyclerViewModel fastRecyclerViewModel);

    public abstract void d(ApplistViewModel applistViewModel);
}
