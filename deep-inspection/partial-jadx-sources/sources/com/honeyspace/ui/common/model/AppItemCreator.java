package com.honeyspace.ui.common.model;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.os.Trace;
import android.os.UserHandle;
import androidx.lifecycle.MutableLiveData;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.EncryptionUtils;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.n;
import nm.j;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class AppItemCreator implements LogTag {
    private List<String> allowPackagesToNonMainActivity;

    @Inject
    public AutoInstallsLayout autoInstallsLayout;

    @Inject
    public ContainerDataRetriever containerDataRetriever;

    @Inject
    @ApplicationContext
    public Context context;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    @Inject
    public DenyIconDataSource denyIconDataSource;

    @Inject
    public HoneyDataSource honeyDataSource;

    @Inject
    public HoneySystemSource honeySystemSource;

    @Inject
    public IconItemDataCreator iconItemDataCreator;

    @Inject
    public InstallSessionHelper installSessionHelper;
    private HashMap<PackageKey, PackageInstaller.SessionInfo> installSessionMap;

    @Inject
    public OpenMarketCustomizationOperator omcOperator;

    @Inject
    public CoroutineScope scope;
    private final String tag = "AppItemCreator";

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.AppItemCreator$create$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.AppItemCreator", f = "AppItemCreator.kt", i = {0, 0, 0, 0}, l = {85}, m = "create", n = {"this", "data", "componentKey", "copySoftwareBitmap"}, s = {"L$0", "L$1", "L$2", "Z$0"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AppItemCreator.this.create(0, null, null, false, false, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.model.AppItemCreator$create$5, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.model.AppItemCreator$create$5", f = "AppItemCreator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass5 extends SuspendLambda implements e {
        final /* synthetic */ AppItem $appItem;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass5(AppItem appItem, Continuation<? super AnonymousClass5> continuation) {
            super(2, continuation);
            this.$appItem = appItem;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass5(this.$appItem, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
            Drawable value = this.$appItem.getIcon().getValue();
            if ((value instanceof BitmapDrawable) && ((BitmapDrawable) value).getBitmap() != null) {
                try {
                    Trace.beginSection("copy bitmap(app)");
                    if (!Rune.Companion.getSUPPORT_FOLDER_ICON_CACHE()) {
                        this.$appItem.setIconBySoftwareConfig(((BitmapDrawable) value).getBitmap().copy(Bitmap.Config.ARGB_8888, true));
                    }
                } finally {
                    Trace.endSection();
                }
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass5) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public AppItemCreator() {
    }

    private final ComponentKey getReplacedComponent(String str, UserHandle userHandle, List<ComponentKey> list) {
        Object obj = null;
        if (!isSingleComponent(str, userHandle, list)) {
            return null;
        }
        for (Object obj2 : list) {
            if (((ComponentKey) obj2).equalsTo(str, userHandle)) {
                obj = obj2;
                break;
            }
        }
        return (ComponentKey) obj;
    }

    private final PackageInstaller.SessionInfo getSessionInfo(String str) {
        ComponentName componentNameUnflattenFromString;
        String packageName = (str == null || (componentNameUnflattenFromString = ComponentName.unflattenFromString(str)) == null) ? null : componentNameUnflattenFromString.getPackageName();
        if (packageName == null) {
            LogTagBuildersKt.warn(this, "fail to get sessionInfo with " + str);
            return null;
        }
        if (this.installSessionMap == null) {
            this.installSessionMap = getInstallSessionHelper().getActiveSessions();
        }
        HashMap<PackageKey, PackageInstaller.SessionInfo> map = this.installSessionMap;
        if (map == null) {
            return null;
        }
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        k.l(userHandleMyUserHandle, "myUserHandle()");
        return map.get(new PackageKey(packageName, userHandleMyUserHandle));
    }

    public static /* synthetic */ ComponentKey getValidComponentKey$default(AppItemCreator appItemCreator, ItemData itemData, String str, List list, List list2, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 16) != 0) {
            z2 = false;
        }
        boolean z9 = z2;
        if ((i6 & 32) != 0) {
            z3 = true;
        }
        return appItemCreator.getValidComponentKey(itemData, str, list, list2, z9, z3);
    }

    private final boolean isSingleComponent(String str, UserHandle userHandle, List<ComponentKey> list) {
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (((ComponentKey) obj).equalsTo(str, userHandle)) {
                arrayList.add(obj);
            }
        }
        if (arrayList.size() != 1) {
            return false;
        }
        List<ComponentKey> allComponentsInDB = getContainerDataRetriever().getAllComponentsInDB();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj2 : allComponentsInDB) {
            if (((ComponentKey) obj2).equalsTo(str, userHandle)) {
                arrayList2.add(obj2);
            }
        }
        return arrayList2.size() == 1;
    }

    private final void setDenyListIconInfo(AppItem appItem, ItemData itemData) {
        LogTagBuildersKt.info(this, "[setDenyListIconInfo] " + itemData);
        appItem.setIconState(new MutableLiveData<>(IconState.Companion.stateOf(itemData.getRestored())));
        appItem.setLabel(new MutableLiveData<>(itemData.getTitle()));
        appItem.setIcon(new MutableLiveData<>(getContext().getPackageManager().semGetDrawableForIconTray(new BitmapDrawable(getContext().getResources(), itemData.getIcon()), 16)));
    }

    private final void setSmartSwitchRestoredInfo(AppItem appItem, ItemData itemData) {
        PackageInstaller.SessionInfo sessionInfo = getSessionInfo(itemData.getComponent());
        if (sessionInfo != null) {
            LogTagBuildersKt.info(this, "[setSmartSwitchRestoredInfo] " + itemData);
            appItem.setIconState(new MutableLiveData<>(IconState.SMARTSWITCH_RESTORED));
            Object obj = sessionInfo.appLabel;
            if (obj == null) {
                obj = "";
            }
            appItem.setLabel(new MutableLiveData<>(obj));
            PackageManager packageManager = getContext().getPackageManager();
            Resources resources = getContext().getResources();
            Bitmap appIcon = sessionInfo.getAppIcon();
            if (appIcon == null) {
                appIcon = getHoneySystemSource().getIconSource().getDefaultIcon();
            }
            appItem.setIcon(new MutableLiveData<>(packageManager.semGetDrawableForIconTray(new BitmapDrawable(resources, appIcon), 16)));
        }
        if (BnrUtils.INSTANCE.needKeepDummyItem(getContext(), itemData.getComponent())) {
            LogTagBuildersKt.info(this, "[setSmartSwitchRestoredInfo] keep dummy " + itemData);
            appItem.setIconState(new MutableLiveData<>(IconState.SMARTSWITCH_RESTORED));
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public final Object create(int i6, ItemData itemData, ComponentKey componentKey, boolean z2, boolean z3, Continuation<? super AppItem> continuation) {
        AnonymousClass1 anonymousClass1;
        ItemData itemData2;
        ComponentKey componentKey2;
        boolean z9;
        Object objCreateAppItem$default;
        Object next;
        ComponentKey componentKey3;
        AppItemCreator appItemCreator = this;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        AnonymousClass1 anonymousClass2 = anonymousClass1;
        Object obj = anonymousClass2.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = anonymousClass2.label;
        boolean z10 = true;
        if (i11 == 0) {
            uh.a.l0(obj);
            IconItemDataCreator iconItemDataCreator = getIconItemDataCreator();
            anonymousClass2.L$0 = appItemCreator;
            itemData2 = itemData;
            anonymousClass2.L$1 = itemData2;
            componentKey2 = componentKey;
            anonymousClass2.L$2 = componentKey2;
            z9 = z2;
            anonymousClass2.Z$0 = z9;
            anonymousClass2.label = 1;
            objCreateAppItem$default = IconItemDataCreator.createAppItem$default(iconItemDataCreator, i6, componentKey, (IconStyle) null, z3, anonymousClass2, 4, (Object) null);
            if (objCreateAppItem$default == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            boolean z11 = anonymousClass2.Z$0;
            ComponentKey componentKey4 = (ComponentKey) anonymousClass2.L$2;
            ItemData itemData3 = (ItemData) anonymousClass2.L$1;
            AppItemCreator appItemCreator2 = (AppItemCreator) anonymousClass2.L$0;
            uh.a.l0(obj);
            z9 = z11;
            componentKey2 = componentKey4;
            appItemCreator = appItemCreator2;
            objCreateAppItem$default = obj;
            itemData2 = itemData3;
        }
        AppItem appItem = (AppItem) objCreateAppItem$default;
        List<ComponentKey> activityList = appItemCreator.getHoneySystemSource().getPackageSource().getActivityList();
        Iterator<T> it = activityList.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            componentKey3 = (ComponentKey) next;
        } while (!(k.d(componentKey2, componentKey3) && componentKey3.isSuspended()));
        if (((ComponentKey) next) != null) {
            appItem.setIconState(new MutableLiveData<>(IconState.APP_SUSPENDED));
        }
        if (appItemCreator.getHoneySystemSource().getPackageSource().isSafeMode() && !activityList.contains(componentKey2)) {
            appItem.setIconState(new MutableLiveData<>(IconState.APP_SUSPENDED));
        }
        if (itemData2 != null) {
            if (IconState.Companion.isPromisedState(itemData2.getRestored()) && (activityList.contains(componentKey2) || (!activityList.contains(componentKey2) && appItem.replaceComponent(appItemCreator.getHoneySystemSource())))) {
                LogTagBuildersKt.info(appItemCreator, "create, promisedState but already installed - " + itemData2);
                IconState iconState = IconState.NONE;
                itemData2.setRestored(iconState.getState());
                appItem.setIconState(new MutableLiveData<>(iconState));
                appItemCreator.getHoneyDataSource().updateItem(itemData2);
            }
            int restored = itemData2.getRestored();
            if (restored == IconState.OMC_RESTORED.getState()) {
                if (itemData2.getIcon() == null || itemData2.getTitle() == null) {
                    OpenMarketCustomizationOperator.IconTitleValue iconInfo = appItemCreator.getOmcOperator().getIconInfo(componentKey2.getPackageName());
                    if (iconInfo == null) {
                        itemData2.setIcon(appItemCreator.getHoneySystemSource().getIconSource().getDefaultIcon());
                    } else {
                        itemData2.setIcon(iconInfo.getIcon());
                        itemData2.setTitle(iconInfo.getTitle());
                        appItemCreator.getHoneyDataSource().updateItem(itemData2);
                    }
                }
                appItemCreator.getOmcOperator().setOMCIconInfo(appItem, itemData2);
            } else if (restored == IconState.AUTOINSTALL.getState()) {
                if (itemData2.getIcon() == null || itemData2.getTitle() == null) {
                    PackageInstaller.SessionInfo sessionInfo = appItemCreator.getSessionInfo(itemData2.getComponent());
                    if (sessionInfo == null) {
                        itemData2.setIcon(appItemCreator.getHoneySystemSource().getIconSource().getDefaultIcon());
                    } else {
                        itemData2.setIcon(sessionInfo.getAppIcon());
                        itemData2.setTitle(sessionInfo.appLabel.toString());
                        appItemCreator.getHoneyDataSource().updateItem(itemData2);
                    }
                }
                appItemCreator.getAutoInstallsLayout().setPAIIconInfo(appItem, itemData2);
            } else if (restored == IconState.SMARTSWITCH_RESTORED.getState()) {
                appItemCreator.setSmartSwitchRestoredInfo(appItem, itemData2);
            } else {
                if (!(restored == IconState.SMARTSWITCH_DENYLIST_ICON_NONE_STORE.getState() || restored == IconState.SMARTSWITCH_DENYLIST_ICON_PLAY_STORE.getState()) && restored != IconState.SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE.getState()) {
                    z10 = false;
                }
                if (z10) {
                    if (itemData2.getIcon() == null || itemData2.getTitle() == null) {
                        DenyIconDataSource denyIconDataSource = appItemCreator.getDenyIconDataSource();
                        String strFlattenToShortString = componentKey2.getComponentName().flattenToShortString();
                        k.l(strFlattenToShortString, "componentKey.componentName.flattenToShortString()");
                        DenyIconData denyIconData = denyIconDataSource.getDenyIconData(strFlattenToShortString);
                        if (denyIconData == null) {
                            itemData2.setIcon(appItemCreator.getHoneySystemSource().getIconSource().getDefaultIcon());
                        } else {
                            itemData2.setIcon(denyIconData.getIcon());
                            itemData2.setTitle(denyIconData.getLabel());
                            appItemCreator.getHoneyDataSource().updateItem(itemData2);
                        }
                    }
                    appItemCreator.setDenyListIconInfo(appItem, itemData2);
                } else {
                    IconState iconState2 = IconState.SD_CARD_UNMOUNTED;
                    if (restored == iconState2.getState()) {
                        appItem.setIconState(new MutableLiveData<>(iconState2));
                    }
                }
            }
        }
        if (z9) {
            BuildersKt__Builders_commonKt.launch$default(appItemCreator.getScope(), appItemCreator.getDefaultDispatcher(), null, new AnonymousClass5(appItem, null), 2, null);
        }
        return appItem;
    }

    public final AutoInstallsLayout getAutoInstallsLayout() {
        AutoInstallsLayout autoInstallsLayout = this.autoInstallsLayout;
        if (autoInstallsLayout != null) {
            return autoInstallsLayout;
        }
        k.Z("autoInstallsLayout");
        throw null;
    }

    public final ContainerDataRetriever getContainerDataRetriever() {
        ContainerDataRetriever containerDataRetriever = this.containerDataRetriever;
        if (containerDataRetriever != null) {
            return containerDataRetriever;
        }
        k.Z("containerDataRetriever");
        throw null;
    }

    public final Context getContext() {
        Context context = this.context;
        if (context != null) {
            return context;
        }
        k.Z("context");
        throw null;
    }

    public final CoroutineDispatcher getDefaultDispatcher() {
        CoroutineDispatcher coroutineDispatcher = this.defaultDispatcher;
        if (coroutineDispatcher != null) {
            return coroutineDispatcher;
        }
        k.Z("defaultDispatcher");
        throw null;
    }

    public final DenyIconDataSource getDenyIconDataSource() {
        DenyIconDataSource denyIconDataSource = this.denyIconDataSource;
        if (denyIconDataSource != null) {
            return denyIconDataSource;
        }
        k.Z("denyIconDataSource");
        throw null;
    }

    public final HoneyDataSource getHoneyDataSource() {
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        if (honeyDataSource != null) {
            return honeyDataSource;
        }
        k.Z("honeyDataSource");
        throw null;
    }

    public final HoneySystemSource getHoneySystemSource() {
        HoneySystemSource honeySystemSource = this.honeySystemSource;
        if (honeySystemSource != null) {
            return honeySystemSource;
        }
        k.Z("honeySystemSource");
        throw null;
    }

    public final IconItemDataCreator getIconItemDataCreator() {
        IconItemDataCreator iconItemDataCreator = this.iconItemDataCreator;
        if (iconItemDataCreator != null) {
            return iconItemDataCreator;
        }
        k.Z("iconItemDataCreator");
        throw null;
    }

    public final InstallSessionHelper getInstallSessionHelper() {
        InstallSessionHelper installSessionHelper = this.installSessionHelper;
        if (installSessionHelper != null) {
            return installSessionHelper;
        }
        k.Z("installSessionHelper");
        throw null;
    }

    public final OpenMarketCustomizationOperator getOmcOperator() {
        OpenMarketCustomizationOperator openMarketCustomizationOperator = this.omcOperator;
        if (openMarketCustomizationOperator != null) {
            return openMarketCustomizationOperator;
        }
        k.Z("omcOperator");
        throw null;
    }

    public final CoroutineScope getScope() {
        CoroutineScope coroutineScope = this.scope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        k.Z("scope");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final ComponentKey getValidComponentKey(ItemData itemData, String str, List<ComponentKey> list, List<ComponentKey> list2, boolean z2, boolean z3) {
        k.m(itemData, "itemData");
        k.m(str, "logTag");
        k.m(list, "activeItems");
        k.m(list2, "hiddenItems");
        String component = itemData.getComponent();
        ComponentKey replacedComponent = null;
        if (component == null) {
            getHoneyDataSource().deleteItem(itemData, str.concat(" app has no component"));
            return null;
        }
        ComponentKey componentKey = new ComponentKey(component, itemData.getProfileId());
        if (list.contains(componentKey)) {
            if (itemData.getRestored() == IconState.SD_CARD_UNMOUNTED.getState() || itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
                LogTagBuildersKt.info(this, "[getValidComponentKey] item is activated : " + itemData);
                itemData.setRestored(IconState.NONE.getState());
            }
            return componentKey;
        }
        if (IconState.Companion.isPromisedState(itemData.getRestored())) {
            if (itemData.getRestored() == IconState.SMARTSWITCH_RESTORED.getState()) {
                if (BnrUtils.INSTANCE.needKeepDummyItem(getContext(), itemData.getComponent())) {
                    LogTagBuildersKt.info(this, "[getValidComponentKey] keep dummy item : " + itemData);
                    return componentKey;
                }
                if (getSessionInfo(itemData.getComponent()) == null) {
                    getHoneyDataSource().deleteItem(itemData, str.concat(" session info is null"));
                    return null;
                }
            }
            LogTagBuildersKt.info(this, "[getValidComponentKey] with " + itemData);
            return componentKey;
        }
        if (!z2 && !getHoneySystemSource().getPackageSource().isSafeMode()) {
            if (this.allowPackagesToNonMainActivity == null) {
                String[] stringArray = getContext().getResources().getStringArray(R.array.allow_pkg_to_non_main_activity);
                k.l(stringArray, "context.resources.getStr…ctivity\n                )");
                this.allowPackagesToNonMainActivity = j.m1(stringArray);
            }
            List<String> list3 = this.allowPackagesToNonMainActivity;
            if (list3 != null && list3.contains(EncryptionUtils.stringToHex(componentKey.getPackageName())) && getHoneySystemSource().getPackageSource().isComponentExist(componentKey)) {
                return componentKey;
            }
        }
        if (getHoneySystemSource().getPackageSource().isAppOnSdcard(componentKey)) {
            itemData.setRestored(IconState.SD_CARD_UNMOUNTED.getState());
            return componentKey;
        }
        if (getHoneySystemSource().getPackageSource().isSafeMode()) {
            componentKey.setSuspended(true);
            return componentKey;
        }
        if (!list2.contains(componentKey)) {
            replacedComponent = getReplacedComponent(componentKey.getPackageName(), componentKey.getUser(), list);
            if (replacedComponent != null) {
                itemData.setComponent(replacedComponent.getComponentName().flattenToShortString());
                getHoneyDataSource().updateItem(itemData);
                String component2 = itemData.getComponent();
                StringBuilder sbM = i4.e.m("replace component in ", str, " : ", component, " -> ");
                sbM.append(component2);
                LogTagBuildersKt.infoToFile$default(this, getContext(), getScope(), sbM.toString(), null, 8, null);
            } else if (z3) {
                getHoneyDataSource().deleteItem(itemData, str.concat(" item is not active"));
            }
        }
        return replacedComponent;
    }

    public final void setAutoInstallsLayout(AutoInstallsLayout autoInstallsLayout) {
        k.m(autoInstallsLayout, "<set-?>");
        this.autoInstallsLayout = autoInstallsLayout;
    }

    public final void setContainerDataRetriever(ContainerDataRetriever containerDataRetriever) {
        k.m(containerDataRetriever, "<set-?>");
        this.containerDataRetriever = containerDataRetriever;
    }

    public final void setContext(Context context) {
        k.m(context, "<set-?>");
        this.context = context;
    }

    public final void setDefaultDispatcher(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "<set-?>");
        this.defaultDispatcher = coroutineDispatcher;
    }

    public final void setDenyIconDataSource(DenyIconDataSource denyIconDataSource) {
        k.m(denyIconDataSource, "<set-?>");
        this.denyIconDataSource = denyIconDataSource;
    }

    public final void setHoneyDataSource(HoneyDataSource honeyDataSource) {
        k.m(honeyDataSource, "<set-?>");
        this.honeyDataSource = honeyDataSource;
    }

    public final void setHoneySystemSource(HoneySystemSource honeySystemSource) {
        k.m(honeySystemSource, "<set-?>");
        this.honeySystemSource = honeySystemSource;
    }

    public final void setIconItemDataCreator(IconItemDataCreator iconItemDataCreator) {
        k.m(iconItemDataCreator, "<set-?>");
        this.iconItemDataCreator = iconItemDataCreator;
    }

    public final void setInstallSessionHelper(InstallSessionHelper installSessionHelper) {
        k.m(installSessionHelper, "<set-?>");
        this.installSessionHelper = installSessionHelper;
    }

    public final void setOmcOperator(OpenMarketCustomizationOperator openMarketCustomizationOperator) {
        k.m(openMarketCustomizationOperator, "<set-?>");
        this.omcOperator = openMarketCustomizationOperator;
    }

    public final void setScope(CoroutineScope coroutineScope) {
        k.m(coroutineScope, "<set-?>");
        this.scope = coroutineScope;
    }

    public final void updateSessionInfo() {
        this.installSessionMap = getInstallSessionHelper().getActiveSessions();
    }
}
