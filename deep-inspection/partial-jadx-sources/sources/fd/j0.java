package fd;

import com.honeyspace.sdk.source.entity.AddWidgetAndShortcutData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11080e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11081h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11081h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j0 j0Var = new j0(this.f11081h, continuation);
        j0Var.f11080e = obj;
        return j0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j0) create((AddWidgetAndShortcutData) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        AddWidgetAndShortcutData addWidgetAndShortcutData = (AddWidgetAndShortcutData) this.f11080e;
        int stackedWidgetId = addWidgetAndShortcutData.getStackedWidgetId();
        v0 v0Var = this.f11081h;
        int id2 = v0Var.getHoneyData().getId();
        mm.n nVar = mm.n.f17980a;
        if (stackedWidgetId == id2 && addWidgetAndShortcutData.getStackedWidgetId() != -1) {
            v0Var.e().b(addWidgetAndShortcutData.getWidgetItem(), v0Var.e().f7150x.size());
            v0.b(v0Var);
            v0Var.j();
        }
        return nVar;
    }
}
