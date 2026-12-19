package sc;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class j extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f22448e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f22449h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final e f22450i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final h f22451j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f22452k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final l f22453l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final o f22454m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final FrameLayout f22455n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public RecentscreenViewModel f22456o;

    public j(Object obj, View view, a aVar, c cVar, e eVar, h hVar, FrameLayout frameLayout, l lVar, o oVar, FrameLayout frameLayout2) {
        super(obj, view, 20);
        this.f22448e = aVar;
        this.f22449h = cVar;
        this.f22450i = eVar;
        this.f22451j = hVar;
        this.f22452k = frameLayout;
        this.f22453l = lVar;
        this.f22454m = oVar;
        this.f22455n = frameLayout2;
    }

    public abstract void c(RecentscreenViewModel recentscreenViewModel);
}
