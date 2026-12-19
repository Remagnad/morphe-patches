package pf;

import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class y extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20324e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ lf.i0 f20325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ IconItem f20326i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f20327j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f20328k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ boolean f20329l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(lf.i0 i0Var, IconItem iconItem, boolean z2, boolean z3, boolean z9, Continuation continuation) {
        super(2, continuation);
        this.f20325h = i0Var;
        this.f20326i = iconItem;
        this.f20327j = z2;
        this.f20328k = z3;
        this.f20329l = z9;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new y(this.f20325h, this.f20326i, this.f20327j, this.f20328k, this.f20329l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((y) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20324e;
        if (i6 == 0) {
            uh.a.l0(obj);
            BaseItem item = this.f20325h.getItem();
            gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = ((FolderItem) item).getFolderEvent().getAddItemToLastRank();
            FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(this.f20326i, this.f20327j, this.f20328k, this.f20329l, false, 16, null);
            this.f20324e = 1;
            if (addItemToLastRank.emit(addItemToLastRank2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
