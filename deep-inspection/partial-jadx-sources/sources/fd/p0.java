package fd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11116e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11117h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11117h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p0 p0Var = new p0(this.f11117h, continuation);
        p0Var.f11116e = obj;
        return p0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p0) create((BaseItem) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f11116e;
        v0 v0Var = this.f11117h;
        LogTagBuildersKt.info(v0Var, "setEditStackedWidgetEventHandler() item: " + baseItem);
        int id2 = baseItem.getId();
        int id3 = v0Var.getHoneyData().getId();
        mm.n nVar = mm.n.f17980a;
        if (id2 != id3) {
            return nVar;
        }
        v0Var.f(false);
        return nVar;
    }
}
