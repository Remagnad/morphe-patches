package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.z f20079e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20080h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20081i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20082j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20081i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20080h = obj;
        this.f20082j |= Integer.MIN_VALUE;
        return this.f20081i.B(0, this);
    }
}
