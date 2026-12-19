package yd;

import a7.g;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import gi.k;
import gl.q;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends c {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final CombinedDexInfo f26080m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f26081n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Context f26082o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ValueAnimator f26083p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final SharedPreferences f26084q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f26085r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f26086s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f26087t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f26088u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f26089v;
    public final MutableStateFlow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final StateFlow f26090x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(View view, ud.a aVar, TaskbarViewModel taskbarViewModel, CombinedDexInfo combinedDexInfo) {
        super(view, aVar, taskbarViewModel);
        k.m(aVar, "binding");
        k.m(taskbarViewModel, "taskbarViewModel");
        this.f26080m = combinedDexInfo;
        this.f26081n = "AttachToTaskbarWindow";
        Context context = view.getContext();
        this.f26082o = context;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(1.0f, 0.9f);
        valueAnimatorOfFloat.setDuration(400L);
        valueAnimatorOfFloat.addUpdateListener(new g(9, aVar));
        this.f26083p = valueAnimatorOfFloat;
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0);
        this.f26084q = sharedPreferences;
        this.f26085r = sharedPreferences.getBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_TIPS_SHOWN, false);
        this.f26086s = sharedPreferences.getBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_HIDE_TIPS_SHOWN, false);
        this.f26087t = sharedPreferences.getBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_STASH_TIPS_SHOWN, false);
        this.f26088u = sharedPreferences.getInt(TaskbarUtil.PREFS_ENTER_APP_COUNT, 0);
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.FALSE);
        this.w = MutableStateFlow;
        this.f26090x = FlowKt.asStateFlow(MutableStateFlow);
    }

    @Override // yd.c
    public final void b() {
        androidx.picker.features.composable.widget.b bVar = new androidx.picker.features.composable.widget.b(10, this);
        View view = this.f26091e;
        view.setOnTouchListener(bVar);
        view.setOnLongClickListener(new a(this, 0));
    }

    public final boolean c() {
        return 5 == this.f26082o.getResources().getConfiguration().semDisplayDeviceType;
    }

    public final boolean d() {
        MutableStateFlow state = HoneySharedDataKt.getState(((q) this.f26096l).getHoneySharedData(), "TaskbarState");
        return state != null && ((Number) state.getValue()).intValue() == 1;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f26081n;
    }
}
