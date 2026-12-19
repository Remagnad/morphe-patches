package ue;

import android.content.pm.ActivityInfo;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.system.PackageManagerWrapper;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class m1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23919e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f23920h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23921i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ um.c f23922j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(List list, TaskViewModel taskViewModel, um.c cVar, Continuation continuation) {
        super(2, continuation);
        this.f23920h = list;
        this.f23921i = taskViewModel;
        this.f23922j = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m1 m1Var = new m1(this.f23920h, this.f23921i, this.f23922j, continuation);
        m1Var.f23919e = obj;
        return m1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m1 m1Var = (m1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CoroutineScope coroutineScope = (CoroutineScope) this.f23919e;
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = "";
        List list = this.f23920h;
        Iterator it = list.iterator();
        int i6 = 0;
        while (true) {
            boolean zHasNext = it.hasNext();
            TaskViewModel taskViewModel = this.f23921i;
            if (!zHasNext) {
                BuildersKt__Builders_commonKt.launch$default(coroutineScope, taskViewModel.f7360k, null, new l1(this.f23922j, zVar, null), 2, null);
                Iterator it2 = list.iterator();
                while (it2.hasNext()) {
                    ((Task) it2.next()).titleDescription = (String) zVar.f16619e;
                }
                return mm.n.f17980a;
            }
            Object next = it.next();
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            Task task = (Task) next;
            if (i6 == 0) {
                taskViewModel.getClass();
                ActivityInfo activityInfo = PackageManagerWrapper.getInstance().getActivityInfo(task.key.getComponent(), task.key.userId);
                if (activityInfo != null) {
                    zVar.f16619e = TaskViewModel.b(taskViewModel, task, activityInfo);
                }
            } else {
                taskViewModel.getClass();
                ActivityInfo activityInfo2 = PackageManagerWrapper.getInstance().getActivityInfo(task.key.getComponent(), task.key.userId);
                if (activityInfo2 != null) {
                    zVar.f16619e = zVar.f16619e + ", " + TaskViewModel.b(taskViewModel, task, activityInfo2);
                }
            }
            i6 = i10;
        }
    }
}
