package jc;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class a1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15184e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15185h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15186i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ DisplayType f15187j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(HotseatViewModel hotseatViewModel, int i6, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f15185h = hotseatViewModel;
        this.f15186i = i6;
        this.f15187j = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a1(this.f15185h, this.f15186i, this.f15187j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15184e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15185h.f7014v, "ChangeDialer");
            if (event != null) {
                ChangeDialerEventData changeDialerEventData = new ChangeDialerEventData(this.f15186i, true, 0, 0, null, this.f15187j, 28, null);
                this.f15184e = 1;
                if (event.emit(changeDialerEventData, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
