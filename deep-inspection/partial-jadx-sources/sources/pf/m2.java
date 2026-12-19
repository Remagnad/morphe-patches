package pf;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class m2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppItem f20188h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f20189i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20190j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20191k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m2(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20190j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20189i = obj;
        this.f20191k |= Integer.MIN_VALUE;
        return this.f20190j.U0(null, this);
    }
}
