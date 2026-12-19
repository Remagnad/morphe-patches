package eb;

import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class j3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9417e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9418h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ OpenPopupFolderContainer f9419i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ DragInfo f9420j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j3(OpenPopupFolderContainer openPopupFolderContainer, DragInfo dragInfo, Continuation continuation) {
        super(2, continuation);
        this.f9419i = openPopupFolderContainer;
        this.f9420j = dragInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j3 j3Var = new j3(this.f9419i, this.f9420j, continuation);
        j3Var.f9418h = obj;
        return j3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j3) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9417e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f9418h;
            this.f9418h = coroutineScope2;
            this.f9417e = 1;
            if (DelayKt.delay(100L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f9418h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            OpenPopupFolderContainer openPopupFolderContainer = this.f9419i;
            openPopupFolderContainer.f6822t = null;
            hb.i0 viewModel = openPopupFolderContainer.getViewModel();
            List<DragItem> dragItems = this.f9420j.getDragItems();
            ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
            Iterator<T> it = dragItems.iterator();
            while (it.hasNext()) {
                arrayList.add(((DragItem) it.next()).getItem());
            }
            viewModel.q(arrayList, openPopupFolderContainer.getClose());
        }
        return mm.n.f17980a;
    }
}
