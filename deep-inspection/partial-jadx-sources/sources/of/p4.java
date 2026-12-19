package of;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19222e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19223h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19223h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p4 p4Var = new p4(this.f19223h, continuation);
        p4Var.f19222e = obj;
        return p4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p4) create((BaseItem) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        BaseItem baseItem = (BaseItem) this.f19222e;
        boolean z2 = baseItem instanceof FolderItem;
        mm.n nVar = mm.n.f17980a;
        if (!z2) {
            return nVar;
        }
        WorkspaceViewModel.A0(this.f19223h.k(), baseItem.getId(), null, true, 2);
        return nVar;
    }
}
