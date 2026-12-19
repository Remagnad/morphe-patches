package hf;

import com.honeyspace.ui.common.widget.WidgetData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WidgetExpandViewModel f13626e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f13627h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13628i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f13629j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f13630k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ArrayList f13631l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WidgetExpandViewModel f13632m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(ArrayList arrayList, WidgetExpandViewModel widgetExpandViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13631l = arrayList;
        this.f13632m = widgetExpandViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f13631l, this.f13632m, continuation);
        cVar.f13630k = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        WidgetExpandViewModel widgetExpandViewModel;
        int i6;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f13629j;
        if (i10 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f13630k;
            it = this.f13631l.iterator();
            widgetExpandViewModel = this.f13632m;
            i6 = 0;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = this.f13628i;
            it = this.f13627h;
            widgetExpandViewModel = this.f13626e;
            flowCollector = (FlowCollector) this.f13630k;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Object next = it.next();
            int i11 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            mm.f fVar = new mm.f(Boxing.boxInt(i6), ((WidgetData) next).getProviderInfo().loadLabel(widgetExpandViewModel.f7410e.getPackageManager()));
            this.f13630k = flowCollector;
            this.f13626e = widgetExpandViewModel;
            this.f13627h = it;
            this.f13628i = i11;
            this.f13629j = 1;
            if (flowCollector.emit(fVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = i11;
        }
        return mm.n.f17980a;
    }
}
