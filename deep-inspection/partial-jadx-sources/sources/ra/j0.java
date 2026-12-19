package ra;

import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragTriggerType;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21513e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f21514h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragGuide f21515i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ DragInfo f21516j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(DragGuide dragGuide, DragInfo dragInfo, Continuation continuation) {
        super(2, continuation);
        this.f21515i = dragGuide;
        this.f21516j = dragInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j0 j0Var = new j0(this.f21515i, this.f21516j, continuation);
        j0Var.f21514h = obj;
        return j0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21513e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f21514h;
            this.f21514h = coroutineScope2;
            this.f21513e = 1;
            if (DelayKt.delay(300L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f21514h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            DragGuide dragGuide = this.f21515i;
            dragGuide.f6723i = null;
            DragInfo dragInfo = this.f21516j;
            dragInfo.getFromType().setDragTriggerType(DragTriggerType.FROM_GUIDE);
            i0 dragGuideDragListener = dragGuide.getDragGuideDragListener();
            if (dragGuideDragListener != null) {
                ((qa.b) ((k0) dragGuideDragListener).f21520b.f10082h).a(dragInfo.getDragItems().size());
            }
        }
        return mm.n.f17980a;
    }
}
