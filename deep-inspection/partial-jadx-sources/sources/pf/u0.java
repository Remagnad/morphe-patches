package pf;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddToStackedWidgetEventData;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class u0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f20275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f20276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f20277k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ BaseItem f20278l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ View f20279m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ boolean f20280n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ DragType f20281o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u0(WorkspaceViewModel workspaceViewModel, int i6, int i10, int i11, BaseItem baseItem, View view, boolean z2, DragType dragType, Continuation continuation) {
        super(2, continuation);
        this.f20274h = workspaceViewModel;
        this.f20275i = i6;
        this.f20276j = i10;
        this.f20277k = i11;
        this.f20278l = baseItem;
        this.f20279m = view;
        this.f20280n = z2;
        this.f20281o = dragType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u0(this.f20274h, this.f20275i, this.f20276j, this.f20277k, this.f20278l, this.f20279m, this.f20280n, this.f20281o, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        boolean z2;
        WidgetItem widgetItem;
        MutableSharedFlow event;
        lf.i0 i0Var;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20273e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WorkspaceViewModel workspaceViewModel = this.f20274h;
            Iterator<T> it = workspaceViewModel.f7578e0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
                i0Var = (lf.i0) next;
            } while (!(i0Var.isStackedWidgetItem() && i0Var.c() == this.f20275i && i0Var.d() == this.f20276j && i0Var.e() == this.f20277k));
            lf.i0 i0Var2 = (lf.i0) next;
            if (i0Var2 != null) {
                int i10 = this.f20275i;
                int i11 = this.f20276j;
                int i12 = this.f20277k;
                boolean z3 = this.f20280n;
                LogTagBuildersKt.info(workspaceViewModel, "dropToStackedWidget stackedWidget=" + i0Var2);
                BaseItem baseItem = this.f20278l;
                boolean z9 = baseItem instanceof PendingItem;
                if (z9) {
                    mf.b bVar = workspaceViewModel.f7588j;
                    int iQ = ((jf.q) bVar).q();
                    PendingItem pendingItem = (PendingItem) baseItem;
                    int widgetId = pendingItem.getWidgetId();
                    String strFlattenToShortString = pendingItem.getComponentName().flattenToShortString();
                    gi.k.l(strFlattenToShortString, "item.componentName.flattenToShortString()");
                    z2 = z9;
                    lf.h0 h0Var = new lf.h0(iQ, widgetId, strFlattenToShortString, pendingItem.getSpanX(), pendingItem.getSpanY(), i10, i11, i12, pendingItem.getUser());
                    ((jf.q) bVar).v(h0Var);
                    widgetItem = h0Var;
                } else {
                    z2 = z9;
                    widgetItem = baseItem instanceof WidgetItem ? (WidgetItem) baseItem : null;
                }
                if (widgetItem != null && (event = HoneySharedDataKt.getEvent(workspaceViewModel.f7600n, "AddToStackedWidget")) != null) {
                    int id2 = i0Var2.getId();
                    View view = z2 ? null : this.f20279m;
                    DragType dragType = this.f20281o;
                    AddToStackedWidgetEventData addToStackedWidgetEventData = new AddToStackedWidgetEventData(id2, view, widgetItem, z3, dragType != null ? dragType.getFromState() : null, dragType != null ? dragType.getFromId() : 1);
                    this.f20273e = 1;
                    if (event.emit(addToStackedWidgetEventData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
