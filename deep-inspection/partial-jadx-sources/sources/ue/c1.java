package ue;

import android.content.Context;
import android.widget.Toast;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.sdk.transition.ShellTransition;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class c1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f23822e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Runnable f23823h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Task f23824i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ShellTransition.TaskInfo f23825j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(boolean z2, Runnable runnable, Task task, ShellTransition.TaskInfo taskInfo, Continuation continuation) {
        super(2, continuation);
        this.f23822e = z2;
        this.f23823h = runnable;
        this.f23824i = task;
        this.f23825j = taskInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c1(this.f23822e, this.f23823h, this.f23824i, this.f23825j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c1 c1Var = (c1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        c1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (this.f23822e) {
            this.f23823h.run();
        } else {
            Context context = this.f23825j.getTargetView().getContext();
            gi.k.l(context, "info.targetView.context");
            String str = ge.b.f12119a;
            Task task = this.f23824i;
            gi.k.m(task, "<this>");
            Task.TaskKey taskKey = task.key;
            ge.b.a("Failed to launch task (task=" + taskKey.baseIntent + " userId=" + taskKey.userId + ")");
            Toast.makeText(context, R.string.activity_not_available, 0).show();
        }
        return mm.n.f17980a;
    }
}
