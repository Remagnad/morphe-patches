package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class CreateStackedWidget extends GlobalOption {
    private final MutableSharedFlow<BaseItem> addItemToStackedWidgetFlow;
    private final HoneySharedData honeySharedData;
    private final CoroutineScope scope;
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory CREATE_STACKED_WIDGET = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.CreateStackedWidget$Companion$CREATE_STACKED_WIDGET$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new CreateStackedWidget(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        /* JADX WARN: Code duplicated, block: B:6:0x002f  */
        /* JADX WARN: Code duplicated, block: B:8:0x0037  */
        /* JADX WARN: Code restructure failed: missing block: B:9:0x004c, code lost:
        
            if (((com.honeyspace.sdk.source.entity.WidgetItem) r0).getRestored() == com.honeyspace.sdk.source.entity.IconState.SMARTSWITCH_RESTORED.getState()) goto L10;
         */
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (!(popupAnchorInfo.getItemInfo() instanceof StackedWidgetItem)) {
                if (popupAnchorInfo.getItemInfo() instanceof WidgetItem) {
                    BaseItem itemInfo = popupAnchorInfo.getItemInfo();
                    k.k(itemInfo, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.WidgetItem");
                }
                if (popupAnchorInfo.isWidgetItem()) {
                    return false;
                }
            }
            BaseItem itemInfo2 = popupAnchorInfo.getItemInfo();
            k.k(itemInfo2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.StackedWidgetItem");
            if (((StackedWidgetItem) itemInfo2).getRestored() != IconState.SMARTSWITCH_RESTORED.getState()) {
                if (popupAnchorInfo.getItemInfo() instanceof WidgetItem) {
                    BaseItem itemInfo3 = popupAnchorInfo.getItemInfo();
                    k.k(itemInfo3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.WidgetItem");
                }
                return popupAnchorInfo.isWidgetItem() && popupAnchorInfo.getWidgetSpanX() > 1;
            }
            return false;
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getCREATE_STACKED_WIDGET() {
            return CreateStackedWidget.CREATE_STACKED_WIDGET;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.CreateStackedWidget$setAddItemToStackedWidgetFlow$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.CreateStackedWidget$setAddItemToStackedWidgetFlow$1", f = "CreateStackedWidget.kt", i = {}, l = {79}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = CreateStackedWidget.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // um.e
        public final Object invoke(BaseItem baseItem, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(baseItem, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                BaseItem baseItem = (BaseItem) this.L$0;
                MutableSharedFlow event = HoneySharedDataKt.getEvent(CreateStackedWidget.this.honeySharedData, "CreateStackedWidget");
                if (event != null) {
                    mm.f fVar = new mm.f(CreateStackedWidget.this.getItemInfo().getItemInfo(), baseItem);
                    this.label = 1;
                    if (event.emit(fVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
    }

    public /* synthetic */ CreateStackedWidget(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    private final void createWidgetListHoney(HoneyPot honeyPot) {
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(honeyPot, null, HoneyType.WIDGETLIST.getType(), 0, uh.a.O(new WidgetListOption(null, new int[]{getItemInfo().getWidgetSpanX(), getItemInfo().getWidgetSpanY()}, HomeScreen.CreateStackWidgetList.INSTANCE, false, null, this.addItemToStackedWidgetFlow, 0, null, null, 465, null)), 5, null);
        if (honeyCreateHoney$default != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View rootView = honeyPot.getRootView();
            if (rootView != null) {
                ViewExtensionKt.addView(rootView, honeyCreateHoney$default.getView(), layoutParams);
            }
        }
        setAddItemToStackedWidgetFlow(this.addItemToStackedWidgetFlow);
    }

    private final void setAddItemToStackedWidgetFlow(MutableSharedFlow<BaseItem> mutableSharedFlow) {
        FlowKt.launchIn(FlowKt.onEach(mutableSharedFlow, new AnonymousClass1(null)), this.scope);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return isEditLockMode();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        super.onClick(view);
        getClose().mo181invoke();
        if (isDisableOption(getItemInfo())) {
            showEditLockPopup();
            return;
        }
        Honey parent = getHoneyPot().getParent();
        Honey root = parent != null ? parent.getRoot() : null;
        k.k(root, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
        createWidgetListHoney((HoneyPot) root);
    }

    private CreateStackedWidget(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.widget_stack_ic_create_stock, R.string.quick_option_create_stack, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
        this.addItemToStackedWidgetFlow = SharedFlowKt.MutableSharedFlow$default(0, 0, null, 7, null);
    }
}
