package hc;

import android.view.View;
import com.honeyspace.common.data.PanelState;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class f2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f13274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i2 f13275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f13276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ PanelState f13277k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f2(long j10, i2 i2Var, View view, PanelState panelState, Continuation continuation) {
        super(2, continuation);
        this.f13274h = j10;
        this.f13275i = i2Var;
        this.f13276j = view;
        this.f13277k = panelState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f2(this.f13274h, this.f13275i, this.f13276j, this.f13277k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13273e;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        this.f13273e = 1;
        if (DelayKt.delay(this.f13274h, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13275i.f13334i, "UpdatePanelWindow");
        if (event != null) {
            PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.MORETASKS, this.f13276j, this.f13277k, null, 8, null);
            this.f13273e = 2;
            if (event.emit(panelStateInfo, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
