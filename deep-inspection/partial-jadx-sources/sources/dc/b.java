package dc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.ui.common.Outcome;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterator f8638e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f8639h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f8640i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f8641j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f8642k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ m f8643l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ int f8644m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(boolean z2, boolean z3, m mVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f8641j = z2;
        this.f8642k = z3;
        this.f8643l = mVar;
        this.f8644m = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f8641j, this.f8642k, this.f8643l, this.f8644m, continuation);
        bVar.f8640i = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:41:0x010e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:45:0x00fa A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:? A[LOOP:0: B:34:0x00dc->B:47:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Object objI;
        FlowCollector flowCollector2;
        Iterator it;
        Outcome outcomeSuccess$default;
        Outcome outcomeLoading;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f8639h;
        boolean z2 = false;
        if (i6 != 0) {
            if (i6 == 1) {
                flowCollector = (FlowCollector) this.f8640i;
                uh.a.l0(obj);
            } else if (i6 == 2) {
                FlowCollector flowCollector3 = (FlowCollector) this.f8640i;
                uh.a.l0(obj);
                flowCollector2 = flowCollector3;
                objI = obj;
                it = ((Iterable) objI).iterator();
                while (it.hasNext()) {
                    outcomeLoading = Outcome.Companion.loading((fc.i) it.next());
                    this.f8640i = flowCollector2;
                    this.f8638e = it;
                    this.f8639h = 3;
                    if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8640i = null;
                this.f8638e = null;
                this.f8639h = 4;
                if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (i6 == 3) {
                it = this.f8638e;
                flowCollector2 = (FlowCollector) this.f8640i;
                uh.a.l0(obj);
                while (it.hasNext()) {
                    outcomeLoading = Outcome.Companion.loading((fc.i) it.next());
                    this.f8640i = flowCollector2;
                    this.f8638e = it;
                    this.f8639h = 3;
                    if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f8640i = null;
                this.f8638e = null;
                this.f8639h = 4;
                if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 4) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f8640i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f8640i = flowCollector;
        this.f8639h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        FlowCollector flowCollector4 = flowCollector;
        int i10 = this.f8644m;
        boolean z3 = this.f8642k;
        boolean z9 = this.f8641j;
        m mVar = this.f8643l;
        if ((!z9 && !z3) || mVar.A == -1) {
            mVar.A = i10;
        }
        mVar.B = nm.m.X0(mVar.f8712k.getActiveItems());
        mVar.C = mVar.f8712k.getHiddenItems();
        if (!z9 && !z3 && mVar.f8719r.needToChangeMessage(false, mVar.c())) {
            z2 = true;
        }
        mVar.D = z2;
        List<ItemData> honeyData = mVar.f8710i.getHoneyData(ContainerType.ITEM_GROUP, i10);
        StringBuilder sbS = android.support.v4.media.e.s("init : honeyDataList count = ", honeyData.size(), " containerId=", i10, " ");
        sbS.append(z9);
        sbS.append(" ");
        sbS.append(z3);
        LogTagBuildersKt.info(mVar, sbS.toString());
        m mVar2 = this.f8643l;
        boolean z10 = this.f8641j;
        int i11 = this.f8644m;
        this.f8640i = flowCollector4;
        this.f8639h = 2;
        objI = mVar2.i(honeyData, true, z10, i11, this);
        if (objI == coroutine_suspended) {
            return coroutine_suspended;
        }
        flowCollector2 = flowCollector4;
        it = ((Iterable) objI).iterator();
        while (it.hasNext()) {
            outcomeLoading = Outcome.Companion.loading((fc.i) it.next());
            this.f8640i = flowCollector2;
            this.f8638e = it;
            this.f8639h = 3;
            if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
        this.f8640i = null;
        this.f8638e = null;
        this.f8639h = 4;
        if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
