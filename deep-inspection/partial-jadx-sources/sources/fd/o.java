package fd;

import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11104e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y f11105h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragInfo f11106i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(y yVar, DragInfo dragInfo, Continuation continuation) {
        super(2, continuation);
        this.f11105h = yVar;
        this.f11106i = dragInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f11105h, this.f11106i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f11104e;
        y yVar = this.f11105h;
        if (i6 == 0) {
            uh.a.l0(obj);
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(yVar.f11163k, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 450L, 0.0f, 382, null);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(yVar.f11164l, "AddToHome");
            if (event != null) {
                List<DragItem> dragItems = this.f11106i.getDragItems();
                ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                Iterator<T> it = dragItems.iterator();
                while (it.hasNext()) {
                    arrayList.add(((DragItem) it.next()).getItem());
                }
                AddToHomeSharedEventData addToHomeSharedEventData = new AddToHomeSharedEventData(arrayList, true, false, null, 12, null);
                this.f11104e = 1;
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
        d dVar = yVar.w;
        if (dVar == null) {
            gi.k.Z("stackedWidgetDragCallback");
            throw null;
        }
        ((h) dVar).f11061k.t(yVar.f11175x);
        return mm.n.f17980a;
    }
}
