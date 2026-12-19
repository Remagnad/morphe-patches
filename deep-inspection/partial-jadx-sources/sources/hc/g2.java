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
public final class g2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13288e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f13289h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i2 f13290i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f13291j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ PanelState f13292k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g2(long j10, i2 i2Var, View view, PanelState panelState, Continuation continuation) {
        super(2, continuation);
        this.f13289h = j10;
        this.f13290i = i2Var;
        this.f13291j = view;
        this.f13292k = panelState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g2(this.f13289h, this.f13290i, this.f13291j, this.f13292k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g2) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13288e;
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
        this.f13288e = 1;
        if (DelayKt.delay(this.f13289h, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13290i.f13334i, "UpdatePanelWindow");
        if (event != null) {
            PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.PREVIEW_WINDOW, this.f13291j, this.f13292k, null, 8, null);
            this.f13288e = 2;
            if (event.emit(panelStateInfo, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
