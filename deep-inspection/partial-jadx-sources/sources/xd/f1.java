package xd;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f25484e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CombinedDexInfo f25485h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskbarVisibilityController f25486i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f25487j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final TaskbarUtil f25488k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final String f25489l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f25490m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Job f25491n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Job f25492o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f25493p;

    @Inject
    public f1(@ApplicationContext Context context, CombinedDexInfo combinedDexInfo, TaskbarVisibilityController taskbarVisibilityController, HoneySharedData honeySharedData, TaskbarUtil taskbarUtil) {
        gi.k.m(context, "context");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(taskbarVisibilityController, "taskbarVisibilityController");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f25484e = context;
        this.f25485h = combinedDexInfo;
        this.f25486i = taskbarVisibilityController;
        this.f25487j = honeySharedData;
        this.f25488k = taskbarUtil;
        this.f25489l = "TaskbarStateChangeAnimator";
        this.f25490m = context.getResources().getDimensionPixelSize(R.dimen.task_bar_animation_translation_y);
    }

    public final void a(TaskbarView taskbarView, boolean z2, Runnable runnable) {
        LogTagBuildersKt.info(this, "animateStash() called with: isStash:" + z2 + " isTaskbarVisible: " + b());
        if (this.f25493p == z2) {
            LogTagBuildersKt.info(this, "already operate stash");
            return;
        }
        this.f25493p = z2;
        Job job = this.f25491n;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        Job job2 = this.f25492o;
        if (job2 != null && job2.isActive()) {
            Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
        }
        this.f25492o = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(taskbarView), null, null, new c1(taskbarView, z2, runnable, this, null), 3, null);
    }

    public final boolean b() {
        MutableStateFlow state = HoneySharedDataKt.getState(this.f25487j, "TaskbarState");
        return state != null && ((Number) state.getValue()).intValue() == 1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25489l;
    }
}
