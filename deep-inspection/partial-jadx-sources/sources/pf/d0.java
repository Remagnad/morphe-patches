package pf;

import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ChangeDialerEventData;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20040e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20041h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20042i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20043j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ AppItem f20044k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ String f20045l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d0(WorkspaceViewModel workspaceViewModel, int i6, lf.i0 i0Var, AppItem appItem, String str, Continuation continuation) {
        super(2, continuation);
        this.f20041h = workspaceViewModel;
        this.f20042i = i6;
        this.f20043j = i0Var;
        this.f20044k = appItem;
        this.f20045l = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d0(this.f20041h, this.f20042i, this.f20043j, this.f20044k, this.f20045l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((d0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20040e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f20041h;
            MutableSharedFlow event = HoneySharedDataKt.getEvent(workspaceViewModel.f7600n, "ChangeDialer");
            if (event != null) {
                ChangeDialerEventData changeDialerEventData = new ChangeDialerEventData(this.f20042i, false, ((lf.d0) this.f20043j).f16911m.getId(), this.f20044k.getId(), this.f20045l, CoverSyncHelper.getCurrentDisplay$default(workspaceViewModel.E, false, 1, null));
                this.f20040e = 1;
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
