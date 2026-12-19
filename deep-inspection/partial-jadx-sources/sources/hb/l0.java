package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f13116e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderSharedViewModel f13117h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(FolderSharedViewModel folderSharedViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13117h = folderSharedViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l0 l0Var = new l0(this.f13117h, continuation);
        l0Var.f13116e = ((Number) obj).intValue();
        return l0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l0 l0Var = (l0) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        l0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f13116e;
        FolderSharedViewModel folderSharedViewModel = this.f13117h;
        folderSharedViewModel.A = i6;
        LogTagBuildersKt.info(folderSharedViewModel, "set homeOpenFolderIconSize: " + i6);
        return mm.n.f17980a;
    }
}
