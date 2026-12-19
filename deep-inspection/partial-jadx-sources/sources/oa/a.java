package oa;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f18760m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f18761e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f18762h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f18763i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final q f18764j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppscreenViewModel f18765k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ra.b f18766l;

    public a(Object obj, View view, LinearLayout linearLayout, LinearLayout linearLayout2, FrameLayout frameLayout, q qVar) {
        super(obj, view, 1);
        this.f18761e = linearLayout;
        this.f18762h = linearLayout2;
        this.f18763i = frameLayout;
        this.f18764j = qVar;
    }

    public abstract void c(ra.b bVar);

    public abstract void d(AppscreenViewModel appscreenViewModel);
}
