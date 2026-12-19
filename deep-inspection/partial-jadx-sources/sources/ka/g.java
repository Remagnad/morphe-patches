package ka;

import android.view.View;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16259e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DragInfo f16260h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q f16261i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(DragInfo dragInfo, q qVar, Continuation continuation) {
        super(2, continuation);
        this.f16260h = dragInfo;
        this.f16261i = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new g(this.f16260h, this.f16261i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((g) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        View view;
        int size;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16259e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f16259e = 1;
            if (DelayKt.delay(350L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        DragInfo dragInfo = this.f16260h;
        dragInfo.getCancelCallback().invoke(Boxing.boxBoolean(false));
        for (DragItem dragItem : dragInfo.getDragItems()) {
            q qVar = this.f16261i;
            Iterator it = ApplistViewModel.L(qVar.f16329h.N()).iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((ha.l) next).f12950a == dragItem.getItem().getId()));
            ha.l lVar = (ha.l) next;
            if (lVar != null && (view = dragItem.getView()) != null) {
                int i10 = lVar.f12951b;
                ArrayList arrayList = qVar.f16336o;
                if (arrayList.size() <= i10 && (size = arrayList.size()) <= i10) {
                    while (true) {
                        qVar.notifyAddEmptyViewHolder(size);
                        if (size == i10) {
                            break;
                        }
                        size++;
                    }
                }
                ((ga.a) arrayList.get(lVar.f12951b)).f12086e.addItem(view, lVar.f12952c);
                view.setVisibility(0);
            }
        }
        return mm.n.f17980a;
    }
}
