package zd;

import android.content.Intent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f26364e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26365h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26365h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f26365h, continuation);
        hVar.f26364e = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h hVar = (h) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        hVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean booleanExtra = ((Intent) this.f26364e).getBooleanExtra(TaskbarConstants.PLAYER_IS_LOCKED, false);
        TaskbarViewModel taskbarViewModel = this.f26365h;
        LogTagBuildersKt.info(taskbarViewModel, "player locked = " + booleanExtra);
        taskbarViewModel.W.setValue(Boxing.boxBoolean(booleanExtra));
        return mm.n.f17980a;
    }
}
