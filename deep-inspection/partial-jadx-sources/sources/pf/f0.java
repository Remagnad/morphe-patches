package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20061e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f20062h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f20063i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f20064j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20065k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public /* synthetic */ Object f20066l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20067m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f20068n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20067m = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20066l = obj;
        this.f20068n |= Integer.MIN_VALUE;
        return WorkspaceViewModel.d(this.f20067m, null, this);
    }
}
