package fd;

import android.animation.ValueAnimator;
import android.view.animation.AccelerateDecelerateInterpolator;
import androidx.viewpager2.widget.ViewPager2;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditContainer;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditTabLayout;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import y0.g1;

/* JADX INFO: loaded from: classes2.dex */
public final class y implements c, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final StackedWidgetEditContainer f11159e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ViewPager2 f11160h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final StackedWidgetEditTabLayout f11161i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoroutineScope f11162j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyScreenManager f11163k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySharedData f11164l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StackedWidgetViewModel f11165m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f11166n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final um.a f11167o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final um.a f11168p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f11169q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Job f11170r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Job f11171s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Job f11172t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Job f11173u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Job f11174v;
    public d w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f11175x;

    public y(StackedWidgetEditContainer stackedWidgetEditContainer, ViewPager2 viewPager2, StackedWidgetEditTabLayout stackedWidgetEditTabLayout, CoroutineScope coroutineScope, HoneyScreenManager honeyScreenManager, HoneySharedData honeySharedData, StackedWidgetViewModel stackedWidgetViewModel, boolean z2, f0 f0Var, f0 f0Var2) {
        gi.k.m(coroutineScope, "honeyPotScope");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(stackedWidgetViewModel, "viewModel");
        this.f11159e = stackedWidgetEditContainer;
        this.f11160h = viewPager2;
        this.f11161i = stackedWidgetEditTabLayout;
        this.f11162j = coroutineScope;
        this.f11163k = honeyScreenManager;
        this.f11164l = honeySharedData;
        this.f11165m = stackedWidgetViewModel;
        this.f11166n = z2;
        this.f11167o = f0Var;
        this.f11168p = f0Var2;
        this.f11169q = "StackedWidgetEditDragOperator";
        this.f11175x = -1;
    }

    public static void e(y yVar, ViewPager2 viewPager2, int i6) {
        AccelerateDecelerateInterpolator accelerateDecelerateInterpolator = new AccelerateDecelerateInterpolator();
        int width = viewPager2.getWidth();
        yVar.getClass();
        StringBuilder sbS = android.support.v4.media.e.s("setCurrentItem from=", i6, " to=", viewPager2.getCurrentItem(), ", page width=");
        sbS.append(width);
        LogTagBuildersKt.info(yVar, sbS.toString());
        int currentItem = yVar.f11166n ? width * (-(i6 - viewPager2.getCurrentItem())) : width * (i6 - viewPager2.getCurrentItem());
        kotlin.jvm.internal.x xVar = new kotlin.jvm.internal.x();
        ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(0, currentItem);
        valueAnimatorOfInt.addUpdateListener(new g1(6, xVar, viewPager2));
        valueAnimatorOfInt.addListener(new u(viewPager2, 1));
        valueAnimatorOfInt.addListener(new u(viewPager2, 0));
        valueAnimatorOfInt.setInterpolator(accelerateDecelerateInterpolator);
        valueAnimatorOfInt.setDuration(200L);
        valueAnimatorOfInt.start();
    }

    public final void a() {
        Job job = this.f11173u;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f11173u = null;
    }

    public final void b() {
        Job job = this.f11174v;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        this.f11174v = null;
    }

    public final boolean c() {
        Job job = this.f11171s;
        if (job != null && job.isCompleted()) {
            Job job2 = this.f11173u;
            if (!(job2 != null && job2.isActive())) {
                Job job3 = this.f11174v;
                if (!(job3 != null && job3.isActive())) {
                    return true;
                }
            }
        }
        return false;
    }

    public final boolean d() {
        int currentItem = this.f11160h.getCurrentItem();
        d dVar = this.w;
        if (dVar != null) {
            return currentItem == ((h) dVar).f11065o.size() + (-1);
        }
        gi.k.Z("stackedWidgetDragCallback");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f11169q;
    }
}
