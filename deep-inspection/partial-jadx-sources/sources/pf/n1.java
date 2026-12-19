package pf;

import android.content.pm.PackageInstaller;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PackageInstallerSessionEvent;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20197e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20198h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20199i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(WorkspaceViewModel workspaceViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20199i = workspaceViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n1 n1Var = new n1(this.f20199i, continuation);
        n1Var.f20198h = obj;
        return n1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n1) create((PackageInstallerSessionEvent) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00b5  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20197e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageInstallerSessionEvent packageInstallerSessionEvent = (PackageInstallerSessionEvent) this.f20198h;
            boolean z3 = packageInstallerSessionEvent instanceof PackageInstallerSessionEvent.Created;
            WorkspaceViewModel workspaceViewModel = this.f20199i;
            if (z3) {
                PackageInstaller.SessionInfo sessionInfo = ((PackageInstallerSessionEvent.Created) packageInstallerSessionEvent).getSessionInfo();
                this.f20197e = 1;
                if (WorkspaceViewModel.c(workspaceViewModel, sessionInfo, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (packageInstallerSessionEvent instanceof PackageInstallerSessionEvent.BadgingChanged) {
                PackageInstaller.SessionInfo sessionInfo2 = ((PackageInstallerSessionEvent.BadgingChanged) packageInstallerSessionEvent).getSessionInfo();
                this.f20197e = 2;
                if (WorkspaceViewModel.c(workspaceViewModel, sessionInfo2, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else if (packageInstallerSessionEvent instanceof PackageInstallerSessionEvent.Finished) {
                PackageInstallerSessionEvent.Finished finished = (PackageInstallerSessionEvent.Finished) packageInstallerSessionEvent;
                if (!finished.getSuccess()) {
                    PackageKey packageKey = finished.getPackageKey();
                    ObservableArrayList observableArrayList = workspaceViewModel.f0;
                    ArrayList<lf.i0> arrayList = new ArrayList();
                    for (Object obj2 : observableArrayList) {
                        lf.i0 i0Var = (lf.i0) obj2;
                        if (i0Var instanceof lf.b0) {
                            lf.b0 b0Var = (lf.b0) i0Var;
                            if (IconState.Companion.isPromisedState(b0Var.f16896m.getIconState().getValue())) {
                                AppItem appItem = b0Var.f16896m;
                                if (appItem.getComponent().equalsTo(packageKey.getPackageName(), packageKey.getUser())) {
                                    if (BnrUtils.INSTANCE.needKeepDummyItem(workspaceViewModel.f7577e, appItem.getComponent().getComponentName())) {
                                        z2 = false;
                                    } else {
                                        z2 = true;
                                    }
                                } else {
                                    z2 = false;
                                }
                            } else {
                                z2 = false;
                            }
                        } else {
                            z2 = false;
                        }
                        if (z2) {
                            arrayList.add(obj2);
                        }
                    }
                    for (lf.i0 i0Var2 : arrayList) {
                        LogTagBuildersKt.info(workspaceViewModel, "removePromiseItem " + i0Var2);
                        workspaceViewModel.f7578e0.remove(i0Var2);
                        gi.k.l(i0Var2, "it");
                        ((jf.q) workspaceViewModel.f7588j).i(i0Var2, "removePromiseItem");
                    }
                }
            }
        } else {
            if (i6 != 1 && i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
