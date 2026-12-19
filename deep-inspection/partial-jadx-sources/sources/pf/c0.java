package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20029e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public lf.i0 f20030h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f20031i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20032j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20033k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20032j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20031i = obj;
        this.f20033k |= Integer.MIN_VALUE;
        return this.f20032j.A(0, this);
    }
}
