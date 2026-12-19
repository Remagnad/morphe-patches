package ad;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.ui.common.Outcome;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterator f395e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f396h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f397i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ e f398j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f399k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(e eVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f398j = eVar;
        this.f399k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f398j, this.f399k, continuation);
        cVar.f397i = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:39:0x00dc A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:43:0x00c9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:? A[LOOP:0: B:32:0x00ab->B:45:?, LOOP_END, SYNTHETIC] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        FlowCollector flowCollector2;
        Outcome outcomeSuccess$default;
        Outcome outcomeLoading;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f396h;
        if (i6 != 0) {
            if (i6 == 1) {
                FlowCollector flowCollector3 = (FlowCollector) this.f397i;
                uh.a.l0(obj);
                flowCollector = flowCollector3;
            } else if (i6 == 2) {
                it = this.f395e;
                flowCollector2 = (FlowCollector) this.f397i;
                uh.a.l0(obj);
                while (it.hasNext()) {
                    outcomeLoading = Outcome.Companion.loading((ItemData) it.next());
                    this.f397i = flowCollector2;
                    this.f395e = it;
                    this.f396h = 2;
                    if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
                this.f397i = null;
                this.f395e = null;
                this.f396h = 3;
                if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        flowCollector = (FlowCollector) this.f397i;
        Outcome outcomeStart$default = Outcome.Companion.start$default(Outcome.Companion, 0, false, 3, null);
        this.f397i = flowCollector;
        this.f396h = 1;
        if (flowCollector.emit(outcomeStart$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        ArrayList arrayList = new ArrayList();
        e eVar = this.f398j;
        List<ItemData> honeyData = eVar.f403e.getHoneyData(ContainerType.STACK_WIDGET, this.f399k);
        ArrayList<ItemData> arrayList2 = new ArrayList();
        for (Object obj2 : honeyData) {
            if (((ItemData) obj2).getType() == ItemType.WIDGET) {
                arrayList2.add(obj2);
            }
        }
        for (ItemData itemData : arrayList2) {
            if (itemData.getComponent() != null) {
                arrayList.add(itemData);
            } else {
                eVar.f403e.deleteItem(itemData, "stackedWidget child has no component");
            }
        }
        it = arrayList.iterator();
        flowCollector2 = flowCollector;
        while (it.hasNext()) {
            outcomeLoading = Outcome.Companion.loading((ItemData) it.next());
            this.f397i = flowCollector2;
            this.f395e = it;
            this.f396h = 2;
            if (flowCollector2.emit(outcomeLoading, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        outcomeSuccess$default = Outcome.Companion.success$default(Outcome.Companion, null, 1, null);
        this.f397i = null;
        this.f395e = null;
        this.f396h = 3;
        if (flowCollector2.emit(outcomeSuccess$default, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
