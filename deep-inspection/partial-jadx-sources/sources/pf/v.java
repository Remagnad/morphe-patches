package pf;

import android.content.pm.PackageInstaller;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f20285e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public PackageInstaller.SessionInfo f20286h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f20287i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20288j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f20289k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(continuation);
        this.f20288j = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f20287i = obj;
        this.f20289k |= Integer.MIN_VALUE;
        return WorkspaceViewModel.c(this.f20288j, null, this);
    }
}
