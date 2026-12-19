package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderDragOutGuide;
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
public final class x1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f9631e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9632h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ OpenFolderDragOutGuide f9633i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ DragInfo f9634j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x1(OpenFolderDragOutGuide openFolderDragOutGuide, DragInfo dragInfo, Continuation continuation) {
        super(2, continuation);
        this.f9633i = openFolderDragOutGuide;
        this.f9634j = dragInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x1 x1Var = new x1(this.f9633i, this.f9634j, continuation);
        x1Var.f9632h = obj;
        return x1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f9631e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f9632h;
            this.f9632h = coroutineScope2;
            this.f9631e = 1;
            if (DelayKt.delay(350L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f9632h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            OpenFolderDragOutGuide openFolderDragOutGuide = this.f9633i;
            LogTagBuildersKt.info(openFolderDragOutGuide, "exit open folder by exit job");
            openFolderDragOutGuide.f6796h = null;
            hb.i0 i0Var = openFolderDragOutGuide.f6797i;
            DragInfo dragInfo = this.f9634j;
            if (i0Var != null) {
                List<DragItem> dragItems = dragInfo.getDragItems();
                ArrayList arrayList = new ArrayList(cn.n.u0(dragItems, 10));
                Iterator<T> it = dragItems.iterator();
                while (it.hasNext()) {
                    arrayList.add(((DragItem) it.next()).getItem());
                }
                i0Var.q(arrayList, new r9.b(15, openFolderDragOutGuide));
            }
            hb.i0 i0Var2 = openFolderDragOutGuide.f6797i;
            if (i0Var2 != null) {
                i0Var2.E0(dragInfo.getDragItems().size(), openFolderDragOutGuide.f6798j);
            }
        }
        return mm.n.f17980a;
    }
}
