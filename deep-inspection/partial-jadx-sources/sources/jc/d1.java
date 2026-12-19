package jc;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public HotseatViewModel f15231e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f15232h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f15233i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ BaseItem f15234j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15235k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(BaseItem baseItem, HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15234j = baseItem;
        this.f15235k = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d1(this.f15234j, this.f15235k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Iterator it;
        HotseatViewModel hotseatViewModel;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15233i;
        if (i6 == 0) {
            uh.a.l0(obj);
            it = ((AppItem) this.f15234j).getRunningTaskIdList().iterator();
            hotseatViewModel = this.f15235k;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            it = this.f15232h;
            hotseatViewModel = this.f15231e;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            int iIntValue = ((Number) it.next()).intValue();
            MutableSharedFlow event = HoneySharedDataKt.getEvent(hotseatViewModel.f7014v, "RemovedRunningHotSeatTask");
            if (event != null) {
                Integer numBoxInt = Boxing.boxInt(iIntValue);
                this.f15231e = hotseatViewModel;
                this.f15232h = it;
                this.f15233i = 1;
                if (event.emit(numBoxInt, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        return mm.n.f17980a;
    }
}
