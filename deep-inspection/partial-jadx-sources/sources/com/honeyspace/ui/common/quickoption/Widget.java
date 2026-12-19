package com.honeyspace.ui.common.quickoption;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.os.Bundle;
import android.os.UserHandle;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.quickoption.PopupAnchorInfo;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.OpenWidgetGlobalOptionsData;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.data.WidgetListOption;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.model.FolderType;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.PopupAnchorInfoUtils;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class Widget extends GlobalOption {
    private static final String SA_LOGGING_DETAIL_VALUE = "11";
    private final HoneySharedData honeySharedData;
    public static final Companion Companion = new Companion(null);
    private static final GlobalOption.Factory WIDGET = new GlobalOption.Factory() { // from class: com.honeyspace.ui.common.quickoption.Widget$Companion$WIDGET$1
        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public GlobalOption getOption(Context context, View view, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, CoroutineScope coroutineScope) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(honeyPot, "honeyPot");
            k.m(honeySharedData, "honeySharedData");
            k.m(coroutineScope, "scope");
            return new Widget(context, popupAnchorInfo, honeyPot, honeySharedData, null);
        }

        @Override // com.honeyspace.ui.common.quickoption.GlobalOption.Factory
        public boolean isSupported(Context context, PopupAnchorInfo popupAnchorInfo, DisableCandidateAppCache disableCandidateAppCache, HoneySpaceInfo honeySpaceInfo) {
            k.m(context, "context");
            k.m(popupAnchorInfo, "itemInfo");
            k.m(disableCandidateAppCache, "disableCandidateAppCache");
            if (popupAnchorInfo.isSearchAppItem() || !(popupAnchorInfo.getItemInfo() instanceof AppItem)) {
                return false;
            }
            AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(context);
            PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
            List<AppWidgetProviderInfo> installedProvidersForPackage = appWidgetManager.getInstalledProvidersForPackage(PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null).getPackageName(), PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, popupAnchorInfo, false, 2, null));
            k.l(installedProvidersForPackage, "widgetManager.getInstall…                        )");
            ArrayList arrayList = new ArrayList();
            Iterator<T> it = installedProvidersForPackage.iterator();
            while (true) {
                if (!it.hasNext()) {
                    return !arrayList.isEmpty();
                }
                Object next = it.next();
                if ((((AppWidgetProviderInfo) next).widgetFeatures & 2) == 0) {
                    arrayList.add(next);
                }
            }
        }
    };

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GlobalOption.Factory getWIDGET() {
            return Widget.WIDGET;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.quickoption.Widget$createAddWidgetHoney$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.quickoption.Widget$createAddWidgetHoney$1", f = "Widget.kt", i = {}, l = {79}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ String $packageName;
        final /* synthetic */ HoneyState $type;
        final /* synthetic */ UserHandle $userId;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(HoneyState honeyState, String str, UserHandle userHandle, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$type = honeyState;
            this.$packageName = str;
            this.$userId = userHandle;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return Widget.this.new AnonymousClass1(this.$type, this.$packageName, this.$userId, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                MutableSharedFlow event = HoneySharedDataKt.getEvent(Widget.this.honeySharedData, "OpenWidgetGlobalOptions");
                if (event != null) {
                    HoneyState honeyState = this.$type;
                    String str = this.$packageName;
                    k.l(str, ParserConstants.ATTR_PACKAGE_NAME);
                    String type = Widget.this.getHoneyPot().getType();
                    Honey parent = Widget.this.getHoneyPot().getParent();
                    OpenWidgetGlobalOptionsData openWidgetGlobalOptionsData = new OpenWidgetGlobalOptionsData(honeyState, str, type, parent != null ? parent.getRoot() : null, this.$userId);
                    this.label = 1;
                    if (event.emit(openWidgetGlobalOptionsData, this) == coroutine_suspended) {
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

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public /* synthetic */ Widget(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData, f fVar) {
        this(context, popupAnchorInfo, honeyPot, honeySharedData);
    }

    private final void createAddWidgetHoney(HoneyPot honeyPot, HoneyState honeyState) {
        if (k.d(honeyPot.getType(), HoneyType.TASKBAR.getType()) || k.d(honeyPot.getType(), HoneyType.MORETASKS.getType())) {
            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(honeyPot.getHoneyScreenManager(), honeyState, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
            PopupAnchorInfoUtils popupAnchorInfoUtils = PopupAnchorInfoUtils.INSTANCE;
            BuildersKt__Builders_commonKt.launch$default(getHoneyPot().getHoneyPotScope(), null, null, new AnonymousClass1(honeyState, PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null).getPackageName(), PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils, getItemInfo(), false, 2, null), null), 3, null);
            return;
        }
        String type = HoneyType.WIDGETLIST.getType();
        PopupAnchorInfoUtils popupAnchorInfoUtils2 = PopupAnchorInfoUtils.INSTANCE;
        Honey honeyCreateHoney$default = HoneyPot.createHoney$default(honeyPot, null, type, 0, uh.a.O(new WidgetListOption(PopupAnchorInfoUtils.getComponentName$default(popupAnchorInfoUtils2, getItemInfo(), false, 2, null).getPackageName(), null, honeyState, false, PopupAnchorInfoUtils.getUserHandle$default(popupAnchorInfoUtils2, getItemInfo(), false, 2, null), null, 0, null, null, 482, null)), 5, null);
        if (honeyCreateHoney$default != null) {
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            View rootView = honeyPot.getRootView();
            if (rootView != null) {
                ViewExtensionKt.addView(rootView, honeyCreateHoney$default.getView(), layoutParams);
            }
        }
    }

    private final HoneyState getAddWidgetType(HoneyPot honeyPot) {
        String type = getHoneyPot().getType();
        if (k.d(type, HoneyType.APPLIST.getType())) {
            return AppScreen.AddWidget.INSTANCE;
        }
        if (k.d(type, HoneyType.WORKSPACE.getType()) ? true : k.d(type, HoneyType.HOTSEAT.getType()) ? true : k.d(type, HoneyType.MORETASKS.getType()) ? true : k.d(type, HoneyType.RUNNINGTASKS.getType())) {
            return HomeScreen.AddWidget.INSTANCE;
        }
        if (k.d(type, HoneyType.FOLDER.getType())) {
            return getOpenFolderWidgetType(honeyPot);
        }
        return null;
    }

    private final HoneyState getOpenFolderWidgetType(HoneyPot honeyPot) {
        if (k.d(honeyPot.getType(), HoneyType.APP_SCREEN.getType())) {
            return isOpenPopupFolder() ? AppScreen.AddWidgetPopupFolder.INSTANCE : AppScreen.AddWidgetFolder.INSTANCE;
        }
        return isOpenPopupFolder() ? HomeScreen.AddWidgetPopupFolder.INSTANCE : HomeScreen.AddWidgetFolder.INSTANCE;
    }

    private final boolean isOpenPopupFolder() {
        Bundle bundleData;
        HoneyData data = getHoneyPot().getData();
        return k.d((data == null || (bundleData = data.getBundleData()) == null) ? null : (FolderType) bundleData.getSerializable(SharedDataConstants.OPEN_FOLDER_TYPE, FolderType.class), FolderType.PopupType.INSTANCE);
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption
    public boolean isDisableOption(PopupAnchorInfo popupAnchorInfo) {
        k.m(popupAnchorInfo, "itemInfo");
        return isEditLockMode();
    }

    @Override // com.honeyspace.ui.common.quickoption.GlobalOption, android.view.View.OnClickListener
    public void onClick(View view) {
        Honey honeyPot;
        HoneyState addWidgetType;
        k.m(view, "view");
        setSaLoggingDetail(SA_LOGGING_DETAIL_VALUE);
        super.onClick(view);
        getClose().mo181invoke();
        if (isDisableOption(getItemInfo())) {
            showEditLockPopup();
            return;
        }
        Honey parent = getHoneyPot().getParent();
        if (parent == null || (honeyPot = parent.getRoot()) == null) {
            honeyPot = getHoneyPot();
        }
        HoneyPot honeyPot2 = honeyPot instanceof HoneyPot ? (HoneyPot) honeyPot : null;
        if (honeyPot2 == null || (addWidgetType = getAddWidgetType(honeyPot2)) == null) {
            return;
        }
        createAddWidgetHoney(honeyPot2, addWidgetType);
    }

    private Widget(Context context, PopupAnchorInfo popupAnchorInfo, HoneyPot honeyPot, HoneySharedData honeySharedData) {
        super(R.drawable.quick_option_ic_widget, R.string.widgets, popupAnchorInfo, context, honeyPot);
        this.honeySharedData = honeySharedData;
    }
}
