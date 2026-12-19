package com.honeyspace.ui.common.quickoption;

import android.app.Activity;
import android.content.Context;
import android.view.Display;
import android.view.View;
import android.widget.Toast;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.StackedWidgetItem;
import com.honeyspace.sdk.source.entity.WidgetItem;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import dagger.hilt.EntryPoints;
import gi.k;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.d;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class RemoveFromHome extends GlobalOption {
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory REMOVE_FROM_HOME = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.RemoveFromHome$Companion$REMOVE_FROM_HOME$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new RemoveFromHome(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (popupAnchorInfo.isRunningTaskChild() || popupAnchorInfo.isAppListItem() || popupAnchorInfo.isSearchAppItem()) {
                return false;
            }
            return (honeySpaceInfo != null && !honeySpaceInfo.isHomeOnlySpace()) || !(popupAnchorInfo.isApplicationItem() || popupAnchorInfo.isFolderItem()) || RemoveFromHome.Companion.isSmartSwitchRestoredItem(popupAnchorInfo.getItemInfo());
        }
    };
    private static final String SA_LOGGING_DETAIL_VALUE = "2";
    private final d accessibilityUtils$delegate;
    private final HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private final HoneySharedData honeySharedData;
    private final HoneySpaceComponentEntryPoint honeySpaceComponentEntryPoint;
    private final d preferenceDataSource$delegate;
    private final d resizableFrameHolder$delegate;
    private final CoroutineScope scope;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean isSmartSwitchRestoredItem(BaseItem baseItem) {
            if (baseItem instanceof AppItem) {
                IconState value = ((AppItem) baseItem).getIconState().getValue();
                return value == IconState.SMARTSWITCH_RESTORED || value == IconState.SCLOUD_RESTORED || IconState.Companion.isDenyIconState(value);
            }
            if (baseItem instanceof WidgetItem) {
                int restored = ((WidgetItem) baseItem).getRestored();
                return restored == IconState.SMARTSWITCH_RESTORED.getState() || restored == IconState.SCLOUD_RESTORED.getState() || IconState.Companion.isDenyIconState(restored);
            }
            if (!(baseItem instanceof StackedWidgetItem)) {
                return false;
            }
            int restored2 = ((StackedWidgetItem) baseItem).getRestored();
            return restored2 == IconState.SMARTSWITCH_RESTORED.getState() || restored2 == IconState.SCLOUD_RESTORED.getState() || IconState.Companion.isDenyIconState(restored2);
        }

        public final GlobalOption.Factory getREMOVE_FROM_HOME() {
            return RemoveFromHome.REMOVE_FROM_HOME;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.RemoveFromHome$onClick$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.RemoveFromHome$onClick$1", f = "RemoveFromHome.kt", i = {}, l = {97}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RemoveFromHome.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                PreferenceDataSource preferenceDataSource = RemoveFromHome.this.getPreferenceDataSource();
                Boolean boolBoxBoolean = Boxing.boxBoolean(false);
                this.label = 1;
                if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING, boolBoxBoolean, null, this, 4, null) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.RemoveFromHome$removeFromHome$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.RemoveFromHome$removeFromHome$1", f = "RemoveFromHome.kt", i = {}, l = {129, 133}, m = "invokeSuspend", n = {}, s = {})
    public static final class C03051 extends SuspendLambda implements e {
        final /* synthetic */ View $view;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03051(View view, Continuation<? super C03051> continuation) {
            super(2, continuation);
            this.$view = view;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return RemoveFromHome.this.new C03051(this.$view, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 == 1) {
                    uh.a.l0(obj);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj);
                }
                return n.f17980a;
            }
            uh.a.l0(obj);
            if (RemoveFromHome.this.getAccessibilityUtils().isScreenReaderEnabled()) {
                String label = RemoveFromHome.this.getItemInfo().getLabel();
                if ((label.length() == 0) && RemoveFromHome.this.getItemInfo().isFolderItem()) {
                    label = RemoveFromHome.this.getContext().getString(R.string.folder_name_hint);
                    k.l(label, "context.getString(R.string.folder_name_hint)");
                }
                this.$view.announceForAccessibility(new AnnounceResources(RemoveFromHome.this.getContext()).getRemovedFromHome(label));
                this.label = 1;
                if (DelayKt.delay(AnnounceResources.ANNOUNCE_DELAY_MEDIUM, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            RemoveFromHome.this.getClose().mo181invoke();
            MutableSharedFlow event = HoneySharedDataKt.getEvent(RemoveFromHome.this.honeySharedData, "RemoveFromHome");
            if (event != null) {
                List listO = uh.a.O(RemoveFromHome.this.getItemInfo().getItemInfo());
                this.label = 2;
                if (event.emit(listO, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C03051) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ RemoveFromHome(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData, coroutineScope);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.accessibilityUtils$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PreferenceDataSource getPreferenceDataSource() {
        return (PreferenceDataSource) this.preferenceDataSource$delegate.getValue();
    }

    private final ResizableFrameHolder getResizableFrameHolder() {
        return (ResizableFrameHolder) this.resizableFrameHolder$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onClick$lambda$0(RemoveFromHome removeFromHome, View view) {
        k.m(removeFromHome, "this$0");
        k.m(view, "$view");
        removeFromHome.removeFromHome(view);
    }

    private final void removeFromHome(View view) {
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C03051(view, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return isEditLockMode();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        k.m(view, "view");
        setSaLoggingDetail("2");
        super.onClick(view);
        if (isDisableOption(getItemInfo())) {
            getClose().mo181invoke();
            showEditLockPopup();
            return;
        }
        if (getItemInfo().isAppsButton()) {
            getClose().mo181invoke();
            BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new AnonymousClass1(null), 3, null);
            Toast.makeText(getContext(), R.string.apps_button_removed, 0).show();
        } else {
            if (!getItemInfo().isStackedWidgetItem()) {
                removeFromHome(view);
                return;
            }
            getClose().mo181invoke();
            ResizableFrameHolder.clearResizeFrameIfExists$default(getResizableFrameHolder(), null, 1, null);
            DeleteStackedWidgetDialog.Companion companion = DeleteStackedWidgetDialog.Companion;
            Context context = getContext();
            k.k(context, "null cannot be cast to non-null type android.app.Activity");
            String string = getContext().getString(R.string.remove_all_stacked_widget);
            k.l(string, "context.getString(R.stri…emove_all_stacked_widget)");
            companion.createAndShow((Activity) context, string, new f.e(24, this, view));
        }
    }

    private RemoveFromHome(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
        super(R.drawable.quick_option_ic_remove, popupAnchorInfo.isStackedWidgetItem() ? R.string.quick_option_remove_all : R.string.quick_option_remove_shortcut, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
        this.scope = coroutineScope;
        this.accessibilityUtils$delegate = k.G(new RemoveFromHome$accessibilityUtils$2(context));
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.generatedComponentManager = honeySpaceComponent;
        Display display = context.getDisplay();
        Object obj = EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class);
        k.l(obj, "get(\n        generatedCo…ryPoint::class.java\n    )");
        this.honeySpaceComponentEntryPoint = (HoneySpaceComponentEntryPoint) obj;
        this.preferenceDataSource$delegate = k.G(new RemoveFromHome$preferenceDataSource$2(this));
        this.resizableFrameHolder$delegate = k.G(new RemoveFromHome$resizableFrameHolder$2(this, context));
    }
}
