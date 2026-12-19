package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class w1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20306e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f20307h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f20308i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20309j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20310k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20309j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20308i = obj;
        this.f20310k |= Integer.MIN_VALUE;
        return WorkspaceViewModel.j(this.f20309j, null, this);
    }
}
