package eb;

import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9400e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderItem f9401h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o0 f9402i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(FolderItem folderItem, o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9401h = folderItem;
        this.f9402i = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i0 i0Var = new i0(this.f9401h, this.f9402i, continuation);
        i0Var.f9400e = obj;
        return i0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i0 i0Var = (i0) create((FolderItem) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        FolderItem folderItem = (FolderItem) this.f9400e;
        Integer value = folderItem.getColor().getValue();
        if (value != null) {
            FolderItem folderItem2 = this.f9401h;
            folderItem2.getColor().setValue(value);
            folderItem2.setOptions(folderItem.getOptions());
            this.f9402i.n().s1(value.intValue(), folderItem2.getUseCustomColor(), (12 & 4) != 0, false);
        }
        return mm.n.f17980a;
    }
}
