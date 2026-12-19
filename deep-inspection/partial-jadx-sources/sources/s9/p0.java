package s9;

import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.honeyspace.search.ui.honeypot.presentation.content.animatable.EnterAnimateRecyclerView;
import com.sec.android.app.launcher.R;
import java.util.List;
import java.util.concurrent.CountDownLatch;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;

/* JADX INFO: loaded from: classes.dex */
public final class p0 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f22247f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public EnterAnimateRecyclerView f22248g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public View f22249h;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ContentsViewModel f22254m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f22242a = "ContentsUI";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22243b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Handler f22244c = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final m0 f22245d = new m0(this);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public List f22246e = nm.o.f18313e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f22250i = f9.o.c();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f22251j = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CoroutineScope f22252k = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getDefault()));

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CountDownLatch f22253l = new CountDownLatch(1);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final o0 f22255n = new o0(this);

    @Inject
    public p0() {
    }

    public static void b(EnterAnimateRecyclerView enterAnimateRecyclerView) {
        Configuration configuration = enterAnimateRecyclerView.getContext().getResources().getConfiguration();
        gi.k.l(configuration, "recyclerView.context.resources.configuration");
        boolean z2 = (configuration.uiMode & 48) == 32;
        int color = z2 ? enterAnimateRecyclerView.getContext().getResources().getColor(R.color.sesl_scrollbar_handle_tint_color_dark, null) : enterAnimateRecyclerView.getContext().getResources().getColor(R.color.sesl_scrollbar_handle_tint_color_light, null);
        Drawable verticalScrollbarThumbDrawable = enterAnimateRecyclerView.getVerticalScrollbarThumbDrawable();
        if (verticalScrollbarThumbDrawable != null) {
            verticalScrollbarThumbDrawable.setTint(color);
        }
        enterAnimateRecyclerView.seslSetGoToTopEnabled(true, !z2);
    }

    public final void a(int i6) {
        com.honeyspace.ui.common.parser.a.u(i6, "deviceMode");
        Log.i(this.f22242a, "setDeviceMode : ".concat(i4.e.C(i6)));
        this.f22251j = i6;
        ContentsViewModel contentsViewModel = this.f22254m;
        if (contentsViewModel != null) {
            contentsViewModel.b(i6);
        }
        this.f22253l.countDown();
    }
}
