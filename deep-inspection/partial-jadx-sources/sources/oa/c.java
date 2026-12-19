package oa;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f18771n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f18772e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final s f18773h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f18774i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final w f18775j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f18776k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AppscreenViewModel f18777l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ra.b f18778m;

    public c(Object obj, View view, RelativeLayout relativeLayout, s sVar, FrameLayout frameLayout, w wVar, FrameLayout frameLayout2) {
        super(obj, view, 2);
        this.f18772e = relativeLayout;
        this.f18773h = sVar;
        this.f18774i = frameLayout;
        this.f18775j = wVar;
        this.f18776k = frameLayout2;
    }

    public abstract void c(ra.b bVar);

    public abstract void d(AppscreenViewModel appscreenViewModel);
}
