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
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4490e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ long f4491h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ c f4492i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f4493j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ PanelState f4494k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(long j10, c cVar, View view, PanelState panelState, Continuation continuation) {
        super(2, continuation);
        this.f4491h = j10;
        this.f4492i = cVar;
        this.f4493j = view;
        this.f4494k = panelState;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f4491h, this.f4492i, this.f4493j, this.f4494k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f4490e;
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
        this.f4490e = 1;
        if (DelayKt.delay(this.f4491h, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f4492i.f4495a, "UpdatePanelWindow");
        if (event != null) {
            PanelStateInfo panelStateInfo = new PanelStateInfo(HoneyType.PREVIEW_WINDOW, this.f4493j, this.f4494k, null, 8, null);
            this.f4490e = 2;
            if (event.emit(panelStateInfo, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return n.f17980a;
    }
}
