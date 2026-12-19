package ma;

import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17614e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ha.e f17615h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ha.e f17616i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f17617j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f17618k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(ha.e eVar, ha.e eVar2, boolean z2, boolean z3, Continuation continuation) {
        super(2, continuation);
        this.f17615h = eVar;
        this.f17616i = eVar2;
        this.f17617j = z2;
        this.f17618k = z3;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h(this.f17615h, this.f17616i, this.f17617j, this.f17618k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17614e;
        if (i6 == 0) {
            uh.a.l0(obj);
            IconItem iconItemC = this.f17615h.c();
            gi.k.k(iconItemC, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
            MutableSharedFlow<FolderItem.AddItemToLastRank> addItemToLastRank = ((FolderItem) iconItemC).getFolderEvent().getAddItemToLastRank();
            FolderItem.AddItemToLastRank addItemToLastRank2 = new FolderItem.AddItemToLastRank(this.f17616i.c(), this.f17617j, false, this.f17618k, false, 20, null);
            this.f17614e = 1;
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
