package com.honeyspace.ui.common.minusonepage;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.LauncherApps;
import android.content.pm.PackageManager;
import android.os.Process;
import android.os.UserHandle;
import android.text.TextUtils;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.entity.PackageOperation;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.util.PackageUtils;
import com.samsung.android.feature.SemFloatingFeature;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;
import nm.j;
import u4.o0;
import uh.a;
import um.c;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class MinusOnePageUtils implements LogTag {
    private static final String ACTION_INTENT_ACTIVE_MINUS_ONE_PAGE = "com.sec.android.intent.action.ACTIVE_ZERO_PAGE";
    public static final String DISCOVER_PACKAGE_NAME = "com.google.android.googlequicksearchbox";
    private static final String EXTRA_INTENT_ACTIVE_MINUS_ONE_PAGE = "active";
    public static final String METADATA_MINUS_ONE_PAGE = "com.samsung.launcher.zeropage.metadata";
    public static final String MINUS_ONE_PAGE_CHANGED_APP_PREF_KEY = "minus_one_page_changed_app";
    public static final String SHARED_PREFERENCES_KEY = "com.sec.android.app.launcher.prefs";
    private final MutableStateFlow<List<ResourceData>> _resourceData;
    private final CommonSettingsDataSource commonSettingsDataSource;
    private final Context context;
    private final MinusOnePageAppDataParser dataParser;
    private boolean minusOnePageEnabled;
    private final StateFlow<List<ResourceData>> resourceData;
    private final CoroutineScope scope;
    private final d settingsDataSource$delegate;
    private boolean spagePackageRemoved;
    private final List<ComponentName> supportComponents;
    private final String tag;
    public static final Companion Companion = new Companion(null);
    public static final String BIXBYHOME_PACKAGE_NAME = "com.samsung.android.app.spage";
    private static final String BIXBYHOME_CLASS_NAME = "com.samsung.android.app.spage.main.MainActivity";
    private static final String DISCOVER_CLASS_NAME = "com.google.android.googlequicksearchbox.SearchActivity";
    private static final List<ComponentName> MINUS_ONE_PAGE_APP_LIST = j.m1(new ComponentName[]{new ComponentName(BIXBYHOME_PACKAGE_NAME, BIXBYHOME_CLASS_NAME), new ComponentName("com.google.android.googlequicksearchbox", DISCOVER_CLASS_NAME)});

    /* JADX INFO: renamed from: com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$1", f = "MinusOnePageUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ boolean Z$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = MinusOnePageUtils.this.new AnonymousClass1(continuation);
            anonymousClass1.Z$0 = ((Boolean) obj).booleanValue();
            return anonymousClass1;
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            return invoke(((Boolean) obj).booleanValue(), (Continuation<? super n>) obj2);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            boolean z2 = this.Z$0;
            if (!MinusOnePageUtils.Companion.isGuest()) {
                MinusOnePageUtils.this.setMinusOnePageEnabled(z2);
            }
            return n.f17980a;
        }

        public final Object invoke(boolean z2, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(Boolean.valueOf(z2), continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$2", f = "MinusOnePageUtils.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = MinusOnePageUtils.this.new AnonymousClass2(continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // um.e
        public final Object invoke(PackageOperation packageOperation, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(packageOperation, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object next;
            Object next2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            PackageOperation packageOperation = (PackageOperation) this.L$0;
            UserHandle user = packageOperation.getUser();
            Object obj2 = null;
            Integer numBoxInt = user != null ? Boxing.boxInt(user.semGetIdentifier()) : null;
            if (packageOperation instanceof PackageOperation.Added) {
                List<ComponentName> minus_one_page_app_list = MinusOnePageUtils.Companion.getMINUS_ONE_PAGE_APP_LIST();
                MinusOnePageUtils minusOnePageUtils = MinusOnePageUtils.this;
                for (Object obj3 : minus_one_page_app_list) {
                    if (minusOnePageUtils.isMinusOnePagePackageChange((ComponentName) obj3, ((PackageOperation.Added) packageOperation).getPackageName(), numBoxInt)) {
                        obj2 = obj3;
                        break;
                    }
                }
                ComponentName componentName = (ComponentName) obj2;
                if (componentName != null) {
                    MinusOnePageUtils.this.addResourceData(componentName);
                }
            } else if (packageOperation instanceof PackageOperation.Removed) {
                List<ComponentName> minus_one_page_app_list2 = MinusOnePageUtils.Companion.getMINUS_ONE_PAGE_APP_LIST();
                MinusOnePageUtils minusOnePageUtils2 = MinusOnePageUtils.this;
                for (Object obj4 : minus_one_page_app_list2) {
                    if (minusOnePageUtils2.isMinusOnePagePackageChange((ComponentName) obj4, ((PackageOperation.Removed) packageOperation).getPackageName(), numBoxInt)) {
                        obj2 = obj4;
                        break;
                    }
                }
                ComponentName componentName2 = (ComponentName) obj2;
                if (componentName2 != null) {
                    MinusOnePageUtils minusOnePageUtils3 = MinusOnePageUtils.this;
                    if (Rune.Companion.getSUPPORT_CHINA_MODEL() && k.d(componentName2, new ComponentName(MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME, MinusOnePageUtils.BIXBYHOME_CLASS_NAME))) {
                        minusOnePageUtils3.spagePackageRemoved = true;
                    }
                    minusOnePageUtils3.removeResourceData(componentName2);
                    minusOnePageUtils3.onMinusOnePackageUpdated(((PackageOperation.Removed) packageOperation).getPackageName());
                }
            } else if (packageOperation instanceof PackageOperation.Changed) {
                if (Rune.Companion.getSUPPORT_CHINA_MODEL()) {
                    List<ComponentName> minus_one_page_app_list3 = MinusOnePageUtils.Companion.getMINUS_ONE_PAGE_APP_LIST();
                    MinusOnePageUtils minusOnePageUtils4 = MinusOnePageUtils.this;
                    Iterator<T> it = minus_one_page_app_list3.iterator();
                    do {
                        if (!it.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it.next();
                    } while (!minusOnePageUtils4.isMinusOnePagePackageChange((ComponentName) next2, ((PackageOperation.Changed) packageOperation).getPackageName(), numBoxInt));
                    ComponentName componentName3 = (ComponentName) next2;
                    if (componentName3 != null) {
                        MinusOnePageUtils minusOnePageUtils5 = MinusOnePageUtils.this;
                        for (Object obj5 : (Iterable) minusOnePageUtils5._resourceData.getValue()) {
                            if (k.d(((ResourceData) obj5).getComponentName().getPackageName(), ((PackageOperation.Changed) packageOperation).getPackageName())) {
                                obj2 = obj5;
                                break;
                            }
                        }
                        if (((ResourceData) obj2) == null) {
                            minusOnePageUtils5.addResourceData(componentName3);
                        }
                    }
                }
                MinusOnePageUtils.this.onMinusOnePackageUpdated(((PackageOperation.Changed) packageOperation).getPackageName());
            } else if (packageOperation instanceof PackageOperation.Suspended) {
                String[] packageNames = ((PackageOperation.Suspended) packageOperation).getPackageNames();
                MinusOnePageUtils minusOnePageUtils6 = MinusOnePageUtils.this;
                for (String str : packageNames) {
                    Iterator<T> it2 = MinusOnePageUtils.Companion.getMINUS_ONE_PAGE_APP_LIST().iterator();
                    do {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                    } while (!minusOnePageUtils6.isMinusOnePagePackageChange((ComponentName) next, str, numBoxInt));
                    ComponentName componentName4 = (ComponentName) next;
                    if (componentName4 != null) {
                        minusOnePageUtils6.removeResourceData(componentName4);
                        minusOnePageUtils6.onMinusOnePackageUpdated(str);
                    }
                }
            }
            return n.f17980a;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        private final ComponentName getSelectedMinusOnePageApp(Context context) {
            String value = getSelectedMinusOnePageApp$lambda$2(k.G(new MinusOnePageUtils$Companion$getSelectedMinusOnePageApp$settingsDataSource$2(context))).getMediaPageContents().getValue();
            for (ComponentName componentName : getMINUS_ONE_PAGE_APP_LIST()) {
                if (k.d(componentName.getPackageName(), value)) {
                    return componentName;
                }
            }
            return null;
        }

        private static final CommonSettingsDataSource getSelectedMinusOnePageApp$lambda$2(d dVar) {
            return (CommonSettingsDataSource) dVar.getValue();
        }

        public final List<ComponentName> getMINUS_ONE_PAGE_APP_LIST() {
            return MinusOnePageUtils.MINUS_ONE_PAGE_APP_LIST;
        }

        public final String getMinusOneAppTitle(Context context) throws PackageManager.NameNotFoundException {
            String string;
            k.m(context, "context");
            PackageManager packageManager = context.getPackageManager();
            ComponentName selectedMinusOnePageApp = getSelectedMinusOnePageApp(context);
            ApplicationInfo applicationInfo = null;
            if (selectedMinusOnePageApp != null) {
                try {
                    if (k.d(selectedMinusOnePageApp.getPackageName(), "com.google.android.googlequicksearchbox")) {
                        String string2 = context.getString(R.string.google_discover);
                        k.l(string2, "context.getString(R.string.google_discover)");
                        return string2;
                    }
                    applicationInfo = packageManager.getApplicationInfo(selectedMinusOnePageApp.getPackageName(), 0);
                } catch (PackageManager.NameNotFoundException unused) {
                }
            }
            return (applicationInfo == null || (string = packageManager.getApplicationLabel(applicationInfo).toString()) == null) ? "" : string;
        }

        public final boolean isGuest() {
            return UserHandle.semGetCallingUserId() != 0;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$saveToPreference$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.minusonepage.MinusOnePageUtils$saveToPreference$1", f = "MinusOnePageUtils.kt", i = {}, l = {221, 225}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02711 extends SuspendLambda implements e {
        final /* synthetic */ String $key;
        final /* synthetic */ Object $value;
        int label;
        final /* synthetic */ MinusOnePageUtils this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02711(Object obj, MinusOnePageUtils minusOnePageUtils, String str, Continuation<? super C02711> continuation) {
            super(2, continuation);
            this.$value = obj;
            this.this$0 = minusOnePageUtils;
            this.$key = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return new C02711(this.$value, this.this$0, this.$key, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                Object obj2 = this.$value;
                if (obj2 instanceof Boolean) {
                    CommonSettingsDataSource commonSettingsDataSource = this.this$0.commonSettingsDataSource;
                    String str = this.$key;
                    boolean zBooleanValue = ((Boolean) this.$value).booleanValue();
                    this.label = 1;
                    if (commonSettingsDataSource.save(str, zBooleanValue, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else if (obj2 instanceof String) {
                    CommonSettingsDataSource commonSettingsDataSource2 = this.this$0.commonSettingsDataSource;
                    String str2 = this.$key;
                    String str3 = (String) this.$value;
                    this.label = 2;
                    if (commonSettingsDataSource2.save(str2, str3, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    LogTagBuildersKt.errorInfo(this.this$0, "invalid value type : " + obj2);
                }
            } else {
                if (i6 != 1 && i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02711) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public MinusOnePageUtils(@ApplicationContext Context context, CoroutineScope coroutineScope, MinusOnePageAppDataParser minusOnePageAppDataParser, CommonSettingsDataSource commonSettingsDataSource, HoneySystemSource honeySystemSource) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        k.m(minusOnePageAppDataParser, "dataParser");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(honeySystemSource, "honeySystemSource");
        this.context = context;
        this.scope = coroutineScope;
        this.dataParser = minusOnePageAppDataParser;
        this.commonSettingsDataSource = commonSettingsDataSource;
        this.tag = "MinusOnePageUtils";
        this.supportComponents = new ArrayList();
        MutableStateFlow<List<ResourceData>> MutableStateFlow = StateFlowKt.MutableStateFlow(new ArrayList());
        this._resourceData = MutableStateFlow;
        this.resourceData = FlowKt.asStateFlow(MutableStateFlow);
        this.minusOnePageEnabled = true;
        this.settingsDataSource$delegate = k.G(new MinusOnePageUtils$settingsDataSource$2(this));
        FlowKt.launchIn(FlowKt.onEach(getSettingsDataSource().getMediaPage(), new AnonymousClass1(null)), coroutineScope);
        minusOnePageAppDataParser.setFileName("zero_preview.png");
        updateMetadata();
        FlowKt.launchIn(FlowKt.onEach(honeySystemSource.getPackageSource().getPackageUpdateEvent(), new AnonymousClass2(null)), coroutineScope);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addResourceData(ComponentName componentName) {
        String packageName = componentName.getPackageName();
        k.l(packageName, "componentName.packageName");
        if (isUsingAppMetadata(packageName)) {
            setResourceDataFromMetaData(componentName);
        } else {
            setResourceData(componentName);
        }
    }

    private final CommonSettingsDataSource getSettingsDataSource() {
        return (CommonSettingsDataSource) this.settingsDataSource$delegate.getValue();
    }

    private final void getSupportedAppComponents() {
        String string = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES", "");
        k.l(string, "getInstance()\n          …_PAGE_PACKAGE_NAMES\", \"\")");
        if (!TextUtils.isEmpty(string)) {
            getSupportedComponents(string);
        } else if (Rune.Companion.getSUPPORT_CHINA_MODEL() && PackageUtils.INSTANCE.isPackageExist(this.context, BIXBYHOME_PACKAGE_NAME)) {
            this.supportComponents.add(new ComponentName(BIXBYHOME_PACKAGE_NAME, BIXBYHOME_CLASS_NAME));
        }
    }

    private final void getSupportedComponents(String str) {
        boolean zD;
        for (String str2 : (String[]) dn.n.D0(str, new String[]{","}).toArray(new String[0])) {
            List<ComponentName> list = MINUS_ONE_PAGE_APP_LIST;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                ComponentName componentName = (ComponentName) obj;
                PackageUtils packageUtils = PackageUtils.INSTANCE;
                Context context = this.context;
                String packageName = componentName.getPackageName();
                k.l(packageName, "it.packageName");
                if (packageUtils.isPackageExist(context, packageName)) {
                    zD = k.d(componentName.getPackageName(), str2);
                } else {
                    LogTagBuildersKt.info(this, componentName + " package not installed");
                    zD = false;
                }
                if (zD) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.supportComponents.add((ComponentName) it.next());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isMinusOnePagePackageChange(ComponentName componentName, String str, Integer num) {
        if (k.d(componentName.getPackageName(), str)) {
            int iSemGetCallingUserId = UserHandle.semGetCallingUserId();
            if (num != null && num.intValue() == iSemGetCallingUserId) {
                return true;
            }
        }
        return false;
    }

    private final boolean isSelectedAppDisabled(String str) {
        return k.d(str, getSettingsDataSource().getMediaPageContents().getValue()) && !((LauncherApps) this.context.getSystemService(LauncherApps.class)).isPackageEnabled(str, Process.myUserHandle());
    }

    private final boolean isUsingAppMetadata(String str) {
        return !k.d("com.google.android.googlequicksearchbox", str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void onMinusOnePackageUpdated(String str) {
        if (isSelectedAppDisabled(str)) {
            setMinusOnePageActiveState(this.context, false);
            selectNextApp(str);
        } else if (Rune.Companion.getSUPPORT_CHINA_MODEL() && this.spagePackageRemoved) {
            this.minusOnePageEnabled = true;
            this.spagePackageRemoved = false;
            setMinusOnePageActiveState(this.context, true);
        }
        updateMetadata();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void removeResourceData(ComponentName componentName) {
        List<ResourceData> value;
        ArrayList arrayList;
        MutableStateFlow<List<ResourceData>> mutableStateFlow = this._resourceData;
        do {
            value = mutableStateFlow.getValue();
            arrayList = new ArrayList();
            arrayList.addAll(this._resourceData.getValue());
            arrayList.removeIf(new o0(28, new MinusOnePageUtils$removeResourceData$1$1$1(componentName)));
        } while (!mutableStateFlow.compareAndSet(value, arrayList));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean removeResourceData$lambda$9$lambda$8$lambda$7(c cVar, Object obj) {
        k.m(cVar, "$tmp0");
        return ((Boolean) cVar.invoke(obj)).booleanValue();
    }

    private final Job saveToPreference(String str, Object obj) {
        return BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02711(obj, this, str, null), 3, null);
    }

    private final void selectNextApp(String str) {
        int size = this.resourceData.getValue().size();
        for (int i6 = 0; i6 < size; i6++) {
            if (k.d(str, this.resourceData.getValue().get(i6).getComponentName().getPackageName())) {
                String packageName = this.resourceData.getValue().get((i6 + 1) % size).getComponentName().getPackageName();
                k.l(packageName, "resourceData.value[(inde…componentName.packageName");
                saveToPreference(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE, packageName);
                return;
            }
        }
    }

    private final void setMinusOnePageActiveState(Context context, boolean z2) {
        LogTagBuildersKt.info(this, "setMinusOnePageActiveState from " + this.minusOnePageEnabled + " to " + z2);
        if (this.minusOnePageEnabled) {
            Intent intent = new Intent(ACTION_INTENT_ACTIVE_MINUS_ONE_PAGE);
            intent.addFlags(32);
            intent.putExtra(EXTRA_INTENT_ACTIVE_MINUS_ONE_PAGE, z2);
            context.sendBroadcast(intent);
            saveToPreference(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, Boolean.valueOf(z2));
            this.minusOnePageEnabled = z2;
        }
    }

    private final void setResourceData(ComponentName componentName) {
        String string = this.context.getResources().getString(R.string.google_discover);
        k.l(string, "context.resources.getStr…R.string.google_discover)");
        addResourceData(new ResourceData(componentName, string, "", R.drawable.discover_preview, false));
    }

    private final void setResourceDataFromMetaData(ComponentName componentName) {
        this.dataParser.parseDataFromAppMetadata(componentName, true);
        addResourceData(new ResourceData(componentName, this.dataParser.getAppName(), this.dataParser.getAppPrevResFilePath(), this.dataParser.getAppPrevResId(), false));
    }

    public final boolean getMinusOnePageEnabled() {
        return this.minusOnePageEnabled;
    }

    public final StateFlow<List<ResourceData>> getResourceData() {
        return this.resourceData;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void setMinusOnePageEnabled(boolean z2) {
        this.minusOnePageEnabled = z2;
    }

    public final boolean supportMinusOnePage() {
        return !Companion.isGuest() && (!Rune.Companion.getSUPPORT_CHINA_MODEL() || (this.supportComponents.isEmpty() ^ true));
    }

    public final boolean supportSearchLauncherService() {
        String string = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES");
        k.l(string, "getInstance().getString(…_PACKAGE_NAMES\"\n        )");
        return dn.n.h0(string, "com.google.android.googlequicksearchbox", false);
    }

    public final void updateMetadata() {
        this.supportComponents.clear();
        getSupportedAppComponents();
        this._resourceData.getValue().clear();
        Iterator<T> it = this.supportComponents.iterator();
        while (it.hasNext()) {
            addResourceData((ComponentName) it.next());
        }
    }

    private final void addResourceData(ResourceData resourceData) {
        List<ResourceData> value;
        ArrayList arrayList;
        MutableStateFlow<List<ResourceData>> mutableStateFlow = this._resourceData;
        do {
            value = mutableStateFlow.getValue();
            arrayList = new ArrayList();
            arrayList.addAll(this._resourceData.getValue());
            arrayList.add(resourceData);
        } while (!mutableStateFlow.compareAndSet(value, arrayList));
    }
}
