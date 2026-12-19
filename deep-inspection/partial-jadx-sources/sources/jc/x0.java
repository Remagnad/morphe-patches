package jc;

import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15428e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15429h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ fc.i f15430i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(HotseatViewModel hotseatViewModel, fc.i iVar, Continuation continuation) {
        super(2, continuation);
        this.f15429h = hotseatViewModel;
        this.f15430i = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new x0(this.f15429h, this.f15430i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15428e;
        if (i6 == 0) {
            uh.a.l0(obj);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f15429h.f7014v, "AddToHome");
            if (event != null) {
                IconItem iconItemB = this.f15430i.b();
                gi.k.k(iconItemB, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem");
                AddToHomeSharedEventData addToHomeSharedEventData = new AddToHomeSharedEventData(nm.m.W0(((FolderItem) iconItemB).getChildren().keySet()), false, false, null, 14, null);
                this.f15428e = 1;
                if (event.emit(addToHomeSharedEventData, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
