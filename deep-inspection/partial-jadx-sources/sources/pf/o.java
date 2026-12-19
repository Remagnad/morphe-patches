package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20200e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public lf.i0 f20201h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Iterator f20202i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f20203j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20204k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f20205l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20204k = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20203j = obj;
        this.f20205l |= Integer.MIN_VALUE;
        return this.f20204k.q(null, this);
    }
}
