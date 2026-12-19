package ce;

import android.content.Context;
import android.os.Process;
import com.android.wm.shell.util.GroupedRecentTaskInfo;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements fe.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4597a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CoroutineDispatcher f4598b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g5.d f4599c;

    @Inject
    public l(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, g5.d dVar) {
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "dispatcher");
        gi.k.m(dVar, "recentTasks");
        this.f4597a = context;
        this.f4598b = coroutineDispatcher;
        this.f4599c = dVar;
    }

    public static final List a(l lVar) {
        lVar.getClass();
        GroupedRecentTaskInfo[] groupedRecentTaskInfoArrJ = lVar.f4599c.J(Integer.MAX_VALUE, 2, Process.myUserHandle().semGetIdentifier());
        gi.k.l(groupedRecentTaskInfoArrJ, "recentTasks.getRecentTas…GetIdentifier()\n        )");
        return GroupTask.Companion.convertTaskList(nm.j.m1(groupedRecentTaskInfoArrJ), lVar.f4597a);
    }
}
