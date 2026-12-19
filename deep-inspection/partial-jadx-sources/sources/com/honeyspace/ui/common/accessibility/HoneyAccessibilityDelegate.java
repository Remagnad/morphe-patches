package com.honeyspace.ui.common.accessibility;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.os.Bundle;
import android.os.UserHandle;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.AddToHomeSharedEventData;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.DualAppUtils;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.quickoption.AddToHome;
import com.honeyspace.ui.common.quickoption.Disable;
import com.honeyspace.ui.common.quickoption.GlobalOption;
import com.honeyspace.ui.common.quickoption.RemoveFromHome;
import com.honeyspace.ui.common.quickoption.Uninstall;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.util.DisableAppConfirmationDialog;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.EditLockPopup;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.util.PopupAnchorInfoUtils;
import dagger.hilt.EntryPoints;
import java.util.List;
import java.util.Map;
import java.util.stream.Stream;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.d;
import mm.f;
import mm.n;
import nm.u;
import u4.o0;
import u4.p0;
import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyAccessibilityDelegate extends View.AccessibilityDelegate implements LogTag {
    private final d accessibilityUtils$delegate;
    private final Map<Integer, AccessibilityNodeInfo.AccessibilityAction> actions;
    private final d commonDataSource$delegate;
    private final Context context;
    private final d disableCandidateAppCache$delegate;
    private final d honeySharedData$delegate;
    public CoroutineScope scope;
    private final String tag;
    private final IconView target;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$addCustomActions$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        final /* synthetic */ UniversalSwitchInfo $usInfo;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(UniversalSwitchInfo universalSwitchInfo) {
            super(1);
            this.$usInfo = universalSwitchInfo;
        }

        @Override // um.c
        public final Boolean invoke(GlobalOption.Factory factory) {
            return Boolean.valueOf(factory.isSupported(HoneyAccessibilityDelegate.this.getContext(), this.$usInfo.getAnchorInfo(), HoneyAccessibilityDelegate.this.getDisableCandidateAppCache(), this.$usInfo.getHoneyPot().getHoneySpaceInfo()));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$addCustomActions$2, reason: invalid class name */
    public static final class AnonymousClass2 extends k implements c {
        final /* synthetic */ AccessibilityNodeInfo $info;
        final /* synthetic */ UniversalSwitchInfo $usInfo;
        final /* synthetic */ HoneyAccessibilityDelegate this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(UniversalSwitchInfo universalSwitchInfo, AccessibilityNodeInfo accessibilityNodeInfo, HoneyAccessibilityDelegate honeyAccessibilityDelegate) {
            super(1);
            this.$usInfo = universalSwitchInfo;
            this.$info = accessibilityNodeInfo;
            this.this$0 = honeyAccessibilityDelegate;
        }

        @Override // um.c
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((GlobalOption.Factory) obj);
            return n.f17980a;
        }

        public final void invoke(GlobalOption.Factory factory) {
            if (gi.k.d(factory, RemoveFromHome.Companion.getREMOVE_FROM_HOME())) {
                if (this.$usInfo.getAnchorInfo().isItemInFolder()) {
                    return;
                }
                this.$info.addAction((AccessibilityNodeInfo.AccessibilityAction) this.this$0.actions.get(Integer.valueOf(CustomAction.INSTANCE.getREMOVE_FROM_HOME())));
            } else if (gi.k.d(factory, AddToHome.Companion.getADD_TO_HOME())) {
                if (this.this$0.getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT)) {
                    return;
                }
                this.$info.addAction((AccessibilityNodeInfo.AccessibilityAction) this.this$0.actions.get(Integer.valueOf(CustomAction.INSTANCE.getADD_TO_HOME_SCREEN())));
            } else if (gi.k.d(factory, Disable.Companion.getDISABLE())) {
                this.$info.addAction((AccessibilityNodeInfo.AccessibilityAction) this.this$0.actions.get(Integer.valueOf(CustomAction.INSTANCE.getDISABLE())));
            } else if (gi.k.d(factory, Uninstall.Companion.getUNINSTALL())) {
                this.$info.addAction((AccessibilityNodeInfo.AccessibilityAction) this.this$0.actions.get(Integer.valueOf(CustomAction.INSTANCE.getUNINSTALL())));
            }
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$performAccessibilityAction$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$performAccessibilityAction$1", f = "HoneyAccessibilityDelegate.kt", i = {}, l = {167, GestureMotionDetector.DEGREE_180, 182}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02561 extends SuspendLambda implements e {
        final /* synthetic */ PopupAnchorInfo $anchorInfo;
        final /* synthetic */ View $host;
        int label;
        final /* synthetic */ HoneyAccessibilityDelegate this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02561(PopupAnchorInfo popupAnchorInfo, HoneyAccessibilityDelegate honeyAccessibilityDelegate, View view, Continuation<? super C02561> continuation) {
            super(2, continuation);
            this.$anchorInfo = popupAnchorInfo;
            this.this$0 = honeyAccessibilityDelegate;
            this.$host = view;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02561(this.$anchorInfo, this.this$0, this.$host, continuation);
        }

        /* JADX WARN: Code duplicated, block: B:32:0x00ab  */
        /* JADX WARN: Code duplicated, block: B:34:0x00bd A[RETURN] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableSharedFlow event;
            List listO;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 != 1) {
                    if (i6 == 2) {
                        a.l0(obj);
                        event = HoneySharedDataKt.getEvent(this.this$0.getHoneySharedData(), "RemoveFromHome");
                        if (event != null) {
                            listO = a.O(this.$anchorInfo.getItemInfo());
                            this.label = 3;
                            if (event.emit(listO, this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                        }
                    } else if (i6 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                }
                a.l0(obj);
            } else {
                a.l0(obj);
                if (this.$anchorInfo.isAppsButton()) {
                    PreferenceDataSource preferenceDataSource = this.this$0.getPreferenceDataSource();
                    Boolean boolBoxBoolean = Boxing.boxBoolean(false);
                    this.label = 1;
                    if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING, boolBoxBoolean, null, this, 4, null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (this.this$0.getAccessibilityUtils().isScreenReaderEnabled()) {
                    String label = this.$anchorInfo.getLabel();
                    if ((label.length() == 0) && this.$anchorInfo.isFolderItem()) {
                        label = this.this$0.getContext().getString(R.string.folder_name_hint);
                        gi.k.l(label, "context.getString(R.string.folder_name_hint)");
                    }
                    this.$host.announceForAccessibility(new AnnounceResources(this.this$0.getContext()).getRemovedFromHome(label));
                    this.label = 2;
                    if (DelayKt.delay(AnnounceResources.ANNOUNCE_DELAY_MEDIUM, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    event = HoneySharedDataKt.getEvent(this.this$0.getHoneySharedData(), "RemoveFromHome");
                    if (event != null) {
                        listO = a.O(this.$anchorInfo.getItemInfo());
                        this.label = 3;
                        if (event.emit(listO, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02561) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$performAccessibilityAction$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegate$performAccessibilityAction$2", f = "HoneyAccessibilityDelegate.kt", i = {}, l = {191}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02572 extends SuspendLambda implements e {
        final /* synthetic */ BaseItem $item;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02572(BaseItem baseItem, Continuation<? super C02572> continuation) {
            super(2, continuation);
            this.$item = baseItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return HoneyAccessibilityDelegate.this.new C02572(this.$item, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(HoneyAccessibilityDelegate.this.getHoneySharedData(), "AddToHome");
                if (event != null) {
                    AddToHomeSharedEventData addToHomeSharedEventData = new AddToHomeSharedEventData(a.O(this.$item), false, false, null, 14, null);
                    this.label = 1;
                    if (event.emit(addToHomeSharedEventData, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02572) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public HoneyAccessibilityDelegate(Context context, IconView iconView) {
        gi.k.m(context, "context");
        gi.k.m(iconView, "target");
        this.context = context;
        this.target = iconView;
        this.tag = "HoneyAccessibilityDelegate";
        this.accessibilityUtils$delegate = gi.k.G(new HoneyAccessibilityDelegate$accessibilityUtils$2(this));
        CustomAction customAction = CustomAction.INSTANCE;
        this.actions = u.v0(new f(Integer.valueOf(customAction.getMOVE()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getMOVE(), context.getString(R.string.action_move))), new f(Integer.valueOf(customAction.getREMOVE_FROM_HOME()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getREMOVE_FROM_HOME(), context.getString(R.string.action_remove_from_home))), new f(Integer.valueOf(customAction.getADD_TO_HOME_SCREEN()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getADD_TO_HOME_SCREEN(), context.getString(R.string.action_add_to_workspace))), new f(Integer.valueOf(customAction.getDISABLE()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getDISABLE(), context.getString(R.string.action_disable))), new f(Integer.valueOf(customAction.getUNINSTALL()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getUNINSTALL(), context.getString(R.string.action_uninstall))), new f(Integer.valueOf(customAction.getMOVE_TO_HOME()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getMOVE_TO_HOME(), context.getString(R.string.action_move_to_workspace))), new f(Integer.valueOf(customAction.getMOVE_TO_APPLIST()), new AccessibilityNodeInfo.AccessibilityAction(customAction.getMOVE_TO_APPLIST(), context.getString(R.string.action_move_to_apps))));
        this.disableCandidateAppCache$delegate = gi.k.G(new HoneyAccessibilityDelegate$disableCandidateAppCache$2(this));
        this.honeySharedData$delegate = gi.k.G(new HoneyAccessibilityDelegate$honeySharedData$2(this));
        this.commonDataSource$delegate = gi.k.G(new HoneyAccessibilityDelegate$commonDataSource$2(this));
    }

    private final void addCustomActions(IconView iconView, AccessibilityNodeInfo accessibilityNodeInfo) {
        if (iconView.getUniversalSwitchInfo() == null) {
            return;
        }
        UniversalSwitchInfo universalSwitchInfo = iconView.getUniversalSwitchInfo();
        gi.k.k(universalSwitchInfo, "null cannot be cast to non-null type com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo");
        if (universalSwitchInfo.getAnchorInfo().isAppListItem() || !getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT)) {
            if (!universalSwitchInfo.getAnchorInfo().isAppListItem() || universalSwitchInfo.getAnchorInfo().isItemInFolder() || !gi.k.d(universalSwitchInfo.getAppScreenViewTypeSupplier().mo181invoke(), PreferenceDataSource.SortType.ALPHABETIC_GRID.name())) {
                accessibilityNodeInfo.addAction(this.actions.get(Integer.valueOf(CustomAction.INSTANCE.getMOVE())));
            }
            if (universalSwitchInfo.getAnchorInfo().isItemInFolder()) {
                if (universalSwitchInfo.getAnchorInfo().isAppListItem()) {
                    accessibilityNodeInfo.addAction(this.actions.get(Integer.valueOf(CustomAction.INSTANCE.getMOVE_TO_APPLIST())));
                } else {
                    accessibilityNodeInfo.addAction(this.actions.get(Integer.valueOf(CustomAction.INSTANCE.getMOVE_TO_HOME())));
                }
            }
            getSupportedGlobalOptions().filter(new o0(26, new AnonymousClass1(universalSwitchInfo))).forEach(new p0(4, new AnonymousClass2(universalSwitchInfo, accessibilityNodeInfo, this)));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean addCustomActions$lambda$1(c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void addCustomActions$lambda$2(c cVar, Object obj) {
        gi.k.m(cVar, "$tmp0");
        cVar.invoke(obj);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.accessibilityUtils$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.honeySharedData$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final PreferenceDataSource getPreferenceDataSource() {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getPreferenceDataSource();
    }

    private final Stream<GlobalOption.Factory> getSupportedGlobalOptions() {
        return Stream.of((Object[]) new GlobalOption.Factory[]{RemoveFromHome.Companion.getREMOVE_FROM_HOME(), AddToHome.Companion.getADD_TO_HOME(), Disable.Companion.getDISABLE(), Uninstall.Companion.getUNINSTALL()});
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x005b, code lost:
    
        if (r10.hasDualApp(r11, r0) != false) goto L14;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final void uninstall(PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, UserHandle userHandle, ComponentName componentName) {
        if (getCommonDataSource().get(CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT) && !popupAnchorInfo.isAppListItem()) {
            EditLockPopup editLockPopup = EditLockPopup.INSTANCE;
            Context context = honeyPot.getView().getContext();
            gi.k.l(context, "honeyPot.getView().context");
            View rootView = honeyPot.getView().getRootView();
            gi.k.l(rootView, "honeyPot.getView().rootView");
            EditLockPopup.createAndShow$default(editLockPopup, context, rootView, false, null, 12, null);
            return;
        }
        DualAppUtils dualAppUtils = DualAppUtils.INSTANCE;
        if (dualAppUtils.supportDualApp(this.context)) {
            String packageName = componentName.getPackageName();
            gi.k.l(packageName, "componentName.packageName");
            if (!dualAppUtils.isDualApp(userHandle, packageName)) {
                String packageName2 = componentName.getPackageName();
                gi.k.l(packageName2, "componentName.packageName");
            }
            Context context2 = this.context;
            String packageName3 = componentName.getPackageName();
            gi.k.l(packageName3, "componentName.packageName");
            dualAppUtils.uninstallOrDisableDualApp(context2, packageName3, userHandle);
            return;
        }
        PackageUtils.INSTANCE.startUninstallActivity(this.context, componentName, PopupAnchorInfoUtils.getUserHandle$default(PopupAnchorInfoUtils.INSTANCE, popupAnchorInfo, false, 2, null));
    }

    public final CommonSettingsDataSource getCommonDataSource() {
        return (CommonSettingsDataSource) this.commonDataSource$delegate.getValue();
    }

    public final Context getContext() {
        return this.context;
    }

    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.disableCandidateAppCache$delegate.getValue();
    }

    public final CoroutineScope getScope() {
        CoroutineScope coroutineScope = this.scope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        gi.k.Z("scope");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final IconView getTarget() {
        return this.target;
    }

    @Override // android.view.View.AccessibilityDelegate
    public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo accessibilityNodeInfo) {
        gi.k.m(view, "host");
        gi.k.m(accessibilityNodeInfo, "info");
        setScope(ViewExtensionKt.getViewScope(view));
        addCustomActions(this.target, accessibilityNodeInfo);
        super.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
    }

    @Override // android.view.View.AccessibilityDelegate
    public boolean performAccessibilityAction(View view, int i6, Bundle bundle) {
        gi.k.m(view, "host");
        ViewParent parent = view.getParent();
        CellLayout cellLayout = parent instanceof CellLayout ? (CellLayout) parent : null;
        IconView iconView = (IconView) view;
        UniversalSwitchInfo universalSwitchInfo = iconView.getUniversalSwitchInfo();
        if (universalSwitchInfo != null && cellLayout != null) {
            PopupAnchorInfo anchorInfo = universalSwitchInfo.getAnchorInfo();
            BaseItem itemInfo = anchorInfo.getItemInfo();
            PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
            UserHandle userHandle$default = PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, anchorInfo, false, 2, null);
            ComponentName componentName$default = PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, anchorInfo, false, 2, null);
            CustomAction customAction = CustomAction.INSTANCE;
            if (i6 == customAction.getMOVE()) {
                cellLayout.initAccessibilityMoveOperator(iconView);
                AccessibilityMoveOperator accessibilityMoveOperator = cellLayout.getAccessibilityMoveOperator();
                if (accessibilityMoveOperator != null) {
                    accessibilityMoveOperator.startMoveItem();
                }
                return true;
            }
            if (i6 == customAction.getREMOVE_FROM_HOME()) {
                BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new C02561(anchorInfo, this, view, null), 3, null);
                return true;
            }
            if (i6 == customAction.getADD_TO_HOME_SCREEN()) {
                BuildersKt__Builders_commonKt.launch$default(getScope(), null, null, new C02572(itemInfo, null), 3, null);
                return true;
            }
            if (i6 == customAction.getDISABLE()) {
                DisableAppConfirmationDialog.Companion companion = DisableAppConfirmationDialog.Companion;
                Context context = this.context;
                gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
                Activity activity = (Activity) context;
                String packageName = componentName$default.getPackageName();
                BaseItem itemInfo2 = anchorInfo.getItemInfo();
                gi.k.k(itemInfo2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem");
                companion.createAndShow(activity, userHandle$default, packageName, String.valueOf(((IconItem) itemInfo2).getLabel().getValue()), ((Activity) this.context).getFragmentManager(), null);
                return true;
            }
            if (i6 == customAction.getUNINSTALL()) {
                uninstall(anchorInfo, universalSwitchInfo.getHoneyPot(), userHandle$default, componentName$default);
                return true;
            }
            if (i6 == customAction.getMOVE_TO_HOME()) {
                cellLayout.moveToOutside(iconView, true);
                return true;
            }
            if (i6 == customAction.getMOVE_TO_APPLIST()) {
                cellLayout.moveToOutside(iconView, false);
                return true;
            }
        }
        return super.performAccessibilityAction(view, i6, bundle);
    }

    public final void setScope(CoroutineScope coroutineScope) {
        gi.k.m(coroutineScope, "<set-?>");
        this.scope = coroutineScope;
    }
}
