package pj;

import android.view.View;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppsEdgeItem f20399e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f20400h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f20401i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AvailableListViewModel f20402j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(View view, AvailableListViewModel availableListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f20401i = view;
        this.f20402j = availableListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f20401i, this.f20402j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x0081  */
    /* JADX WARN: Code duplicated, block: B:25:0x008b A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AppsEdgeItem appsEdgeItem;
        Object objCreateAppItem$default;
        MutableSharedFlow event;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20400h;
        AvailableListViewModel availableListViewModel = this.f20402j;
        View view = this.f20401i;
        if (i6 != 0) {
            if (i6 == 1) {
                AppsEdgeItem appsEdgeItem2 = this.f20399e;
                uh.a.l0(obj);
                appsEdgeItem = appsEdgeItem2;
                objCreateAppItem$default = obj;
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        Object tag = view.getTag();
        appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
        if (appsEdgeItem == null || !(appsEdgeItem.getItem() instanceof AppItem)) {
            event = HoneySharedDataKt.getEvent(availableListViewModel.f7789i, "DragAvailableAppStart");
            if (event != null) {
                this.f20399e = null;
                this.f20400h = 2;
                if (event.emit(view, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            IconItemDataCreator iconItemDataCreator = availableListViewModel.f7791k;
            int id2 = appsEdgeItem.getItem().getId();
            IconItem item = appsEdgeItem.getItem();
            k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
            ComponentKey component = ((AppItem) item).getComponent();
            this.f20399e = appsEdgeItem;
            this.f20400h = 1;
            objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, id2, component, (IconStyle) null, false, (Continuation) this, 12, (Object) null);
            if (objCreateAppItem$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return n.f17980a;
        appsEdgeItem.setItem((IconItem) objCreateAppItem$default);
        event = HoneySharedDataKt.getEvent(availableListViewModel.f7789i, "DragAvailableAppStart");
        if (event != null) {
            this.f20399e = null;
            this.f20400h = 2;
            if (event.emit(view, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return n.f17980a;
    }
}
