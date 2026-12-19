package pf;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20069e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PackageOperation f20070h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f20071i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20072j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20073k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20072j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20071i = obj;
        this.f20073k |= Integer.MIN_VALUE;
        return WorkspaceViewModel.g(null, this.f20072j, this);
    }
}
