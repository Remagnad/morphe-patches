package eb;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddLockedAppFromFolderEventData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9654e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ cb.n f9655h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ hb.i0 f9656i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ bb.g f9657j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(cb.n nVar, hb.i0 i0Var, bb.g gVar, Continuation continuation) {
        super(2, continuation);
        this.f9655h = nVar;
        this.f9656i = i0Var;
        this.f9657j = gVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new z0(this.f9655h, this.f9656i, this.f9657j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FolderItem folderItem;
        FolderItem.FolderEvent folderEvent;
        MutableSharedFlow<FolderItem.RemoveItem> removeItem;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9654e;
        cb.n nVar = this.f9655h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        IconItem iconItemD = nVar.d();
        hb.i0 i0Var = this.f9656i;
        AddLockedAppFromFolderEventData addLockedAppFromFolderEventData = new AddLockedAppFromFolderEventData(iconItemD, i0Var.f13069i);
        MutableSharedFlow event = HoneySharedDataKt.getEvent(i0Var.X(), "AddLockedAppFromFolder");
        if (event != null) {
            this.f9654e = 1;
            if (event.emit(addLockedAppFromFolderEventData, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        bb.g gVar = this.f9657j;
        if (gVar != null && (folderItem = gVar.f3689h) != null && (folderEvent = folderItem.getFolderEvent()) != null && (removeItem = folderEvent.getRemoveItem()) != null) {
            FolderItem.RemoveItem removeItem2 = new FolderItem.RemoveItem(nVar.d().getId(), false, 2, null);
            this.f9654e = 2;
            if (removeItem.emit(removeItem2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
