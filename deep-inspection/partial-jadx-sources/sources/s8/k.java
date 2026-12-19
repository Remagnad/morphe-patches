package s8;

import android.app.ActivityManager;
import android.app.IApplicationThread;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;
import android.view.IRecentsAnimationRunner;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.ArrayList;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class k extends g5.c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f22041e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g5.d f22042h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g5.d f22043i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f22044j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CoroutineDispatcher f22045k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h f22046l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f22047m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f22048n;

    @Inject
    public k(CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher) {
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "dispatcher");
        g5.a aVar = new g5.a();
        this.f22041e = coroutineScope;
        this.f22042h = aVar;
        this.f22043i = aVar;
        this.f22044j = "RecentTasks";
        this.f22045k = coroutineDispatcher.limitedParallelism(1);
        this.f22046l = new h(this);
        this.f22047m = new ArrayList();
        this.f22048n = new j(this);
    }

    @Override // g5.d
    public final void F(g5.g gVar) {
        gi.k.m(gVar, "listener");
        this.f22047m.remove(gVar);
    }

    @Override // g5.d
    public final GroupedRecentTaskInfo[] J(int i6, int i10, int i11) {
        LogTagBuildersKt.debug(this, "getRecentTasks() called with: numTasks = " + i6 + ", userId = " + i11);
        try {
            GroupedRecentTaskInfo[] groupedRecentTaskInfoArrJ = this.f22042h.J(i6, i10, i11);
            return groupedRecentTaskInfoArrJ == null ? new GroupedRecentTaskInfo[0] : groupedRecentTaskInfoArrJ;
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "getRecentTasks " + e3);
            return new GroupedRecentTaskInfo[0];
        }
    }

    @Override // g5.d
    public final ActivityManager.RunningTaskInfo[] P(int i6) {
        return this.f22043i.P(i6);
    }

    @Override // g5.d
    public final void S(PendingIntent pendingIntent, Intent intent, Bundle bundle, IApplicationThread iApplicationThread, IRecentsAnimationRunner iRecentsAnimationRunner) {
        gi.k.m(iRecentsAnimationRunner, "runner");
        this.f22042h.S(pendingIntent, intent, bundle, iApplicationThread, iRecentsAnimationRunner);
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22043i.asBinder();
    }

    @Override // g5.d
    public final void d(g5.j jVar) {
        gi.k.m(jVar, "listener");
        LogTagBuildersKt.info(this, "Not support");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22044j;
    }

    @Override // g5.d
    public final void y(g5.g gVar) {
        gi.k.m(gVar, "listener");
        this.f22047m.add(gVar);
    }
}
