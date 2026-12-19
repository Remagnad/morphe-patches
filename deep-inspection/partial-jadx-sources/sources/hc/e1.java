package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.CreateFolderData;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13257e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13258h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13258h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e1 e1Var = new e1(this.f13258h, continuation);
        e1Var.f13257e = obj;
        return e1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e1 e1Var = (e1) create((CreateFolderData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        e1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CreateFolderData createFolderData = (CreateFolderData) this.f13257e;
        boolean z2 = createFolderData.getOpenFolderId() != -1;
        StringBuilder sb2 = new StringBuilder("setCreateFolderEventHandler: ");
        sb2.append(z2);
        sb2.append(" ");
        q1 q1Var = this.f13258h;
        sb2.append(q1Var);
        LogTagBuildersKt.info(q1Var, sb2.toString());
        if (z2) {
            HotseatViewModel hotseatViewModelK = q1Var.k();
            fc.i iVarG = hotseatViewModelK.G(createFolderData.getOpenFolderId());
            if (iVarG != null) {
                hotseatViewModelK.A0.l(iVarG, null);
            }
        } else {
            q1Var.k().x(createFolderData.getSelectedItems());
        }
        return mm.n.f17980a;
    }
}
