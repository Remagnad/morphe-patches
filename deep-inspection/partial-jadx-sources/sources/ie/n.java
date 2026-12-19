package ie;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import dagger.hilt.EntryPoints;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14412e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f14413h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f14414i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public o f14415j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public TaskListViewModel f14416k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public TaskViewModel f14417l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CoroutineScope f14418m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public CoroutineScope f14419n;

    @Inject
    public n(Context context, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "immediateDispatcher");
        this.f14412e = context;
        this.f14413h = coroutineDispatcher;
        this.f14414i = "GestureEventController";
    }

    public final HoneySpaceManager a() {
        return HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.f14412e), SingletonEntryPoint.class)).getHoneySpaceUtility(), 0, 1, null);
    }

    public final int b() {
        MutableStateFlow state = HoneySharedDataKt.getState(a().getHoneySharedData(), "RunningTaskId");
        if (state != null) {
            return ((Number) state.getValue()).intValue();
        }
        return -1;
    }

    public final void c() {
        LogTagBuildersKt.info(this, "notifyFinishHomeToRecentAnimation");
        CoroutineScope coroutineScope = this.f14418m;
        if (coroutineScope != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, this.f14413h, null, new l(this, null), 2, null);
        }
        TaskViewModel taskViewModel = this.f14417l;
        if (taskViewModel != null) {
            taskViewModel.f7372x.clear();
        } else {
            gi.k.Z("taskViewModel");
            throw null;
        }
    }

    public final void d() {
        CoroutineScope coroutineScope = this.f14419n;
        if (coroutineScope != null) {
            CoroutineScopeKt.cancel$default(coroutineScope, null, 1, null);
        }
        CoroutineScope CoroutineScope = CoroutineScopeKt.CoroutineScope(this.f14413h);
        BuildersKt__Builders_commonKt.launch$default(CoroutineScope, null, null, new m(this, null), 3, null);
        this.f14419n = CoroutineScope;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14414i;
    }
}
