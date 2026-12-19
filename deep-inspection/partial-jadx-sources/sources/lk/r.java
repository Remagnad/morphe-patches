package lk;

import android.app.ActivityManager;
import android.content.ComponentName;
import android.os.UserHandle;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ t f17258e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(t tVar, Continuation continuation) {
        super(2, continuation);
        this.f17258e = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r(this.f17258e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) throws IllegalAccessException {
        ComponentName componentName;
        int iSemGetMyUserId;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        t tVar = this.f17258e;
        List<ActivityManager.RunningTaskInfo> visibleTasks = tVar.f17267m.b().getVisibleTasks();
        if (visibleTasks != null) {
            for (ActivityManager.RunningTaskInfo runningTaskInfo : visibleTasks) {
                if (runningTaskInfo == null || (componentName = runningTaskInfo.baseActivity) == null) {
                    componentName = runningTaskInfo != null ? runningTaskInfo.topActivity : null;
                    if (componentName == null) {
                    }
                }
                if (runningTaskInfo != null) {
                    tVar.f17267m.d().getClass();
                    iSemGetMyUserId = ge.a.d(runningTaskInfo);
                } else {
                    iSemGetMyUserId = UserHandle.semGetMyUserId();
                }
                if (!nm.j.b1(componentName.getPackageName(), tVar.f17274t)) {
                    UserHandle userHandleSemOf = UserHandle.semOf(iSemGetMyUserId);
                    gi.k.l(userHandleSemOf, "semOf(userId)");
                    copyOnWriteArrayList.add(new mm.f(new ComponentKey(componentName, userHandleSemOf), Boxing.boxInt(runningTaskInfo != null ? runningTaskInfo.taskId : -1)));
                }
            }
        }
        return copyOnWriteArrayList;
    }
}
