package df;

import android.appwidget.AppWidgetProviderInfo;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.Outcome;
import java.util.List;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public FlowCollector f8836e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Outcome.Companion f8837h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8838i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f8839j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ f f8840k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(f fVar, Continuation continuation) {
        super(2, continuation);
        this.f8840k = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f8840k, continuation);
        bVar.f8839j = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0096 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x0097  */
    /* JADX WARN: Code duplicated, block: B:27:0x00a8 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Outcome.Companion companion;
        FlowCollector flowCollector2;
        FlowCollector flowCollector3;
        Outcome outcomeLoading;
        FlowCollector flowCollector4;
        Outcome outcomeSuccess$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8838i;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector5 = (FlowCollector) this.f8839j;
                uh.a.l0(obj);
                flowCollector = flowCollector5;
            } else if (i6 == 2) {
                companion = this.f8837h;
                flowCollector3 = this.f8836e;
                flowCollector2 = (FlowCollector) this.f8839j;
                uh.a.l0(obj);
                outcomeLoading = companion.loading(obj);
                this.f8839j = flowCollector2;
                this.f8836e = null;
                this.f8837h = null;
                this.f8838i = 3;
                if (flowCollector3.emit(outcomeLoading, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                flowCollector4 = flowCollector2;
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8839j = null;
                this.f8838i = 4;
                if (flowCollector4.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i6 == 3) {
                flowCollector4 = (FlowCollector) this.f8839j;
                uh.a.l0(obj);
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8839j = null;
                this.f8838i = 4;
                if (flowCollector4.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f8839j;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f8839j = flowCollector;
        this.f8838i = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        companion = Outcome.Companion;
        f fVar = this.f8840k;
        Map<ComponentKey, List<AppWidgetProviderInfo>> widgetMap = fVar.f8857e.getPackageSource().getWidgetMap();
        this.f8839j = flowCollector;
        this.f8836e = flowCollector;
        this.f8837h = companion;
        this.f8838i = 2;
        Object objWithContext = BuildersKt.withContext(fVar.f8860j.getCoroutineContext(), new c(fVar, widgetMap, null), this);
        if (objWithContext == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector;
        obj = objWithContext;
        flowCollector3 = flowCollector2;
        outcomeLoading = companion.loading(obj);
        this.f8839j = flowCollector2;
        this.f8836e = null;
        this.f8837h = null;
        this.f8838i = 3;
        if (flowCollector3.emit(outcomeLoading, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector4 = flowCollector2;
        outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
        this.f8839j = null;
        this.f8838i = 4;
        if (flowCollector4.emit(outcomeSuccess$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
