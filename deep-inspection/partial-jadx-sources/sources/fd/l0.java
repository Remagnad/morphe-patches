package fd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f11094e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v0 f11095h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(v0 v0Var, Continuation continuation) {
        super(2, continuation);
        this.f11095h = v0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f11095h, continuation);
        l0Var.f11094e = ((Number) obj).intValue();
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l0 l0Var = (l0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f11094e;
        v0 v0Var = this.f11095h;
        bd.c cVar = v0Var.f11150r;
        if (cVar != null) {
            StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = cVar.f3756h;
            int currentPage = stackedWidgetFastRecyclerView.getCurrentPage();
            LogTagBuildersKt.info(v0Var, "setAutoRotationFlow() idx: " + i6 + ", currentItem: " + currentPage);
            if (i6 != currentPage) {
                cd.g gVar = v0Var.e().f7146s;
                if (gVar != null) {
                    gVar.f4548d = currentPage;
                }
                stackedWidgetFastRecyclerView.snapToPage(i6);
                LogTagBuildersKt.info(v0Var, "Do auto rotation. snapToPage " + i6);
                SALogging.insertEventLog$default(v0Var.f11146n, v0Var.getContext(), SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.STACKED_WIDGET_AUTOROTATION, 0L, null, null, 56, null);
            }
        }
        return mm.n.f17980a;
    }
}
