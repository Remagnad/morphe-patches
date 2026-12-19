package pf;

import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20053e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f20054h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ PackageOperation f20055i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(WorkspaceViewModel workspaceViewModel, List list, PackageOperation packageOperation, Continuation continuation) {
        super(2, continuation);
        this.f20053e = workspaceViewModel;
        this.f20054h = list;
        this.f20055i = packageOperation;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e1(this.f20053e, this.f20054h, this.f20055i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e1 e1Var = (e1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        WorkspaceViewModel workspaceViewModel = this.f20053e;
        PackageEventOperator packageEventOperator = workspaceViewModel.f7591k;
        PackageOperation packageOperation = this.f20055i;
        v0 v0Var = new v0(workspaceViewModel, 2);
        v0 v0Var2 = new v0(workspaceViewModel, 3);
        packageEventOperator.handleShortcutChanged(this.f20054h, (PackageOperation.ShortcutChanged) packageOperation, v0Var, v0Var2);
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(workspaceViewModel), null, null, new d1(packageOperation, workspaceViewModel, null), 3, null);
        return mm.n.f17980a;
    }
}
