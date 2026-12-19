package com.honeyspace.ui.common.tss;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SemSystemProperties;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.IconSource;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.model.ChangeMessage;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.io.File;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.d;
import mm.n;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@Singleton
public final class TrueSingleSkuOperator implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String MDC_SINGLE_SKU = "mdc.singlesku";
    private static final String MDC_SINGLE_SKU_ACTIVATED = "mdc.singlesku.activated";
    private static final String MDC_UNIFIED = "mdc.unified";
    private static final String PREFERENCES_KEY = "com.sec.android.app.launcher.prefs.TrueSingleSKU";
    private static final String PREFS_ACTIVATED_ID = "ACTIVATED_ID";
    private static final String PREFS_SALES_CODE = "sales_code";
    private static final String RO_BOOT_ACTIVIATED_ID = "ro.boot.activatedid";
    private final Context context;
    private final HoneySystemSource honeySystemSource;
    private final InstallSessionHelper installSessionHelper;
    private final CoroutineDispatcher ioDispatcher;
    private final String tag;
    private final d tssPref$delegate;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.tss.TrueSingleSkuOperator$clearIconCacheAndReloadInstallSession$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.tss.TrueSingleSkuOperator$clearIconCacheAndReloadInstallSession$2", f = "TrueSingleSkuOperator.kt", i = {}, l = {108}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return TrueSingleSkuOperator.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                a.l0(obj);
                IconSource iconSource = TrueSingleSkuOperator.this.honeySystemSource.getIconSource();
                this.label = 1;
                if (iconSource.clearIconCacheAndDB("TSS operation", this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i6 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                a.l0(obj);
            }
            TrueSingleSkuOperator.this.installSessionHelper.updateSessionCache();
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.tss.TrueSingleSkuOperator$resetDBForTSS$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.tss.TrueSingleSkuOperator", f = "TrueSingleSkuOperator.kt", i = {0, 0, 0}, l = {59}, m = "resetDBForTSS", n = {"this", "dataSource", "spaceInfo"}, s = {"L$0", "L$1", "L$2"})
    public static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return TrueSingleSkuOperator.this.resetDBForTSS(null, null, null, this);
        }
    }

    @Inject
    public TrueSingleSkuOperator(InstallSessionHelper installSessionHelper, @ApplicationContext Context context, HoneySystemSource honeySystemSource, CoroutineDispatcher coroutineDispatcher) {
        k.m(installSessionHelper, "installSessionHelper");
        k.m(context, "context");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(coroutineDispatcher, "ioDispatcher");
        this.installSessionHelper = installSessionHelper;
        this.context = context;
        this.honeySystemSource = honeySystemSource;
        this.ioDispatcher = coroutineDispatcher;
        this.tag = "TrueSingleSkuOperator";
        this.tssPref$delegate = k.G(new TrueSingleSkuOperator$tssPref$2(this));
    }

    private final void clearDbForTSS(HoneyDataSource honeyDataSource, String str) {
        LogTagBuildersKt.info(this, "clearDbForTSS");
        honeyDataSource.clearAll("clearDbForTSS");
        int iHashCode = str.hashCode();
        if (iHashCode == -421698229) {
            if (str.equals(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME)) {
                deleteDb("OneUI.db");
                deleteDb("Easy.db");
                return;
            }
            return;
        }
        if (iHashCode == 2152482) {
            if (str.equals(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME)) {
                deleteDb("OneUI.db");
                deleteDb("HomeOnly.db");
                return;
            }
            return;
        }
        if (iHashCode == 76334938 && str.equals(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME)) {
            deleteDb("Easy.db");
            deleteDb("HomeOnly.db");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object clearIconCacheAndReloadInstallSession(Continuation<? super n> continuation) {
        Object objWithContext = BuildersKt.withContext(this.ioDispatcher, new AnonymousClass2(null), continuation);
        return objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objWithContext : n.f17980a;
    }

    private final void clearSharedPreferences(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("com.sec.android.app.launcher.prefs", 0).edit();
        if (editorEdit != null) {
            editorEdit.clear();
            editorEdit.apply();
            LogTagBuildersKt.info(this, "legacy prefs clear successfully");
        }
        SharedPreferences.Editor editorEdit2 = context.getSharedPreferences("com.sec.android.app.launcher.prefs.PostPosition", 0).edit();
        if (editorEdit2 != null) {
            editorEdit2.clear();
            editorEdit2.apply();
            LogTagBuildersKt.info(this, "postPosition prefs clear successfully");
        }
        SharedPreferences.Editor editorEdit3 = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        if (editorEdit3 != null) {
            editorEdit3.remove(ChangeMessage.KEY_PREF_ALREADY_COMPLETED);
            editorEdit3.remove(ChangeMessage.KEY_PREF_APPS_MESSAGE_ALREADY_COMPLETED);
            editorEdit3.remove("change_already_completed_pref_easy");
            editorEdit3.remove("change_apps_message_already_completed_pref_easy");
            editorEdit3.apply();
            LogTagBuildersKt.info(this, "honey prefs remove successfully");
        }
    }

    private final void deleteDb(String str) {
        File databasePath = this.context.getDatabasePath(str);
        k.l(databasePath, "context.getDatabasePath(dbName)");
        if (databasePath.exists()) {
            databasePath.delete();
        }
    }

    private final String getPrefActivatedId() {
        return getTssPref().getString(PREFS_ACTIVATED_ID, "");
    }

    private final SharedPreferences getTssPref() {
        Object value = this.tssPref$delegate.getValue();
        k.l(value, "<get-tssPref>(...)");
        return (SharedPreferences) value;
    }

    private final boolean isActivatedIdChanged() {
        String prefActivatedId = getPrefActivatedId();
        String activatedId = getActivatedId();
        if (k.d(prefActivatedId, activatedId)) {
            LogTagBuildersKt.info(this, "isActivatedIdChanged() - false, tssPref.getActivatedId() : " + prefActivatedId + ", LauncherFeature.getActivatedId() : " + activatedId);
            return false;
        }
        LogTagBuildersKt.info(this, "isActivatedIdChanged() - true, tssPref.getActivatedId : " + prefActivatedId + ", getActivatedId : " + activatedId);
        return true;
    }

    private final boolean isSalesCodeChanged() {
        String salesCode = SemSystemProperties.getSalesCode();
        k.l(salesCode, "salesCode");
        if (salesCode.length() == 0) {
            LogTagBuildersKt.info(this, "isSalesCodeChanged() - false, prefs : " + getTssPref() + ", salesCode : " + salesCode);
            return false;
        }
        String string = getTssPref().getString(PREFS_SALES_CODE, "");
        LogTagBuildersKt.info(this, "isSalesCodeChanged() salesCode : " + salesCode + ", previousSalesCode : " + string);
        if (k.d(salesCode, string)) {
            LogTagBuildersKt.info(this, "isSalesCodeChanged() - false, same salesCode");
            return false;
        }
        LogTagBuildersKt.info(this, "isSalesCodeChanged() - true");
        putSalesCodeInPrefs(salesCode);
        return true;
    }

    private final boolean isSingleSkuActivated() {
        return SemSystemProperties.getBoolean(MDC_SINGLE_SKU_ACTIVATED, false);
    }

    private final boolean isSingleSkuSupported() {
        return SemSystemProperties.getBoolean(MDC_SINGLE_SKU, false);
    }

    private final boolean isTSSActivated() {
        boolean zIsSingleSkuSupported = isSingleSkuSupported();
        boolean z2 = zIsSingleSkuSupported && isUnifiedSupported();
        boolean zIsSingleSkuActivated = isSingleSkuActivated();
        LogTagBuildersKt.info(this, "isTSSActivated() TSS 1.0 Supported : " + zIsSingleSkuSupported + ", TSS 2.0 Supported : " + z2);
        if (z2 && zIsSingleSkuActivated) {
            LogTagBuildersKt.info(this, "isTSS2Activated() - true");
            return true;
        }
        if (zIsSingleSkuSupported && zIsSingleSkuActivated && isSalesCodeChanged()) {
            LogTagBuildersKt.info(this, "isTSSActivated() - true");
            return true;
        }
        LogTagBuildersKt.info(this, "isTSSActivated() - false");
        return false;
    }

    private final boolean isUnifiedSupported() {
        return SemSystemProperties.getBoolean(MDC_UNIFIED, false);
    }

    private final void putSalesCodeInPrefs(String str) {
        LogTagBuildersKt.info(this, "putSalesCodeInPrefs() salesCode : " + str);
        SharedPreferences.Editor editorEdit = getTssPref().edit();
        editorEdit.putString(PREFS_SALES_CODE, str);
        editorEdit.apply();
    }

    private final void setActivatedIdToPref(String str) {
        SharedPreferences.Editor editorEdit = getTssPref().edit();
        editorEdit.putString(PREFS_ACTIVATED_ID, str);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "setActivatedId : " + str);
    }

    private final boolean skipTSSCondition() {
        if (!getTssPref().getBoolean(BnrUtils.BACKUP_RESTORE_RESULT, false)) {
            return (isTSSActivated() && isActivatedIdChanged()) ? false : true;
        }
        LogTagBuildersKt.info(this, "skipTSSCondition() restoreResult is true");
        return true;
    }

    public final String getActivatedId() {
        return SemSystemProperties.get(RO_BOOT_ACTIVIATED_ID);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isHiddenFlagEnabled() {
        return isSingleSkuSupported() && !isSingleSkuActivated();
    }

    public final boolean isTSS2Activated() {
        return isSingleSkuSupported() && isUnifiedSupported() && isSingleSkuActivated();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object resetDBForTSS(Context context, HoneyDataSource honeyDataSource, HoneySpaceInfo honeySpaceInfo, Continuation<? super n> continuation) {
        AnonymousClass1 anonymousClass1;
        if (continuation instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) continuation;
            int i6 = anonymousClass1.label;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i6 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(continuation);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(continuation);
        }
        Object obj = anonymousClass1.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = anonymousClass1.label;
        n nVar = n.f17980a;
        if (i10 == 0) {
            a.l0(obj);
            if (skipTSSCondition()) {
                String activatedId = getActivatedId();
                k.l(activatedId, "getActivatedId()");
                setActivatedIdToPref(activatedId);
                return nVar;
            }
            clearSharedPreferences(context);
            anonymousClass1.L$0 = this;
            anonymousClass1.L$1 = honeyDataSource;
            anonymousClass1.L$2 = honeySpaceInfo;
            anonymousClass1.label = 1;
            if (clearIconCacheAndReloadInstallSession(anonymousClass1) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            honeySpaceInfo = (HoneySpaceInfo) anonymousClass1.L$2;
            honeyDataSource = (HoneyDataSource) anonymousClass1.L$1;
            this = (TrueSingleSkuOperator) anonymousClass1.L$0;
            a.l0(obj);
        }
        this.clearDbForTSS(honeyDataSource, honeySpaceInfo.getName());
        String activatedId2 = this.getActivatedId();
        k.l(activatedId2, "getActivatedId()");
        this.setActivatedIdToPref(activatedId2);
        return nVar;
    }
}
