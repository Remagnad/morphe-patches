package of;

import android.view.View;
import androidx.databinding.ObservableArrayList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.WidgetDropAcceptable;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19165e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f19166h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ long f19167i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19168j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ WidgetDropAcceptable f19169k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ View f19170l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ BaseItem f19171m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ DragType f19172n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(long j10, WorkspaceCellLayout workspaceCellLayout, WidgetDropAcceptable widgetDropAcceptable, View view, BaseItem baseItem, DragType dragType, Continuation continuation) {
        super(2, continuation);
        this.f19167i = j10;
        this.f19168j = workspaceCellLayout;
        this.f19169k = widgetDropAcceptable;
        this.f19170l = view;
        this.f19171m = baseItem;
        this.f19172n = dragType;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m0 m0Var = new m0(this.f19167i, this.f19168j, this.f19169k, this.f19170l, this.f19171m, this.f19172n, continuation);
        m0Var.f19166h = obj;
        return m0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        CoroutineScope coroutineScope;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19165e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope2 = (CoroutineScope) this.f19166h;
            this.f19166h = coroutineScope2;
            this.f19165e = 1;
            if (DelayKt.delay(this.f19167i, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            coroutineScope = coroutineScope2;
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            coroutineScope = (CoroutineScope) this.f19166h;
            uh.a.l0(obj);
        }
        if (CoroutineScopeKt.isActive(coroutineScope)) {
            WorkspaceCellLayout workspaceCellLayout = this.f19168j;
            LogTagBuildersKt.info(workspaceCellLayout, "StackedWidgetEditJob is activated");
            WorkspaceViewModel viewModel = workspaceCellLayout.getViewModel();
            viewModel.getClass();
            WidgetDropAcceptable widgetDropAcceptable = this.f19169k;
            gi.k.m(widgetDropAcceptable, "destView");
            View view = this.f19170l;
            gi.k.m(view, "dragWidget");
            BaseItem baseItem = this.f19171m;
            gi.k.m(baseItem, "widgetItem");
            DragType dragType = this.f19172n;
            gi.k.m(dragType, "dragType");
            LogTagBuildersKt.info(viewModel, "onWidgetOverlappedOnToTarget");
            int dropTargetType = widgetDropAcceptable.getDropTargetType();
            Object obj2 = null;
            ObservableArrayList observableArrayList = viewModel.f7578e0;
            if (dropTargetType == 0 && (widgetDropAcceptable instanceof HoneyAppWidgetHostView)) {
                for (Object obj3 : observableArrayList) {
                    PopupAnchorInfo popupAnchorInfo = (lf.i0) obj3;
                    if ((popupAnchorInfo instanceof WidgetItem) && ((WidgetItem) popupAnchorInfo).getAppWidgetId() == ((HoneyAppWidgetHostView) widgetDropAcceptable).getAppWidgetId()) {
                        obj2 = obj3;
                        break;
                    }
                }
                lf.i0 i0Var = (lf.i0) obj2;
                if (i0Var != null) {
                    viewModel.e0().d(false);
                    viewModel.F(i0Var);
                    viewModel.I(i0Var.c(), i0Var.d(), i0Var.e(), view, baseItem, true, dragType);
                }
            } else if (widgetDropAcceptable.getDropTargetType() == 1) {
                for (Object obj4 : observableArrayList) {
                    if (((lf.i0) obj4).getId() == widgetDropAcceptable.getContainerId()) {
                        obj2 = obj4;
                        break;
                    }
                }
                lf.i0 i0Var2 = (lf.i0) obj2;
                if (i0Var2 != null) {
                    viewModel.I(i0Var2.c(), i0Var2.d(), i0Var2.e(), view, baseItem, true, dragType);
                }
            }
            workspaceCellLayout.getStackedWidgetCreateModeBackgroundHolder().a();
        }
        return mm.n.f17980a;
    }
}
