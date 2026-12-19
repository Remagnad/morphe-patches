package hf;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddWidgetAndShortcutData;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13671e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WidgetListViewModel f13672h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ BaseItem f13673i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(WidgetListViewModel widgetListViewModel, BaseItem baseItem, Continuation continuation) {
        super(2, continuation);
        this.f13672h = widgetListViewModel;
        this.f13673i = baseItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f13672h, this.f13673i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableSharedFlow<BaseItem> addItemToStackedWidget;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13671e;
        WidgetListViewModel widgetListViewModel = this.f13672h;
        if (i6 == 0) {
            uh.a.l0(obj);
            StringBuilder sb2 = new StringBuilder("sendWidgetData ");
            BaseItem baseItem = this.f13673i;
            sb2.append(baseItem);
            LogTagBuildersKt.info(widgetListViewModel, sb2.toString());
            WidgetListOption widgetListOption = widgetListViewModel.f7434o;
            int stackedWidgetId = widgetListOption != null ? widgetListOption.getStackedWidgetId() : -1;
            HoneySharedData honeySharedData = widgetListViewModel.f7430k;
            if (stackedWidgetId != -1) {
                MutableSharedFlow event = HoneySharedDataKt.getEvent(honeySharedData, "AddWidgetAndShortcut");
                if (event != null) {
                    AddWidgetAndShortcutData addWidgetAndShortcutData = new AddWidgetAndShortcutData(baseItem, stackedWidgetId);
                    this.f13671e = 1;
                    if (event.emit(addWidgetAndShortcutData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                WidgetListOption widgetListOption2 = widgetListViewModel.f7434o;
                if (widgetListOption2 == null || (addItemToStackedWidget = widgetListOption2.getAddItemToStackedWidget()) == null) {
                    MutableSharedFlow event2 = HoneySharedDataKt.getEvent(honeySharedData, "AddWidgetAndShortcut");
                    if (event2 != null) {
                        AddWidgetAndShortcutData addWidgetAndShortcutData2 = new AddWidgetAndShortcutData(baseItem, stackedWidgetId);
                        this.f13671e = 3;
                        if (event2.emit(addWidgetAndShortcutData2, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                } else {
                    this.f13671e = 2;
                    if (addItemToStackedWidget.emit(baseItem, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            }
        } else {
            if (i6 != 1 && i6 != 2 && i6 != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        if (gi.k.d(widgetListViewModel.f7433n, HomeScreen.EditStackWidgetList.INSTANCE)) {
            widgetListViewModel.b(HomeScreen.StackedWidgetEdit.INSTANCE);
        } else {
            widgetListViewModel.b(HomeScreen.Normal.INSTANCE);
        }
        return mm.n.f17980a;
    }
}
