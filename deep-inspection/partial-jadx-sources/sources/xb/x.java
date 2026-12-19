package xb;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.entity.LocateWidgetData;
import com.honeyspace.ui.common.data.WidgetListOption;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25393h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25393h = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x xVar = new x(this.f25393h, continuation);
        xVar.f25392e = obj;
        return xVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        x xVar = (x) create((LocateWidgetData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        xVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LocateWidgetData locateWidgetData = (LocateWidgetData) this.f25392e;
        this.f25393h.l(new WidgetListOption(null, null, HomeScreen.WidgetList.INSTANCE, false, null, null, 0, locateWidgetData.getText(), locateWidgetData.getExpandComponent(), 115, null));
        return mm.n.f17980a;
    }
}
