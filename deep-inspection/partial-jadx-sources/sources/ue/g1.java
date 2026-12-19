package ue;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class g1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ee.b f23855e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23856h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(ee.b bVar, TaskViewModel taskViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23855e = bVar;
        this.f23856h = taskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g1(this.f23855e, this.f23856h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Task task = (Task) this.f23855e.f9705a.get(0);
        fe.a aVar = this.f23856h.f7358i;
        String packageName = task.getTopComponent().getPackageName();
        gi.k.l(packageName, "task.topComponent.packageName");
        return ((ce.a) aVar).a(task.key.userId, packageName);
    }
}
