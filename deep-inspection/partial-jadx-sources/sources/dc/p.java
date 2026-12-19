package dc;

import android.app.ActivityManager;
import android.app.SemTaskChangeCallback;
import android.content.ComponentName;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.Set;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements SemTaskChangeCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8736a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ProducerScope f8737b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ LogTag f8738c;

    public /* synthetic */ p(LogTag logTag, ProducerScope producerScope, int i6) {
        this.f8736a = i6;
        this.f8738c = logTag;
        this.f8737b = producerScope;
    }

    public final void onActivityRequestedOrientationChanged(int i6, int i10) {
        switch (this.f8736a) {
            case 0:
                LogTagBuildersKt.info((r) this.f8738c, "onActivityRequestedOrientationChanged - " + i6 + ", " + i10);
                break;
            default:
                LogTagBuildersKt.info((we.c) this.f8738c, "onActivityRequestedOrientationChanged - " + i6 + ", " + i10);
                break;
        }
    }

    public final void onTaskCreated(int i6, ComponentName componentName) {
        switch (this.f8736a) {
            case 0:
                LogTagBuildersKt.info((r) this.f8738c, "RunningTask - Created(" + i6 + ", " + componentName + ")");
                yc.g gVarB = ((r) this.f8738c).b(i6);
                if (gVarB != null) {
                    r rVar = (r) this.f8738c;
                    ProducerScope producerScope = this.f8737b;
                    rVar.getClass();
                    if (!nm.m.D0(r.f8742m, componentName != null ? componentName.getPackageName() : null)) {
                        producerScope.mo204trySendJP2dKIU(new yc.a(gVarB));
                    }
                }
                break;
            default:
                LogTagBuildersKt.info((we.c) this.f8738c, "RunningTask - Created(" + i6 + ", " + componentName + ")");
                ye.a aVarA = we.c.a((we.c) this.f8738c, i6);
                if (aVarA != null) {
                    we.c cVar = (we.c) this.f8738c;
                    ProducerScope producerScope2 = this.f8737b;
                    cVar.getClass();
                    if (!nm.m.D0(we.c.f25014j, componentName != null ? componentName.getPackageName() : null)) {
                        producerScope2.mo204trySendJP2dKIU(new ye.b(aVarA));
                    }
                }
                break;
        }
    }

    public final void onTaskDisplayChanged(int i6, int i10) {
        switch (this.f8736a) {
            case 0:
                yc.g gVarB = ((r) this.f8738c).b(i6);
                if (gVarB != null) {
                    ChannelResult.m209boximpl(this.f8737b.mo204trySendJP2dKIU(new yc.b(gVarB)));
                }
                break;
            default:
                ye.a aVarA = we.c.a((we.c) this.f8738c, i6);
                if (aVarA != null) {
                    ChannelResult.m209boximpl(this.f8737b.mo204trySendJP2dKIU(new ye.c(aVarA)));
                }
                break;
        }
    }

    public final void onTaskMovedToBack(ActivityManager.RunningTaskInfo runningTaskInfo) {
        switch (this.f8736a) {
            case 0:
                gi.k.m(runningTaskInfo, "taskInfo");
                yc.g gVarB = ((r) this.f8738c).b(runningTaskInfo.taskId);
                if (gVarB != null) {
                    r rVar = (r) this.f8738c;
                    ProducerScope producerScope = this.f8737b;
                    LogTagBuildersKt.info(rVar, "RunningTask - MovedToBack(" + runningTaskInfo.taskId + ")");
                    ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new yc.c(gVarB)));
                }
                break;
            default:
                gi.k.m(runningTaskInfo, "taskInfo");
                ye.a aVarA = we.c.a((we.c) this.f8738c, runningTaskInfo.taskId);
                if (aVarA != null) {
                    we.c cVar = (we.c) this.f8738c;
                    ProducerScope producerScope2 = this.f8737b;
                    LogTagBuildersKt.info(cVar, "RunningTask - MovedToBack(" + runningTaskInfo.taskId + ")");
                    ChannelResult.m209boximpl(producerScope2.mo204trySendJP2dKIU(new ye.d(aVarA)));
                }
                break;
        }
    }

    public final void onTaskMovedToFront(ActivityManager.RunningTaskInfo runningTaskInfo) {
        switch (this.f8736a) {
            case 0:
                gi.k.m(runningTaskInfo, "taskInfo");
                yc.g gVarB = ((r) this.f8738c).b(runningTaskInfo.taskId);
                if (gVarB != null) {
                    r rVar = (r) this.f8738c;
                    ProducerScope producerScope = this.f8737b;
                    LogTagBuildersKt.info(rVar, "RunningTask - MovedToFront(" + runningTaskInfo.taskId + ")");
                    ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(new yc.d(gVarB)));
                }
                break;
            default:
                gi.k.m(runningTaskInfo, "taskInfo");
                ye.a aVarA = we.c.a((we.c) this.f8738c, runningTaskInfo.taskId);
                if (aVarA != null) {
                    we.c cVar = (we.c) this.f8738c;
                    ProducerScope producerScope2 = this.f8737b;
                    LogTagBuildersKt.info(cVar, "RunningTask - MovedToFront(" + runningTaskInfo.taskId + ")");
                    ChannelResult.m209boximpl(producerScope2.mo204trySendJP2dKIU(new ye.e(aVarA)));
                }
                break;
        }
    }

    public final void onTaskRemoved(int i6) {
        switch (this.f8736a) {
            case 0:
                LogTagBuildersKt.info((r) this.f8738c, "RunningTask - Removed(" + i6 + ")");
                ProducerScope producerScope = this.f8737b;
                r rVar = (r) this.f8738c;
                Set set = r.f8742m;
                rVar.getClass();
                producerScope.mo204trySendJP2dKIU(new yc.e(new yc.g(i6, 0, null, null, false, null, 0, false, 1022)));
                break;
            default:
                LogTagBuildersKt.info((we.c) this.f8738c, "RunningTask - Removed(" + i6 + ")");
                ProducerScope producerScope2 = this.f8737b;
                we.c cVar = (we.c) this.f8738c;
                Set set2 = we.c.f25014j;
                cVar.getClass();
                producerScope2.mo204trySendJP2dKIU(new ye.f(new ye.a(i6, 0, null, null, false, null, 0, null, false, 1022)));
                break;
        }
    }
}
