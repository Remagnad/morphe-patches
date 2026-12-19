package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13028e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13029h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13029h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c0 c0Var = new c0(this.f13029h, continuation);
        c0Var.f13028e = obj;
        return c0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c0) create((FolderItem.AddItemToLastRank) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        FolderItem.AddItemToLastRank addItemToLastRank = (FolderItem.AddItemToLastRank) this.f13028e;
        BaseItem iconItem = addItemToLastRank.getIconItem();
        boolean updateIcon = addItemToLastRank.getUpdateIcon();
        boolean insertDb = addItemToLastRank.getInsertDb();
        i0 i0Var = this.f13029h;
        LogTagBuildersKt.info(i0Var, "setAddItemToLastFlow: " + iconItem + " " + updateIcon + " " + insertDb + " " + i0Var.d0());
        boolean zBooleanValue = ((Boolean) i0Var.f13075l.getValue()).booleanValue();
        mm.n nVar = mm.n.f17980a;
        if (!zBooleanValue) {
            i0Var.f(addItemToLastRank);
            return nVar;
        }
        LogTagBuildersKt.info(i0Var, "skip addItemToLastFlow while loading");
        i0Var.f13083p.add(addItemToLastRank);
        return nVar;
    }
}
