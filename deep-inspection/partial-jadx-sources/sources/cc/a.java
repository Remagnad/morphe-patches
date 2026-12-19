package cc;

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
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4486e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f4487h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f4488i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f4489j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(long j10, c cVar, View view, Continuation continuation) {
        super(2, continuation);
        this.f4487h = j10;
        this.f4488i = cVar;
        this.f4489j = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a(this.f4487h, this.f4488i, this.f4489j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4486e;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        this.f4486e = 1;
        if (DelayKt.delay(this.f4487h, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f4488i.f4495a, "UpdatePanelWindow");
        if (event != null) {
            PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.PREVIEW_WINDOW, this.f4489j, PanelState.CLOSE, null, 8, null);
            this.f4486e = 2;
            if (event.emit(panelStateInfo, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return n.f17980a;
    }
}
