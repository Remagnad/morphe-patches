package hf;

import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13674e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(WidgetListViewModel widgetListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13674e = widgetListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f13674e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WidgetListViewModel widgetListViewModel = this.f13674e;
        widgetListViewModel.G++;
        widgetListViewModel.f7426e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putInt("max_stack_widget_guide_count", widgetListViewModel.G).apply();
        return mm.n.f17980a;
    }
}
