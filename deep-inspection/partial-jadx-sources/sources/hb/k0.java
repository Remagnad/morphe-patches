package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13109e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderSharedViewModel f13110h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k0(FolderSharedViewModel folderSharedViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13110h = folderSharedViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k0 k0Var = new k0(this.f13110h, continuation);
        k0Var.f13109e = obj;
        return k0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k0 k0Var = (k0) create((HomeUpDataSource.PopupFolderData) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        k0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.PopupFolderData popupFolderData = (HomeUpDataSource.PopupFolderData) this.f13109e;
        boolean enabled = popupFolderData.getEnabled();
        FolderSharedViewModel folderSharedViewModel = this.f13110h;
        folderSharedViewModel.f6841y = enabled;
        LogTagBuildersKt.info(folderSharedViewModel, "homeup popup folder : " + popupFolderData);
        return mm.n.f17980a;
    }
}
