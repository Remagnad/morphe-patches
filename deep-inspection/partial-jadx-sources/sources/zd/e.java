package zd;

import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26358e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26359h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26359h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f26359h, continuation);
        eVar.f26358e = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f26358e;
        TaskbarViewModel taskbarViewModel = this.f26359h;
        if (num == null || num.intValue() != 1) {
            taskbarViewModel.m(false);
        }
        taskbarViewModel.f7247e0.setValue(Boxing.boxInt(num != null ? num.intValue() : 0));
        return mm.n.f17980a;
    }
}
