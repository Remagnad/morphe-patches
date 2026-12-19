package jc;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class b1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15192e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15193h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15194i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ fc.i f15195j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppItem f15196k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f15197l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ DisplayType f15198m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b1(HotseatViewModel hotseatViewModel, int i6, fc.i iVar, AppItem appItem, String str, DisplayType displayType, Continuation continuation) {
        super(2, continuation);
        this.f15193h = hotseatViewModel;
        this.f15194i = i6;
        this.f15195j = iVar;
        this.f15196k = appItem;
        this.f15197l = str;
        this.f15198m = displayType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b1(this.f15193h, this.f15194i, this.f15195j, this.f15196k, this.f15197l, this.f15198m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15192e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15193h.f7014v, "ChangeDialer");
            if (event != null) {
                ChangeDialerEventData changeDialerEventData = new ChangeDialerEventData(this.f15194i, true, ((fc.f) this.f15195j).f10981j.getId(), this.f15196k.getId(), this.f15197l, this.f15198m);
                this.f15192e = 1;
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
