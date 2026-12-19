package pf;

import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.SuspendFunction;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class h2 extends kotlin.jvm.internal.j implements um.e, SuspendFunction {
    public h2(Object obj) {
        super(2, obj, WorkspaceViewModel.class, "handlePackageEvent", "handlePackageEvent(Lcom/honeyspace/sdk/source/entity/PackageOperation;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return WorkspaceViewModel.g((PackageOperation) obj, (WorkspaceViewModel) this.receiver, (Continuation) obj2);
    }
}
