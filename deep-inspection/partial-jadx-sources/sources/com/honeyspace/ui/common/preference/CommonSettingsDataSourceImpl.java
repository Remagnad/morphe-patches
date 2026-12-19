package com.honeyspace.ui.common.preference;

import android.content.Context;
import bn.o;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.BadgeType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import dagger.hilt.android.qualifiers.ApplicationContext;
import g1.h;
import gi.k;
import j1.d;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.t;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.n;
import uh.a;
import um.e;
import xm.c;
import xn.s;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class CommonSettingsDataSourceImpl implements CommonSettingsDataSource, LogTag {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final d ADD_ICON_TO_HOME;
    private static final d APP_ICON_BADGES;
    private static final d COVER_MAIN_SYNC;
    private static final d COVER_MAIN_SYNC_TIME;
    public static final Companion Companion;
    private static final String FILE_NAME = "com.sec.android.app.launcher.common.prefs";
    private static final String LEGACY_FILE_NAME = "com.sec.android.app.launcher.prefs";
    private static final String LEGACY_HISTORY_TRACER_NAME = "com.sec.android.app.launcher.prefs.HistoryTracker";
    private static final String LEGACY_KEY_ADD_ICON_TO_HOME = "pref_add_icon_to_home";
    private static final String LEGACY_KEY_APP_ICON_BADGES = "pref_app_icon_badges";
    private static final String LEGACY_KEY_COVER_MAIN_SYNC = "pref_cover_main_sync";
    private static final String LEGACY_KEY_LOCK_SCREEN_LAYOUT = "pref_lock_screen_layout";
    private static final String LEGACY_KEY_NOTIFICATION_PANEL = "pref_notification_panel_setting";
    private static final String LEGACY_KEY_QUICK_ACCESS_FINDER = "pref_quick_access_finder_setting";
    private static final String LEGACY_MEDIA_PAGE_ENABLED = "com.sec.android.app.launcher.zeropage.state.prefs";
    private static final String LEGACY_MINUS_ONE_PAGE_APP = "minus_one_page_app";
    private static final String LEGACY_MINUS_ONE_PAGE_CHANGED_APP = "minus_one_page_changed_app";
    private static final d LOCK_SCREEN_LAYOUT;
    private static final d MEDIA_PAGE;
    private static final d MEDIA_PAGE_PACKAGE;
    private static final d NOTIFICATION_PANEL_SETTING;
    private static final d QUICK_ACCESS_FINDER;
    private final MutableStateFlow<Boolean> _addNewAppAutomatic;
    private final MutableStateFlow<BadgeType> _badgeType;
    private final MutableStateFlow<Boolean> _coverMainSync;
    private final MutableStateFlow<String> _coverMainSyncTime;
    private final MutableStateFlow<Boolean> _mediaPage;
    private final MutableStateFlow<String> _mediaPageContents;
    private final MutableStateFlow<Boolean> _quickAccessFinder;
    private final MutableStateFlow<Boolean> _showNotificationPanel;
    private final MutableStateFlow<Boolean> _workspaceLock;
    private final StateFlow<Boolean> addNewAppAutomatic;
    private final StateFlow<BadgeType> badgeType;
    private final Context context;
    private final StateFlow<Boolean> coverMainSync;
    private final StateFlow<String> coverMainSyncTime;
    private final c dataStore$delegate;
    private final StateFlow<Boolean> mediaPage;
    private final StateFlow<String> mediaPageContents;
    private final StateFlow<Boolean> quickAccessFinder;
    private final CoroutineScope scope;
    private final StateFlow<Boolean> showNotificationPanel;
    private final String tag;
    private final StateFlow<Boolean> workspaceLock;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$default$1", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {99}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        final /* synthetic */ R $default;
        final /* synthetic */ d $this_default;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(R r10, d dVar, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$default = r10;
            this.$this_default = dVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return CommonSettingsDataSourceImpl.this.new AnonymousClass1(this.$default, this.$this_default, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 != 0) {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
                k.Y();
                throw null;
            }
            a.l0(obj);
            CommonSettingsDataSourceImpl commonSettingsDataSourceImpl = CommonSettingsDataSourceImpl.this;
            commonSettingsDataSourceImpl.getDataStore(commonSettingsDataSourceImpl.getContext()).getData();
            k.Y();
            throw null;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super R> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$migrate$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl", f = "CommonSettingsDataSourceImpl.kt", i = {0, 0, 0, 0, 1, 1, 1, 1}, l = {136, 149}, m = "migrate", n = {"this", "$this$migrate_u24lambda_u243", "editor", "legacy", "this", "$this$migrate_u24lambda_u243", "editor", "legacy"}, s = {"L$0", "L$1", "L$2", "L$4", "L$0", "L$1", "L$2", "L$4"})
    public static final class C02991 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        int label;
        /* synthetic */ Object result;

        public C02991(Continuation<? super C02991> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonSettingsDataSourceImpl.this.migrate(this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$save$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$save$2", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        final /* synthetic */ String $key;
        final /* synthetic */ boolean $value;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(String str, boolean z2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$key = str;
            this.$value = z2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass2 anonymousClass2 = CommonSettingsDataSourceImpl.this.new AnonymousClass2(this.$key, this.$value, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // um.e
        public final Object invoke(j1.a aVar, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(aVar, continuation)).invokeSuspend(n.f17980a);
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:69:0x0193  */
        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        /* JADX WARN: Instruction removed from duplicated block: B:69:0x0193, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableStateFlow mutableStateFlow;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            j1.a aVar = (j1.a) this.L$0;
            LogTagBuildersKt.info(CommonSettingsDataSourceImpl.this, "[save] preference " + this.$key + ", " + this.$value);
            String str = this.$key;
            switch (str.hashCode()) {
                case -1972193699:
                    if (str.equals("pref_notification_panel_setting")) {
                        CommonSettingsDataSourceImpl.this._showNotificationPanel.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
                case -1017542171:
                    if (str.equals("pref_lock_screen_layout")) {
                        CommonSettingsDataSourceImpl.this._workspaceLock.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
                case -913076604:
                    if (str.equals("pref_quick_access_finder_setting")) {
                        CommonSettingsDataSourceImpl.this._quickAccessFinder.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
                case -508747587:
                    if (str.equals("pref_cover_main_sync") && (mutableStateFlow = CommonSettingsDataSourceImpl.this._coverMainSync) != null) {
                        mutableStateFlow.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
                case 48330711:
                    if (str.equals("pref_add_icon_to_home")) {
                        CommonSettingsDataSourceImpl.this._addNewAppAutomatic.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
                case 692605052:
                    if (str.equals("pref_app_icon_badges")) {
                        CommonSettingsDataSourceImpl.this._badgeType.setValue(CommonSettingsDataSourceImpl.this.toBadgeType(this.$value));
                    }
                    break;
                case 1151219112:
                    if (str.equals(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE)) {
                        CommonSettingsDataSourceImpl.this._mediaPage.setValue(Boxing.boxBoolean(this.$value));
                    }
                    break;
            }
            switch (this.$key) {
                case "pref_notification_panel_setting":
                    aVar.d(CommonSettingsDataSourceImpl.NOTIFICATION_PANEL_SETTING, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_lock_screen_layout":
                    aVar.d(CommonSettingsDataSourceImpl.LOCK_SCREEN_LAYOUT, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_quick_access_finder_setting":
                    aVar.d(CommonSettingsDataSourceImpl.QUICK_ACCESS_FINDER, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_cover_main_sync":
                    aVar.d(CommonSettingsDataSourceImpl.COVER_MAIN_SYNC, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_add_icon_to_home":
                    aVar.d(CommonSettingsDataSourceImpl.ADD_ICON_TO_HOME, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_app_icon_badges":
                    aVar.d(CommonSettingsDataSourceImpl.APP_ICON_BADGES, Boxing.boxBoolean(this.$value));
                    break;
                case "pref_media_page_enabled":
                    aVar.d(CommonSettingsDataSourceImpl.MEDIA_PAGE, Boxing.boxBoolean(this.$value));
                    break;
                default:
                    LogTagBuildersKt.info(CommonSettingsDataSourceImpl.this, "[save boolean value] not support key : " + this.$key);
                    break;
            }
            return n.f17980a;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$save$4, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl$save$4", f = "CommonSettingsDataSourceImpl.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass4 extends SuspendLambda implements e {
        final /* synthetic */ String $key;
        final /* synthetic */ String $value;
        /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ CommonSettingsDataSourceImpl this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass4(String str, CommonSettingsDataSourceImpl commonSettingsDataSourceImpl, String str2, Continuation<? super AnonymousClass4> continuation) {
            super(2, continuation);
            this.$key = str;
            this.this$0 = commonSettingsDataSourceImpl;
            this.$value = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass4 anonymousClass4 = new AnonymousClass4(this.$key, this.this$0, this.$value, continuation);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // um.e
        public final Object invoke(j1.a aVar, Continuation<? super n> continuation) {
            return ((AnonymousClass4) create(aVar, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MutableStateFlow mutableStateFlow;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            j1.a aVar = (j1.a) this.L$0;
            String str = this.$key;
            if (k.d(str, CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE)) {
                this.this$0._mediaPageContents.setValue(this.$value);
            } else if (k.d(str, CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC_TIME) && (mutableStateFlow = this.this$0._coverMainSyncTime) != null) {
                mutableStateFlow.setValue(this.$value);
            }
            String str2 = this.$key;
            if (k.d(str2, CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE)) {
                aVar.d(CommonSettingsDataSourceImpl.MEDIA_PAGE_PACKAGE, this.$value);
            } else if (k.d(str2, CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC_TIME)) {
                aVar.d(CommonSettingsDataSourceImpl.COVER_MAIN_SYNC_TIME, this.$value);
            } else {
                LogTagBuildersKt.info(this.this$0, "[save string value] not support key : " + this.$key);
            }
            return n.f17980a;
        }
    }

    static {
        t tVar = new t(CommonSettingsDataSourceImpl.class);
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{tVar};
        Companion = new Companion(null);
        MEDIA_PAGE = tm.a.b(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE);
        MEDIA_PAGE_PACKAGE = new d(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE_PACKAGE);
        LOCK_SCREEN_LAYOUT = tm.a.b("pref_lock_screen_layout");
        ADD_ICON_TO_HOME = tm.a.b("pref_add_icon_to_home");
        NOTIFICATION_PANEL_SETTING = tm.a.b("pref_notification_panel_setting");
        QUICK_ACCESS_FINDER = tm.a.b("pref_quick_access_finder_setting");
        APP_ICON_BADGES = tm.a.b("pref_app_icon_badges");
        COVER_MAIN_SYNC = tm.a.b("pref_cover_main_sync");
        COVER_MAIN_SYNC_TIME = new d(CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC_TIME);
    }

    @Inject
    public CommonSettingsDataSourceImpl(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        k.m(context, "context");
        k.m(coroutineScope, "scope");
        this.context = context;
        this.scope = coroutineScope;
        this.tag = "CommonSettingsDataSourceImpl";
        this.dataStore$delegate = zn.a.S(FILE_NAME);
        d dVar = MEDIA_PAGE;
        Boolean bool = Boolean.TRUE;
        MutableStateFlow<Boolean> MutableStateFlow = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$1(this, bool, dVar, null), 1, null));
        this._mediaPage = MutableStateFlow;
        this.mediaPage = FlowKt.asStateFlow(MutableStateFlow);
        MutableStateFlow<String> MutableStateFlow2 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$2(this, getMediaPageName(), MEDIA_PAGE_PACKAGE, null), 1, null));
        this._mediaPageContents = MutableStateFlow2;
        this.mediaPageContents = FlowKt.asStateFlow(MutableStateFlow2);
        d dVar2 = LOCK_SCREEN_LAYOUT;
        Boolean bool2 = Boolean.FALSE;
        MutableStateFlow<Boolean> MutableStateFlow3 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$3(this, bool2, dVar2, null), 1, null));
        this._workspaceLock = MutableStateFlow3;
        this.workspaceLock = FlowKt.asStateFlow(MutableStateFlow3);
        MutableStateFlow<Boolean> MutableStateFlow4 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$4(this, Boolean.valueOf(getAddIconDefaultValue()), ADD_ICON_TO_HOME, null), 1, null));
        this._addNewAppAutomatic = MutableStateFlow4;
        this.addNewAppAutomatic = FlowKt.asStateFlow(MutableStateFlow4);
        MutableStateFlow<Boolean> MutableStateFlow5 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$5(this, bool, NOTIFICATION_PANEL_SETTING, null), 1, null));
        this._showNotificationPanel = MutableStateFlow5;
        this.showNotificationPanel = FlowKt.asStateFlow(MutableStateFlow5);
        MutableStateFlow<Boolean> MutableStateFlow6 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlow$6(this, bool, QUICK_ACCESS_FINDER, null), 1, null));
        this._quickAccessFinder = MutableStateFlow6;
        this.quickAccessFinder = FlowKt.asStateFlow(MutableStateFlow6);
        MutableStateFlow<BadgeType> MutableStateFlow7 = StateFlowKt.MutableStateFlow(toBadgeType(((Boolean) BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$default$1(this, bool, APP_ICON_BADGES, null), 1, null)).booleanValue()));
        this._badgeType = MutableStateFlow7;
        this.badgeType = FlowKt.asStateFlow(MutableStateFlow7);
        d dVar3 = COVER_MAIN_SYNC;
        Rune.Companion companion = Rune.Companion;
        MutableStateFlow<Boolean> MutableStateFlow8 = !companion.getSUPPORT_FOLDABLE_COVER_HOME() ? null : StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1(this, bool2, dVar3, null), 1, null));
        this._coverMainSync = MutableStateFlow8;
        this.coverMainSync = MutableStateFlow8 != null ? FlowKt.asStateFlow(MutableStateFlow8) : null;
        MutableStateFlow<String> MutableStateFlow9 = !companion.getSUPPORT_FOLDABLE_COVER_HOME() ? null : StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$2(this, "", COVER_MAIN_SYNC_TIME, null), 1, null));
        this._coverMainSyncTime = MutableStateFlow9;
        this.coverMainSyncTime = MutableStateFlow9 != null ? FlowKt.asStateFlow(MutableStateFlow9) : null;
    }

    private final <T> MutableStateFlow<T> createFlow(d dVar, T t10) {
        k.Y();
        throw null;
    }

    private final <T> MutableStateFlow<T> createFlowForCover(d dVar, T t10) {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return null;
        }
        k.Y();
        throw null;
    }

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final <T, R> R m168default(d dVar, R r10) {
        k.Y();
        throw null;
    }

    private final boolean getAddIconDefaultValue() {
        return Rune.Companion.getENABLE_ADD_TO_HOME_APPS();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final h getDataStore(Context context) {
        return (h) this.dataStore$delegate.getValue(context, $$delegatedProperties[0]);
    }

    private final String getMediaPageName() {
        return Rune.Companion.getSUPPORT_CHINA_MODEL() ? MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME : "com.google.android.googlequicksearchbox";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final BadgeType toBadgeType(boolean z2) {
        return z2 ? BadgeType.NUMBER : BadgeType.NONE;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public boolean get(String str) {
        k.m(str, "key");
        switch (str.hashCode()) {
            case -1972193699:
                if (str.equals("pref_notification_panel_setting")) {
                    return getShowNotificationPanel().getValue().booleanValue();
                }
                break;
            case -1017542171:
                if (str.equals("pref_lock_screen_layout")) {
                    return getWorkspaceLock().getValue().booleanValue();
                }
                break;
            case -913076604:
                if (str.equals("pref_quick_access_finder_setting")) {
                    return getQuickAccessFinder().getValue().booleanValue();
                }
                break;
            case -508747587:
                if (str.equals("pref_cover_main_sync")) {
                    StateFlow<Boolean> coverMainSync = getCoverMainSync();
                    if (coverMainSync != null) {
                        return coverMainSync.getValue().booleanValue();
                    }
                    return false;
                }
                break;
            case 48330711:
                if (str.equals("pref_add_icon_to_home")) {
                    return getAddNewAppAutomatic().getValue().booleanValue();
                }
                break;
            case 692605052:
                if (str.equals("pref_app_icon_badges")) {
                    return getBadgeType().getValue() != BadgeType.NONE;
                }
                break;
            case 1151219112:
                if (str.equals(CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE)) {
                    return getMediaPage().getValue().booleanValue();
                }
                break;
        }
        LogTagBuildersKt.info(this, "Not Supported Key : ".concat(str));
        return false;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getAddNewAppAutomatic() {
        return this.addNewAppAutomatic;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<BadgeType> getBadgeType() {
        return this.badgeType;
    }

    public final Context getContext() {
        return this.context;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getCoverMainSync() {
        return this.coverMainSync;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<String> getCoverMainSyncTime() {
        return this.coverMainSyncTime;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getMediaPage() {
        return this.mediaPage;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<String> getMediaPageContents() {
        return this.mediaPageContents;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getQuickAccessFinder() {
        return this.quickAccessFinder;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getShowNotificationPanel() {
        return this.showNotificationPanel;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public StateFlow<Boolean> getWorkspaceLock() {
        return this.workspaceLock;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:21:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:23:0x0143 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x0144  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:20:0x00fa -> B:26:0x014c). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x0144 -> B:25:0x0147). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:42:0x01e2 -> B:43:0x01e4). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:46:0x01ec -> B:47:0x01ed). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public java.lang.Object migrate(kotlin.coroutines.Continuation<? super mm.n> r23) {
        /*
            Method dump skipped, instruction units count: 501
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl.migrate(kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public Object save(String str, boolean z2, Continuation<? super n> continuation) {
        Object objP = s.p(getDataStore(this.context), new AnonymousClass2(str, z2, null), continuation);
        return objP == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objP : n.f17980a;
    }

    @Override // com.honeyspace.sdk.source.CommonSettingsDataSource
    public Object save(String str, String str2, Continuation<? super n> continuation) {
        Object objP = s.p(getDataStore(this.context), new AnonymousClass4(str, this, str2, null), continuation);
        return objP == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objP : n.f17980a;
    }
}
