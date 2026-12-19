package com.honeyspace.core.repository;

import android.content.Context;
import android.os.Process;
import android.os.UserHandle;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class l2 implements RecentTaskDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f6008e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f6009h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final g5.d f6010i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6011j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableStateFlow f6012k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableSharedFlow f6013l;

    @Inject
    public l2(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, g5.d dVar) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "dispatcher");
        gi.k.m(dVar, "recentTasks");
        this.f6008e = coroutineScope;
        this.f6009h = coroutineDispatcher;
        this.f6010i = dVar;
        this.f6011j = "RecentTaskDataSourceImpl";
        this.f6012k = StateFlowKt.MutableStateFlow(nm.o.f18313e);
        this.f6013l = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new g2(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new j2(this, null), 3, null);
    }

    public static final List a(l2 l2Var) {
        l2Var.getClass();
        UserHandleWrapper userHandleWrapper = UserHandleWrapper.INSTANCE;
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        gi.k.l(userHandleMyUserHandle, "myUserHandle()");
        GroupedRecentTaskInfo[] groupedRecentTaskInfoArrJ = l2Var.f6010i.J(Integer.MAX_VALUE, 2, userHandleWrapper.getIdentifier(userHandleMyUserHandle));
        gi.k.l(groupedRecentTaskInfoArrJ, "recentTasks.getRecentTas…myUserHandle())\n        )");
        return nm.j.m1(groupedRecentTaskInfoArrJ);
    }

    @Override // com.honeyspace.sdk.source.RecentTaskDataSource
    public final StateFlow getCachedList() {
        return this.f6012k;
    }

    @Override // com.honeyspace.sdk.source.RecentTaskDataSource
    public final Object getRecentTaskData(boolean z2, Continuation continuation) {
        LogTagBuildersKt.debug(this, "getRecentTaskData force: " + z2);
        if (!z2) {
            return (List) this.f6012k.getValue();
        }
        return BuildersKt.withContext(this.f6009h, new k2(this, null), continuation);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6011j;
    }
}
