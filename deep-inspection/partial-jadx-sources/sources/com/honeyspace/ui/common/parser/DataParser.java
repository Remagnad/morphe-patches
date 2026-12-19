package com.honeyspace.ui.common.parser;

import android.appwidget.AppWidgetHost;
import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.res.XmlResourceParser;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Process;
import android.os.SemSystemProperties;
import android.os.UserHandle;
import android.text.TextUtils;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.di.qualifier.HomeAppContext;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.omc.OMCConfigOperator;
import com.honeyspace.common.omc.OMCLayout;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.postposition.PostPositionSharedPref;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.entity.PostPositionAppsData;
import com.honeyspace.sdk.database.entity.PostPositionFrontHomeData;
import com.honeyspace.sdk.database.entity.PostPositionHomeData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.gts.GtsConstants;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DefaultLayoutDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.sdk.source.entity.PackageKey;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import com.honeyspace.ui.common.pai.PAILayout;
import com.honeyspace.ui.common.tss.TrueSingleSkuOperator;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolderKt;
import com.samsung.android.knox.SemPersonaManager;
import com.samsung.android.lib.episode.EternalContract;
import gi.k;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipInputStream;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.j;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.FlowKt;
import mm.d;
import mm.n;
import nm.m;
import nm.o;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class DataParser implements DefaultLayoutDataSource, LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String XML_EXT_NAME = ".xml";
    private final ApplistPostPositionOperator applistPostPositionOperator;
    private XmlPullParser appsXmlParser;
    private final AutoInstallsLayout autoInstallsLayout;
    private final CommonSettingsDataSource commonSettingsDataSource;
    private final Context context;
    private final DataSanitizer dataSanitizer;
    private final HoneyDataSource dataSource;
    private final ExecutorCoroutineDispatcher dbDispatcher;
    private final CoroutineDispatcher defaultDispatcher;
    private final DeviceStatusSource deviceStatusSource;
    private final List<String> externalFiles;
    private String fileName;
    private final HashMap<String, MultiDisplayPosition> foldableHomeOnlyItemsForPair;
    private final FrontModeType frontMode;
    private XmlPullParser frontWorkspaceXmlParser;
    private final HoneySharedData honeySharedData;
    private final HoneySystemSource honeySystemSource;
    private final InstallSessionHelper installSessionHelper;
    private HashMap<PackageKey, PackageInstaller.SessionInfo> installingPackages;
    private final CoroutineDispatcher ioDispatcher;
    private final boolean isFoldableModel;
    private final d isKnoxMode$delegate;
    private boolean loadPostPositionOnly;
    private final ModeType mode;
    private final boolean needInsertMultiDisplayPositionForHomeOnly;
    private final OMCConfigOperator omcConfigOperator;
    private final OMCLayout omcLayout;
    private final OpenMarketCustomizationOperator omcOperator;
    private final PAILayout paiLayout;
    private Job parsingJob;
    private final PostPositionDataSource postPositionDataSource;
    private final PreferenceDataSource preference;
    private Reader reader;
    private final CoroutineScope scope;
    private final d sharedPrefs$delegate;
    private final HoneySpaceInfo spaceInfo;
    private XmlPullParser spaceLayoutXmlParser;
    private boolean syncFoldableHomeOnlyItemsForPair;
    private final String tag;
    private final TrueSingleSkuOperator tssOperator;
    private final WorkspacePostPositionOperator workspacePostPositionOperator;
    private XmlPullParser workspaceXmlParser;

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$1", f = "DataParser.kt", i = {}, l = {228}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            AnonymousClass1 anonymousClass1 = DataParser.this.new AnonymousClass1(continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // um.e
        public final Object invoke(Intent intent, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(intent, continuation)).invokeSuspend(n.f17980a);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                if (DataParser.this.omcConfigOperator.onBroadcastIntent(DataParser.this.context, (Intent) this.L$0)) {
                    DataParser dataParser = DataParser.this;
                    dataParser.reloadPostPosition(dataParser.dataSource.getAllHoneyGroupData().isEmpty());
                    if (DataParser.this.loadPostPositionOnly) {
                        DataParser dataParser2 = DataParser.this;
                        this.label = 1;
                        if (dataParser2.parseDefaultData(this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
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

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$2", f = "DataParser.kt", i = {}, l = {234}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        int label;

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                DataParser dataParser = DataParser.this;
                this.label = 1;
                if (dataParser.parseDefaultData(this) == coroutine_suspended) {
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
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public enum FrontModeType {
        ONE_UI_FRONT(ParserConstants.DEFAULT_FRONT_HOME_LAYOUT, ""),
        HOME_ONLY_FRONT(ParserConstants.DEFAULT_FRONT_HOME_LAYOUT, ParserConstants.POST_FIX_HOME_ONLY),
        EASY_FRONT(ParserConstants.DEFAULT_FRONT_HOME_LAYOUT, "_easy"),
        NONE("", "");

        private final String fileName;
        private final String postFix;

        FrontModeType(String str, String str2) {
            this.fileName = str;
            this.postFix = str2;
        }

        public final String fullFileName() {
            String lowerCase = a.j(this.fileName, this.postFix).toLowerCase(Locale.ROOT);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            return lowerCase;
        }

        public final String getFileName() {
            return this.fileName;
        }

        public final String getPostFix() {
            return this.postFix;
        }
    }

    public enum ModeType {
        ONE_UI(ParserConstants.DEFAULT_HOME_LAYOUT, ""),
        HOME_ONLY(ParserConstants.DEFAULT_HOME_LAYOUT, ParserConstants.POST_FIX_HOME_ONLY),
        EASY(ParserConstants.DEFAULT_HOME_LAYOUT, "_easy"),
        KNOX(ParserConstants.DEFAULT_HOME_LAYOUT, ParserConstants.POST_FIX_KNOX),
        HOME_ONLY_KNOX(ParserConstants.DEFAULT_HOME_LAYOUT, ParserConstants.POST_FIX_HOME_ONLY_KNOX),
        DEX(ParserConstants.DEFAULT_DEX_HOME_LAYOUT, ""),
        FOLDABLE_EASY(ParserConstants.DEFAULT_HOME_LAYOUT, ParserConstants.POST_FIX_EASY_4X4);

        private final String fileName;
        private final String postFix;

        ModeType(String str, String str2) {
            this.fileName = str;
            this.postFix = str2;
        }

        public final String fullFileName() {
            String lowerCase = a.j(this.fileName, this.postFix).toLowerCase(Locale.ROOT);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
            return lowerCase;
        }

        public final String getFileName() {
            return this.fileName;
        }

        public final String getPostFix() {
            return this.postFix;
        }
    }

    public static final class PromisedItem {
        private String className;
        private Bitmap icon;
        private String title;
        private IconState state = IconState.NONE;
        private boolean isValid = true;

        public PromisedItem(String str) {
            this.className = str;
        }

        public static /* synthetic */ PromisedItem copy$default(PromisedItem promisedItem, String str, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = promisedItem.className;
            }
            return promisedItem.copy(str);
        }

        public final String component1() {
            return this.className;
        }

        public final PromisedItem copy(String str) {
            return new PromisedItem(str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof PromisedItem) && k.d(this.className, ((PromisedItem) obj).className);
        }

        public final String flattenToShortString(String str) {
            if (str == null) {
                str = "";
            }
            String str2 = this.className;
            String strFlattenToShortString = new ComponentName(str, str2 != null ? str2 : "").flattenToShortString();
            k.l(strFlattenToShortString, "ComponentName(packageNam…\").flattenToShortString()");
            return strFlattenToShortString;
        }

        public final String getClassName() {
            return this.className;
        }

        public final Bitmap getIcon() {
            return this.icon;
        }

        public final IconState getState() {
            return this.state;
        }

        public final String getTitle() {
            return this.title;
        }

        public int hashCode() {
            String str = this.className;
            if (str == null) {
                return 0;
            }
            return str.hashCode();
        }

        public final boolean isValid() {
            return this.isValid;
        }

        public final void setClassName(String str) {
            this.className = str;
        }

        public final void setIcon(Bitmap bitmap) {
            this.icon = bitmap;
        }

        public final void setState(IconState iconState) {
            k.m(iconState, "<set-?>");
            this.state = iconState;
        }

        public final void setTitle(String str) {
            this.title = str;
        }

        public final void setValid(boolean z2) {
            this.isValid = z2;
        }

        public String toString() {
            return android.support.v4.media.e.r("PromisedItem(className=", this.className, ")");
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$isKnoxMode$2, reason: invalid class name and case insensitive filesystem */
    public static final class C02892 extends kotlin.jvm.internal.k implements um.a {
        public static final C02892 INSTANCE = new C02892();

        public C02892() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            return Boolean.valueOf(SemPersonaManager.isKnoxId(UserHandle.semGetMyUserId()));
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$parseDefaultData$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser", f = "DataParser.kt", i = {0, 1, 1, 1}, l = {435, 468}, m = "parseDefaultData", n = {"this", "this", GtsConstants.KEY_GTS_HOME_ONLY, "isEasyMode"}, s = {"L$0", "L$0", "I$0", "I$1"})
    public static final class C02901 extends ContinuationImpl {
        int I$0;
        int I$1;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public C02901(Continuation<? super C02901> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return DataParser.this.parseDefaultData(this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$parseDefaultData$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$parseDefaultData$2", f = "DataParser.kt", i = {}, l = {435}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02912 extends SuspendLambda implements e {
        int label;

        public C02912(Continuation<? super C02912> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new C02912(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                TrueSingleSkuOperator trueSingleSkuOperator = DataParser.this.tssOperator;
                Context context = DataParser.this.context;
                HoneyDataSource honeyDataSource = DataParser.this.dataSource;
                HoneySpaceInfo honeySpaceInfo = DataParser.this.spaceInfo;
                this.label = 1;
                if (trueSingleSkuOperator.resetDBForTSS(context, honeyDataSource, honeySpaceInfo, this) == coroutine_suspended) {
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
            return ((C02912) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$setAppsGridInfo$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$setAppsGridInfo$1", f = "DataParser.kt", i = {}, l = {1553, 1554}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02921 extends SuspendLambda implements e {
        final /* synthetic */ int $cols;
        final /* synthetic */ int $rows;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02921(int i6, int i10, Continuation<? super C02921> continuation) {
            super(2, continuation);
            this.$cols = i6;
            this.$rows = i10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new C02921(this.$cols, this.$rows, continuation);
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
            PreferenceDataSource preferenceDataSource = DataParser.this.preference;
            Integer numBoxInt = Boxing.boxInt(this.$cols);
            this.label = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPLIST_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
            PreferenceDataSource preferenceDataSource2 = DataParser.this.preference;
            Integer numBoxInt2 = Boxing.boxInt(this.$rows);
            this.label = 2;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_APPLIST_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02921) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$setFrontHomeGridInfo$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$setFrontHomeGridInfo$1", f = "DataParser.kt", i = {}, l = {1536, 1541}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02931 extends SuspendLambda implements e {
        final /* synthetic */ int $cols;
        final /* synthetic */ int $rows;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02931(int i6, int i10, Continuation<? super C02931> continuation) {
            super(2, continuation);
            this.$cols = i6;
            this.$rows = i10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new C02931(this.$cols, this.$rows, continuation);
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
            PreferenceDataSource preferenceDataSource = DataParser.this.preference;
            Integer numBoxInt = Boxing.boxInt(this.$cols);
            DisplayType displayType = DisplayType.COVER;
            this.label = 1;
            if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            PreferenceDataSource preferenceDataSource2 = DataParser.this.preference;
            Integer numBoxInt2 = Boxing.boxInt(this.$rows);
            DisplayType displayType2 = DisplayType.COVER;
            this.label = 2;
            if (preferenceDataSource2.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, displayType2, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02931) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$setHomeGridInfo$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$setHomeGridInfo$1", f = "DataParser.kt", i = {}, l = {1527, 1528}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02941 extends SuspendLambda implements e {
        final /* synthetic */ int $cols;
        final /* synthetic */ int $rows;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02941(int i6, int i10, Continuation<? super C02941> continuation) {
            super(2, continuation);
            this.$cols = i6;
            this.$rows = i10;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new C02941(this.$cols, this.$rows, continuation);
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
            PreferenceDataSource preferenceDataSource = DataParser.this.preference;
            Integer numBoxInt = Boxing.boxInt(this.$cols);
            this.label = 1;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
            PreferenceDataSource preferenceDataSource2 = DataParser.this.preference;
            Integer numBoxInt2 = Boxing.boxInt(this.$rows);
            this.label = 2;
            if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource2, PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, null, this, 4, null) == coroutine_suspended) {
                return coroutine_suspended;
            }
            return n.f17980a;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((C02941) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$updateInstallPackage$1, reason: invalid class name and case insensitive filesystem */
    public /* synthetic */ class C02951 extends j implements e {
        public C02951(Object obj) {
            super(2, obj, InstallSessionHelper.class, "addSessionInfoToCache", "addSessionInfoToCache(Lcom/honeyspace/sdk/source/entity/PackageKey;Landroid/content/pm/PackageInstaller$SessionInfo;)V");
        }

        @Override // um.e
        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
            invoke((PackageKey) obj, (PackageInstaller.SessionInfo) obj2);
            return n.f17980a;
        }

        public final void invoke(PackageKey packageKey, PackageInstaller.SessionInfo sessionInfo) {
            k.m(packageKey, "p0");
            k.m(sessionInfo, "p1");
            ((InstallSessionHelper) this.receiver).addSessionInfoToCache(packageKey, sessionInfo);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.DataParser$waitLoading$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.DataParser$waitLoading$1", f = "DataParser.kt", i = {}, l = {425}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02961 extends SuspendLambda implements e {
        int label;

        public C02961(Continuation<? super C02961> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return DataParser.this.new C02961(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                Job job = DataParser.this.parsingJob;
                this.label = 1;
                if (job.join(this) == coroutine_suspended) {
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
            return ((C02961) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    @Inject
    public DataParser(@HomeAppContext Context context, HoneyDataSource honeyDataSource, PreferenceDataSource preferenceDataSource, CommonSettingsDataSource commonSettingsDataSource, PostPositionDataSource postPositionDataSource, OpenMarketCustomizationOperator openMarketCustomizationOperator, AutoInstallsLayout autoInstallsLayout, InstallSessionHelper installSessionHelper, OMCLayout oMCLayout, PAILayout pAILayout, OMCConfigOperator oMCConfigOperator, TrueSingleSkuOperator trueSingleSkuOperator, WorkspacePostPositionOperator workspacePostPositionOperator, ApplistPostPositionOperator applistPostPositionOperator, HoneySystemSource honeySystemSource, HoneySpaceInfo honeySpaceInfo, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, ExecutorCoroutineDispatcher executorCoroutineDispatcher, BroadcastDispatcher broadcastDispatcher, CoroutineScope coroutineScope, DataSanitizer dataSanitizer, DeviceStatusSource deviceStatusSource, CoverSyncHelper coverSyncHelper, HoneySharedData honeySharedData) {
        k.m(context, "context");
        k.m(honeyDataSource, "dataSource");
        k.m(preferenceDataSource, "preference");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(postPositionDataSource, "postPositionDataSource");
        k.m(openMarketCustomizationOperator, "omcOperator");
        k.m(autoInstallsLayout, "autoInstallsLayout");
        k.m(installSessionHelper, "installSessionHelper");
        k.m(oMCLayout, "omcLayout");
        k.m(pAILayout, "paiLayout");
        k.m(oMCConfigOperator, "omcConfigOperator");
        k.m(trueSingleSkuOperator, "tssOperator");
        k.m(workspacePostPositionOperator, "workspacePostPositionOperator");
        k.m(applistPostPositionOperator, "applistPostPositionOperator");
        k.m(honeySystemSource, "honeySystemSource");
        k.m(honeySpaceInfo, "spaceInfo");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(coroutineDispatcher2, "ioDispatcher");
        k.m(executorCoroutineDispatcher, "dbDispatcher");
        k.m(broadcastDispatcher, "broadcastDispatcher");
        k.m(coroutineScope, "scope");
        k.m(dataSanitizer, "dataSanitizer");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coverSyncHelper, "coverSyncHelper");
        k.m(honeySharedData, "honeySharedData");
        this.context = context;
        this.dataSource = honeyDataSource;
        this.preference = preferenceDataSource;
        this.commonSettingsDataSource = commonSettingsDataSource;
        this.postPositionDataSource = postPositionDataSource;
        this.omcOperator = openMarketCustomizationOperator;
        this.autoInstallsLayout = autoInstallsLayout;
        this.installSessionHelper = installSessionHelper;
        this.omcLayout = oMCLayout;
        this.paiLayout = pAILayout;
        this.omcConfigOperator = oMCConfigOperator;
        this.tssOperator = trueSingleSkuOperator;
        this.workspacePostPositionOperator = workspacePostPositionOperator;
        this.applistPostPositionOperator = applistPostPositionOperator;
        this.honeySystemSource = honeySystemSource;
        this.spaceInfo = honeySpaceInfo;
        this.defaultDispatcher = coroutineDispatcher;
        this.ioDispatcher = coroutineDispatcher2;
        this.dbDispatcher = executorCoroutineDispatcher;
        this.scope = coroutineScope;
        this.dataSanitizer = dataSanitizer;
        this.deviceStatusSource = deviceStatusSource;
        this.honeySharedData = honeySharedData;
        this.tag = "DataParser";
        Rune.Companion companion = Rune.Companion;
        boolean support_foldable_cover_home = companion.getSUPPORT_FOLDABLE_COVER_HOME();
        this.isFoldableModel = support_foldable_cover_home;
        this.foldableHomeOnlyItemsForPair = new HashMap<>();
        this.isKnoxMode$delegate = k.G(C02892.INSTANCE);
        this.externalFiles = new ArrayList();
        ModeType modeType = isKnoxMode() ? companion.getSUPPORT_CHINA_MODEL() ? ModeType.HOME_ONLY_KNOX : ModeType.KNOX : honeySpaceInfo.isHomeOnlySpace() ? ModeType.HOME_ONLY : honeySpaceInfo.isEasySpace() ? ModeType.EASY : honeySpaceInfo.isDexSpace() ? ModeType.DEX : ModeType.ONE_UI;
        this.mode = modeType;
        this.frontMode = support_foldable_cover_home ? honeySpaceInfo.isHomeOnlySpace() ? companion.getSUPPORT_CHINA_MODEL() ? FrontModeType.HOME_ONLY_FRONT : FrontModeType.ONE_UI_FRONT : (!honeySpaceInfo.isEasySpace() || isKnoxMode()) ? FrontModeType.ONE_UI_FRONT : FrontModeType.EASY_FRONT : FrontModeType.NONE;
        honeySpaceInfo.setDataParser(this);
        XmlResourceParser xml = context.getResources().getXml(getXmlIdentifier(modeType == ModeType.DEX ? ParserConstants.DEX_SPACE_LAYOUT : ParserConstants.SPACE_LAYOUT));
        k.l(xml, "context.resources.getXml(spaceLayoutId)");
        this.spaceLayoutXmlParser = xml;
        workspacePostPositionOperator.init(new PostPositionSharedPref(context), honeyDataSource, postPositionDataSource, preferenceDataSource, honeySpaceInfo);
        applistPostPositionOperator.init(new PostPositionSharedPref(context), honeyDataSource, postPositionDataSource, coverSyncHelper, honeySpaceInfo);
        openMarketCustomizationOperator.setsOpenMarketCustomization(context, honeyDataSource);
        if (ParserConstants.Companion.isSupportLayoutForOMC()) {
            FlowKt.launchIn(FlowKt.onEach(broadcastDispatcher.invoke(OMCConfigOperator.OMC_CONFIG_CHANGED), new AnonymousClass1(null)), coroutineScope);
        }
        this.parsingJob = BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new AnonymousClass2(null), 3, null);
        this.needInsertMultiDisplayPositionForHomeOnly = support_foldable_cover_home && !this.syncFoldableHomeOnlyItemsForPair && honeySpaceInfo.isHomeOnlySpace();
        this.sharedPrefs$delegate = k.G(new DataParser$sharedPrefs$2(this));
    }

    private final void addHiddenApp(String str, HiddenType hiddenType) {
        ItemData itemData = new ItemData(this.dataSource.getNewHoneyId(), ItemType.APP, null, null, str, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, -1, 0.0f, 0.0f, 0.0f, null, 0, 131071980, null);
        itemData.setHidden(hiddenType);
        itemData.setRank(-1);
        this.dataSource.insertItem(itemData);
        LogTagBuildersKt.info(this, "[addHiddenApp] " + itemData);
    }

    private final boolean bindAppWidget(AppWidgetHost appWidgetHost, int i6, ComponentName componentName) {
        if (AppWidgetManager.getInstance(this.context).bindAppWidgetIdIfAllowed(i6, componentName)) {
            return true;
        }
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, android.support.v4.media.e.l("bindAppWidget - not allowId : ", i6), null, 8, null);
        appWidgetHost.deleteAppWidgetId(i6);
        return false;
    }

    private final ActivityInfo checkActivityInfo(String str, String str2) {
        if (str != null && str2 != null) {
            try {
                try {
                    return this.context.getPackageManager().getActivityInfo(new ComponentName(str, str2), 0);
                } catch (PackageManager.NameNotFoundException unused) {
                    String[] strArrCurrentToCanonicalPackageNames = this.context.getPackageManager().currentToCanonicalPackageNames(new String[]{str});
                    k.l(strArrCurrentToCanonicalPackageNames, "context.packageManager.c…mes(arrayOf(packageName))");
                    return this.context.getPackageManager().getActivityInfo(new ComponentName(strArrCurrentToCanonicalPackageNames[0], str2), 0);
                }
            } catch (PackageManager.NameNotFoundException unused2) {
                LogTagBuildersKt.info(this, "Application not found: " + str + "/" + str2);
            }
        }
        return null;
    }

    private final InputStreamReader createInputStreamReader(ZipInputStream zipInputStream) {
        return new InputStreamReader(zipInputStream);
    }

    private final void deleteAndAddHiddenApps() throws XmlPullParserException, IOException {
        HashMap<ComponentName, HiddenType> hiddenApps = getHiddenApps();
        LogTagBuildersKt.info(this, "[deleteAndAddHiddenApps] size : " + hiddenApps.size());
        if (hiddenApps.isEmpty()) {
            return;
        }
        for (Map.Entry<ComponentName, HiddenType> entry : hiddenApps.entrySet()) {
            String strFlattenToShortString = entry.getKey().flattenToShortString();
            HiddenType value = entry.getValue();
            LogTagBuildersKt.info(this, "[deleteAndAddHiddenApps] : " + strFlattenToShortString + ", " + value);
            List<ItemData> allHoneyData = this.dataSource.getAllHoneyData();
            ArrayList arrayList = new ArrayList();
            for (Object obj : allHoneyData) {
                ItemData itemData = (ItemData) obj;
                if (k.d(itemData.getComponent(), strFlattenToShortString) && itemData.getType() == ItemType.APP) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.dataSource.deleteItem((ItemData) it.next(), "delete hiddenApp for restore");
            }
            k.l(strFlattenToShortString, ExternalMethodEvent.COMPONENT_NAME);
            addHiddenApp(strFlattenToShortString, value);
        }
    }

    private final int getAcrossWorkspacePageId(DisplayType displayType) {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return -1;
        }
        List<ItemGroupData> honeyGroupData = this.dataSource.getHoneyGroupData(HoneyType.WORKSPACE.getType(), displayType);
        if (!(!honeyGroupData.isEmpty())) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        ItemGroupData itemGroupData = (ItemGroupData) m.I0(this.dataSource.getHoneyGroupData(((ItemGroupData) m.H0(honeyGroupData)).getId(), displayType));
        if (itemGroupData != null) {
            return itemGroupData.getId();
        }
        return -1;
    }

    private final String getActivatedId() {
        if (!this.tssOperator.isTSS2Activated()) {
            LogTagBuildersKt.info(this, "tss2.0 is not activated");
            return null;
        }
        String activatedId = this.tssOperator.getActivatedId();
        k.l(activatedId, "tssOperator.getActivatedId()");
        LogTagBuildersKt.info(this, "getActivatedId, tss2.0, AID: ".concat(activatedId));
        return activatedId;
    }

    private final int getAppLayoutId() {
        return isKnoxMode() ? getXmlIdentifier(ParserConstants.DEFAULT_APPS_KNOX_LAYOUT) : getXmlIdentifier(ParserConstants.DEFAULT_APPS_LAYOUT);
    }

    private final String getFilePath() {
        Context applicationContext = this.context.getApplicationContext();
        File filesDir = applicationContext != null ? applicationContext.getFilesDir() : null;
        String str = this.fileName;
        if (str == null) {
            k.Z("fileName");
            throw null;
        }
        File file = new File(filesDir, str.concat(XML_EXT_NAME));
        if (file.exists()) {
            List<String> list = this.externalFiles;
            String path = file.getPath();
            k.l(path, "externalFile.path");
            list.add(path);
            String path2 = file.getPath();
            k.l(path2, "externalFile.path");
            return getFilePath(path2);
        }
        String str2 = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMS_SUPPORT);
        k.l(str2, "get(ParserConstants.PERSIST_SYS_OMS_SUPPORT)");
        if (k.d(ParserConstants.VALUE_TRUE, str2)) {
            String activatedId = getActivatedId();
            if (activatedId != null) {
                String strConcat = activatedId.concat("_");
                String str3 = this.fileName;
                if (str3 == null) {
                    k.Z("fileName");
                    throw null;
                }
                this.fileName = a.j(strConcat, str3);
                String oMCPath = getOMCPath(true);
                if (oMCPath != null) {
                    LogTagBuildersKt.info(this, "getFilePath - omcPath : ".concat(oMCPath));
                    return oMCPath;
                }
                String str4 = this.fileName;
                if (str4 == null) {
                    k.Z("fileName");
                    throw null;
                }
                this.fileName = dn.n.y0(str4, strConcat, "");
            }
            String oMCPath2 = getOMCPath(false);
            if (oMCPath2 != null) {
                LogTagBuildersKt.info(this, "getFilePath - omcPath : ".concat(oMCPath2));
                return oMCPath2;
            }
        }
        String str5 = this.fileName;
        if (str5 == null) {
            k.Z("fileName");
            throw null;
        }
        String strR = android.support.v4.media.e.r(ParserConstants.CSC_PATH, str5, XML_EXT_NAME);
        LogTagBuildersKt.info(this, "getFilePath - cscPath : " + strR);
        return strR;
    }

    private final float getFloatValue(XmlPullParser xmlPullParser, String str, float f10) {
        String value = getValue(xmlPullParser, str);
        if (value != null) {
            try {
                return Float.parseFloat(value);
            } catch (NumberFormatException unused) {
            }
        }
        return f10;
    }

    public static /* synthetic */ float getFloatValue$default(DataParser dataParser, XmlPullParser xmlPullParser, String str, float f10, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            f10 = 0.0f;
        }
        return dataParser.getFloatValue(xmlPullParser, str, f10);
    }

    private final int getFrontWorkspaceLayoutId() {
        return getXmlIdentifier(this.frontMode.fullFileName());
    }

    private final HiddenType getHiddenValue(String str) {
        HiddenType hiddenType = HiddenType.UNHIDDEN;
        if (str.length() == 0) {
            return hiddenType;
        }
        if (k.d(ParserConstants.ATTR_TSS_HIDDEN, str)) {
            return this.tssOperator.isHiddenFlagEnabled() ? HiddenType.TSS : hiddenType;
        }
        if (k.d(ParserConstants.VALUE_TRUE, str)) {
            return HiddenType.XML;
        }
        return TextUtils.isDigitsOnly(str) ? HiddenType.Companion.getType(Integer.parseInt(str)) : hiddenType;
    }

    private final int getIntValue(XmlPullParser xmlPullParser, String str, int i6) {
        String value = getValue(xmlPullParser, str);
        if (value != null) {
            try {
                return Integer.parseInt(value);
            } catch (NumberFormatException unused) {
            }
        }
        return i6;
    }

    public static /* synthetic */ int getIntValue$default(DataParser dataParser, XmlPullParser xmlPullParser, String str, int i6, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        return dataParser.getIntValue(xmlPullParser, str, i6);
    }

    private final MultiDisplayPosition getMultiDisplayPairItem(String str, ContainerType containerType) {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return null;
        }
        MultiDisplayPosition multiDisplayPosition = this.foldableHomeOnlyItemsForPair.get(str);
        if (multiDisplayPosition != null) {
            this.foldableHomeOnlyItemsForPair.remove(str);
            return multiDisplayPosition;
        }
        if (containerType == ContainerType.FOLDER) {
            LogTagBuildersKt.warn(this, "not loading folder content item. it depend on main display content");
            return null;
        }
        if (containerType != ContainerType.ITEM_GROUP) {
            LogTagBuildersKt.warn(this, "unsupported type for folder sync");
            return null;
        }
        ItemData itemData = new ItemData(this.dataSource.getNewHoneyId(), ItemType.APP, null, null, str, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, 0, 0, containerType, getAcrossWorkspacePageId(DisplayType.MAIN), 0.0f, 0.0f, 0.0f, null, 0, 131071980, null);
        this.dataSource.insertItem(itemData);
        MultiDisplayPosition multiDisplayPosition2 = new MultiDisplayPosition(this.dataSource.getNewMultiDisplayPositionId(), itemData.getId(), DisplayType.COVER, containerType, 0, 0, 0, 0, 240, null);
        this.dataSource.insertMultiDisplayPosition(multiDisplayPosition2);
        return multiDisplayPosition2;
    }

    private final String getOMCPath(boolean z2) {
        String str = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMC_PATH);
        k.l(str, "get(ParserConstants.PERSIST_SYS_OMC_PATH)");
        String oMCPath = getOMCPath(str, z2);
        if (oMCPath != null) {
            return oMCPath;
        }
        String str2 = SemSystemProperties.get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH);
        k.l(str2, "get(ParserConstants.PERSIST_SYS_OMC_ETC_PATH)");
        String oMCPath2 = getOMCPath(str2, z2);
        if (oMCPath2 != null) {
            return oMCPath2;
        }
        String lowerCase = ParserConstants.POST_FIX_HOME_ONLY.toLowerCase(Locale.ROOT);
        k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        String str3 = this.fileName;
        if (str3 == null) {
            k.Z("fileName");
            throw null;
        }
        if (dn.n.h0(str3, lowerCase, false)) {
            String str4 = this.fileName;
            if (str4 == null) {
                k.Z("fileName");
                throw null;
            }
            this.fileName = dn.n.y0(str4, lowerCase, "");
            String oMCPath3 = getOMCPath(str, z2);
            if (oMCPath3 != null) {
                return oMCPath3;
            }
            String oMCPath4 = getOMCPath(str2, z2);
            if (oMCPath4 != null) {
                return oMCPath4;
            }
            String str5 = this.fileName;
            if (str5 == null) {
                k.Z("fileName");
                throw null;
            }
            this.fileName = str5.concat(lowerCase);
        }
        return null;
    }

    private final int getPageId(int i6, int i10, DisplayType displayType, HiddenType hiddenType) {
        if (hiddenType != HiddenType.UNHIDDEN) {
            return -1;
        }
        List<ItemGroupData> honeyGroupData = this.dataSource.getHoneyGroupData(HoneyType.PAGE.getType(), displayType);
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = honeyGroupData.iterator();
        while (true) {
            boolean z2 = false;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            ItemGroupData itemGroupData = (ItemGroupData) next;
            if (itemGroupData.getContainerId() == i6 && itemGroupData.getRank() == i10) {
                z2 = true;
            }
            if (z2) {
                arrayList.add(next);
            }
        }
        return arrayList.isEmpty() ? insertItemGroupWithNewId(HoneyType.PAGE.getType(), i6, i10, displayType) : ((ItemGroupData) arrayList.get(0)).getId();
    }

    public static /* synthetic */ int getPageId$default(DataParser dataParser, int i6, int i10, DisplayType displayType, HiddenType hiddenType, int i11, Object obj) {
        if ((i11 & 4) != 0) {
            displayType = DisplayType.MAIN;
        }
        if ((i11 & 8) != 0) {
            hiddenType = HiddenType.UNHIDDEN;
        }
        return dataParser.getPageId(i6, i10, displayType, hiddenType);
    }

    private final XmlPullParser getParser(Context context, int i6) {
        XmlPullParser xmlPullParserNewPullParser;
        ParserConstants.Companion companion = ParserConstants.Companion;
        if (companion.isSupportLayoutForPAI()) {
            PackageManager packageManager = context.getPackageManager();
            k.l(packageManager, "context.packageManager");
            String str = this.fileName;
            if (str == null) {
                k.Z("fileName");
                throw null;
            }
            xmlPullParserNewPullParser = getParserFromPAI(packageManager, str);
            if (xmlPullParserNewPullParser != null) {
                return xmlPullParserNewPullParser;
            }
        } else {
            xmlPullParserNewPullParser = null;
        }
        if (companion.isSupportLayoutForOMC() && (xmlPullParserNewPullParser = getParserFromOMC(context)) != null) {
            return xmlPullParserNewPullParser;
        }
        File file = new File(getFilePath());
        if (file.exists()) {
            try {
                this.reader = new FileReader(file);
                XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
                xmlPullParserFactoryNewInstance.setNamespaceAware(true);
                xmlPullParserNewPullParser = xmlPullParserFactoryNewInstance.newPullParser();
                Reader reader = this.reader;
                if (reader == null) {
                    k.Z("reader");
                    throw null;
                }
                xmlPullParserNewPullParser.setInput(reader);
            } catch (Exception e3) {
                LogTagBuildersKt.errorInfo(this, "Got exception parsing favorites, " + e3);
            }
        }
        if (xmlPullParserNewPullParser == null) {
            String str2 = this.fileName;
            if (str2 == null) {
                k.Z("fileName");
                throw null;
            }
            LogTagBuildersKt.info(this, "getParser from internal xml, " + str2);
            xmlPullParserNewPullParser = context.getResources().getXml(i6);
        }
        if (xmlPullParserNewPullParser != null) {
            return xmlPullParserNewPullParser;
        }
        throw new IllegalStateException("parser is null".toString());
    }

    private final XmlPullParser getParserFromOMC(Context context) {
        try {
            OMCLayout oMCLayout = this.omcLayout;
            String str = this.fileName;
            if (str == null) {
                k.Z("fileName");
                throw null;
            }
            ZipInputStream inputStreamFromOMCProvider = oMCLayout.getInputStreamFromOMCProvider(context, str);
            String str2 = this.fileName;
            if (str2 == null) {
                k.Z("fileName");
                throw null;
            }
            LogTagBuildersKt.info(this, "getParser from OMC, " + inputStreamFromOMCProvider + ", " + str2);
            if (inputStreamFromOMCProvider != null) {
                this.reader = createInputStreamReader(inputStreamFromOMCProvider);
                XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
                xmlPullParserFactoryNewInstance.setNamespaceAware(true);
                XmlPullParser xmlPullParserNewPullParser = xmlPullParserFactoryNewInstance.newPullParser();
                Reader reader = this.reader;
                if (reader != null) {
                    xmlPullParserNewPullParser.setInput(reader);
                    return xmlPullParserNewPullParser;
                }
                k.Z("reader");
                throw null;
            }
            return null;
        } catch (XmlPullParserException e3) {
            LogTagBuildersKt.errorInfo(this, "Got exception parsing favorites from OMC. " + e3);
        }
    }

    private final XmlResourceParser getParserFromPAI(PackageManager packageManager, String str) {
        if (this.paiLayout.get(packageManager) == null) {
            return null;
        }
        LogTagBuildersKt.info(this, "getParser from PAI, " + str);
        return this.paiLayout.getPAIParser(str);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x007f  */
    private final PromisedItem getPromisedItemInfo(String str, String str2) {
        boolean z2;
        PromisedItem promisedItem = new PromisedItem(str2);
        if (this.omcOperator.hasPackage(str)) {
            OpenMarketCustomizationOperator.IconTitleValue iconInfo = this.omcOperator.getIconInfo(str);
            for (ComponentKey componentKey : this.honeySystemSource.getPackageSource().getActivityList()) {
                if (k.d(str, componentKey.getPackageName())) {
                    promisedItem.setClassName(componentKey.getComponentName().flattenToShortString());
                    return promisedItem;
                }
            }
            promisedItem.setState(IconState.OMC_RESTORED);
            if (iconInfo != null) {
                promisedItem.setIcon(iconInfo.getIcon());
                promisedItem.setTitle(iconInfo.getTitle());
            }
        } else if (!this.autoInstallsLayout.isAutoInstallApp(str, str2)) {
            if (!(str != null && this.autoInstallsLayout.isNeedToReplaceByPAI(str)) || checkActivityInfo(str, str2) != null) {
                return promisedItem;
            }
            String str3 = this.autoInstallsLayout.getAutoInstallAppsMap().get(str);
            StringBuilder sbM = i4.e.m("change class name from ", str2, " to ", str3, " by PAI - ");
            sbM.append(str);
            LogTagBuildersKt.info(this, sbM.toString());
            if (checkActivityInfo(str, str3) != null) {
                return promisedItem;
            }
            updatePromisedItemAsPAI(str, promisedItem);
        } else {
            if (checkActivityInfo(str, str2) != null) {
                return promisedItem;
            }
            if (str != null) {
                InstallSessionHelper installSessionHelper = this.installSessionHelper;
                UserHandle userHandleMyUserHandle = Process.myUserHandle();
                k.l(userHandleMyUserHandle, "myUserHandle()");
                z2 = installSessionHelper.isConnectedSession(str, userHandleMyUserHandle);
            }
            if (!z2) {
                LogTagBuildersKt.info(this, "Auto install session is not connected");
                promisedItem.setValid(false);
                return promisedItem;
            }
            updatePromisedItemAsPAI(str, promisedItem);
        }
        return promisedItem;
    }

    private final SharedPreferences getSharedPrefs() {
        return (SharedPreferences) this.sharedPrefs$delegate.getValue();
    }

    private final String getStringValue(XmlPullParser xmlPullParser, String str, String str2) {
        String value = getValue(xmlPullParser, str);
        return value != null ? value : str2;
    }

    public static /* synthetic */ String getStringValue$default(DataParser dataParser, XmlPullParser xmlPullParser, String str, String str2, int i6, Object obj) {
        if ((i6 & 2) != 0) {
            str2 = "";
        }
        return dataParser.getStringValue(xmlPullParser, str, str2);
    }

    private final String getValue(XmlPullParser xmlPullParser, String str) {
        String attributeValue = xmlPullParser.getAttributeValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", str);
        return attributeValue == null ? xmlPullParser.getAttributeValue(null, str) : attributeValue;
    }

    private final int getWorkspaceLayoutId() {
        return (this.isFoldableModel && this.spaceInfo.isEasySpace()) ? getXmlIdentifier(ModeType.FOLDABLE_EASY.fullFileName()) : getXmlIdentifier(this.mode.fullFileName());
    }

    private final int getXmlIdentifier(String str) {
        return this.context.getResources().getIdentifier(str, "xml", this.context.getPackageName());
    }

    private final void initAppsFileName() {
        String lowerCase;
        if (isKnoxMode()) {
            lowerCase = ParserConstants.DEFAULT_APPS_KNOX_LAYOUT.toLowerCase(Locale.ROOT);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        } else {
            lowerCase = ParserConstants.DEFAULT_APPS_LAYOUT.toLowerCase(Locale.ROOT);
            k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        }
        this.fileName = lowerCase;
        LogTagBuildersKt.info(this, "initAppsFileName : " + lowerCase);
    }

    private final void initFrontWorkspaceFileName() {
        String strFullFileName = this.frontMode.fullFileName();
        this.fileName = strFullFileName;
        if (strFullFileName == null) {
            k.Z("fileName");
            throw null;
        }
        LogTagBuildersKt.info(this, "initFrontWorkspaceFileName : " + strFullFileName);
    }

    private final void initWorkspaceFileName() {
        String strFullFileName = this.mode.fullFileName();
        this.fileName = strFullFileName;
        if (strFullFileName == null) {
            k.Z("fileName");
            throw null;
        }
        LogTagBuildersKt.info(this, "initWorkspaceFileName : " + strFullFileName);
    }

    private final int insertItemGroupWithNewId(String str, int i6, int i10, DisplayType displayType) {
        if (this.loadPostPositionOnly) {
            return -1;
        }
        int newHoneyGroupId = this.dataSource.getNewHoneyGroupId();
        StringBuilder sbU = android.support.v4.media.e.u("insertItemGroupWithNewId : ", str, ", ", i6, ", ");
        sbU.append(i10);
        sbU.append(", ");
        sbU.append(displayType);
        LogTagBuildersKt.debug(this, sbU.toString());
        this.dataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, str, i6, null, 0, 0, i10, displayType, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
        return newHoneyGroupId;
    }

    public static /* synthetic */ int insertItemGroupWithNewId$default(DataParser dataParser, String str, int i6, int i10, DisplayType displayType, int i11, Object obj) {
        if ((i11 & 4) != 0) {
            i10 = 0;
        }
        if ((i11 & 8) != 0) {
            displayType = DisplayType.MAIN;
        }
        return dataParser.insertItemGroupWithNewId(str, i6, i10, displayType);
    }

    private final MultiDisplayPosition insertMultiDisplayPosition(int i6, ContainerType containerType) {
        MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(this.dataSource.getNewMultiDisplayPositionId(), i6, DisplayType.COVER, containerType, 0, 0, 0, 0, 240, null);
        this.dataSource.insertMultiDisplayPosition(multiDisplayPosition);
        return multiDisplayPosition;
    }

    private final boolean isKnoxMode() {
        return ((Boolean) this.isKnoxMode$delegate.getValue()).booleanValue();
    }

    private final boolean isLoading(XmlPullParser xmlPullParser, int i6) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        return (next != 3 || xmlPullParser.getDepth() > i6) && next != 1;
    }

    private final boolean isTabletDevice() {
        String str = SemSystemProperties.get("ro.build.characteristics");
        k.l(str, "get(\"ro.build.characteristics\")");
        return dn.n.h0(str, EternalContract.DEVICE_TYPE_TABLET, false);
    }

    private final boolean isXmlFileExist(String str) {
        return new File(getFilePath(str)).exists();
    }

    private final String makeStringForIntent(List<String> list, String str) {
        StringBuilder sb2 = new StringBuilder();
        if (list != null) {
            sb2.append(list.size());
            sb2.append(";");
        }
        boolean zIsEmpty = TextUtils.isEmpty(str);
        Object obj = str;
        if (zIsEmpty) {
            obj = 3;
        }
        sb2.append(obj);
        sb2.append(";");
        if (list != null) {
            Iterator<String> it = list.iterator();
            while (it.hasNext()) {
                sb2.append(it.next());
                sb2.append(PairAppsItem.DELIMITER_USER_ID);
                sb2.append(UserHandle.semGetUserId(Process.myUid()));
                sb2.append(";");
            }
        }
        String string = sb2.toString();
        k.l(string, "stringBuilder.toString()");
        return string;
    }

    private final void nextUntilTagStartOrEnd(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int next;
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                return;
            }
        } while (next != 1);
    }

    /*  JADX ERROR: Types fix failed
        jadx.core.utils.exceptions.JadxRuntimeException: Type update failed for variable: r15v1 ??, new type: boolean
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:109)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:59)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryPossibleTypes(FixTypesVisitor.java:186)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.deduceType(FixTypesVisitor.java:245)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryDeduceTypes(FixTypesVisitor.java:224)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
        Caused by: java.lang.NullPointerException: Cannot invoke "jadx.core.dex.instructions.args.InsnArg.getType()" because "arg" is null
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.verifyType(TypeUpdate.java:210)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.queueTypeUpdate(TypeUpdate.java:171)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.sameFirstArgListener(TypeUpdate.java:454)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.requestUpdate(TypeUpdate.java:310)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.runUpdate(TypeUpdate.java:124)
        	at jadx.core.dex.visitors.typeinference.TypeUpdate.apply(TypeUpdate.java:91)
        	... 5 more
        */
    private final void parseAppWidget(org.xmlpull.v1.XmlPullParser r59, int r60, com.honeyspace.sdk.database.field.DisplayType r61, android.appwidget.AppWidgetHost r62) {
        /*
            Method dump skipped, instruction units count: 411
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.parser.DataParser.parseAppWidget(org.xmlpull.v1.XmlPullParser, int, com.honeyspace.sdk.database.field.DisplayType, android.appwidget.AppWidgetHost):void");
    }

    private final void parseApps() throws XmlPullParserException, IOException {
        int i6;
        Collection collectionS0;
        int i10;
        int newHoneyId;
        XmlPullParser xmlPullParser = this.appsXmlParser;
        if (xmlPullParser == null) {
            k.Z("appsXmlParser");
            throw null;
        }
        nextUntilTagStartOrEnd(xmlPullParser);
        XmlPullParser xmlPullParser2 = this.appsXmlParser;
        if (xmlPullParser2 == null) {
            k.Z("appsXmlParser");
            throw null;
        }
        int depth = xmlPullParser2.getDepth();
        int iInsertItemGroupWithNewId$default = insertItemGroupWithNewId$default(this, HoneyType.APP_SCREEN.getType(), -10, 0, null, 12, null);
        HoneyType honeyType = HoneyType.APPLIST;
        int iInsertItemGroupWithNewId$default2 = insertItemGroupWithNewId$default(this, honeyType.getType(), iInsertItemGroupWithNewId$default, 0, null, 12, null);
        int iInsertItemGroupWithNewId$default3 = (!this.isFoldableModel || this.loadPostPositionOnly) ? -1 : insertItemGroupWithNewId$default(this, honeyType.getType(), iInsertItemGroupWithNewId$default, 0, DisplayType.COVER, 4, null);
        int i11 = 0;
        while (true) {
            XmlPullParser xmlPullParser3 = this.appsXmlParser;
            if (xmlPullParser3 == null) {
                k.Z("appsXmlParser");
                throw null;
            }
            if (!isLoading(xmlPullParser3, depth)) {
                return;
            }
            XmlPullParser xmlPullParser4 = this.appsXmlParser;
            if (xmlPullParser4 == null) {
                k.Z("appsXmlParser");
                throw null;
            }
            if (xmlPullParser4.getEventType() == 2) {
                XmlPullParser xmlPullParser5 = this.appsXmlParser;
                if (xmlPullParser5 == null) {
                    k.Z("appsXmlParser");
                    throw null;
                }
                String name = xmlPullParser5.getName();
                if (name != null) {
                    int iHashCode = name.hashCode();
                    if (iHashCode == -1610093146) {
                        i6 = i11;
                        if (name.equals(ParserConstants.TAG_APPS_GRID_INFO) && this.mode != ModeType.EASY && !this.loadPostPositionOnly) {
                            XmlPullParser xmlPullParser6 = this.appsXmlParser;
                            if (xmlPullParser6 == null) {
                                k.Z("appsXmlParser");
                                throw null;
                            }
                            String stringValue$default = getStringValue$default(this, xmlPullParser6, ParserConstants.ATTR_GRID_DEFAULT, null, 2, null);
                            if (stringValue$default.length() > 0) {
                                try {
                                    List listA = new dn.f("x").a(stringValue$default);
                                    if (!listA.isEmpty()) {
                                        ListIterator listIterator = listA.listIterator(listA.size());
                                        while (true) {
                                            if (!listIterator.hasPrevious()) {
                                                collectionS0 = o.f18313e;
                                                break;
                                            } else {
                                                if (!(((String) listIterator.previous()).length() == 0)) {
                                                    collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                                                    break;
                                                }
                                            }
                                        }
                                    } else {
                                        collectionS0 = o.f18313e;
                                        break;
                                    }
                                    String[] strArr = (String[]) collectionS0.toArray(new String[0]);
                                    Integer numValueOf = Integer.valueOf(strArr[0]);
                                    Integer numValueOf2 = Integer.valueOf(strArr[1]);
                                    k.l(numValueOf, "cols");
                                    int iIntValue = numValueOf.intValue();
                                    k.l(numValueOf2, "rows");
                                    setAppsGridInfo(iIntValue, numValueOf2.intValue());
                                } catch (Exception e3) {
                                    LogTagBuildersKt.warn(this, "write default appsGrid exception : " + e3);
                                }
                            }
                        }
                        i11 = i6;
                    } else if (iHashCode != -1268966290) {
                        if (iHashCode == 1050790300 && name.equals(ParserConstants.TAG_FAVORITE)) {
                            parseAppsChild(iInsertItemGroupWithNewId$default2, iInsertItemGroupWithNewId$default3, i11);
                            i11++;
                        }
                    } else if (name.equals(ParserConstants.TAG_FOLDER)) {
                        XmlPullParser xmlPullParser7 = this.appsXmlParser;
                        if (xmlPullParser7 == null) {
                            k.Z("appsXmlParser");
                            throw null;
                        }
                        int intValue$default = getIntValue$default(this, xmlPullParser7, ParserConstants.ATTR_SCREEN, 0, 2, null);
                        XmlPullParser xmlPullParser8 = this.appsXmlParser;
                        if (xmlPullParser8 == null) {
                            k.Z("appsXmlParser");
                            throw null;
                        }
                        String stringValue$default2 = getStringValue$default(this, xmlPullParser8, "title", null, 2, null);
                        if (this.loadPostPositionOnly) {
                            i10 = i11;
                            newHoneyId = -1;
                        } else {
                            newHoneyId = this.dataSource.getNewHoneyId();
                            i10 = i11 + 1;
                            HoneyDataSource honeyDataSource = this.dataSource;
                            ContainerType containerType = ContainerType.ITEM_GROUP;
                            int i12 = i11;
                            honeyDataSource.insertItem(new ItemData(newHoneyId, ItemType.FOLDER, stringValue$default2, null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, i12, null, 0, 0, containerType, getPageId$default(this, iInsertItemGroupWithNewId$default2, intValue$default, null, null, 12, null), 0.0f, 0.0f, 0.0f, null, 0, 131006456, null));
                            if (this.isFoldableModel) {
                                HoneyDataSource honeyDataSource2 = this.dataSource;
                                honeyDataSource2.insertMultiDisplayPosition(new MultiDisplayPosition(honeyDataSource2.getNewMultiDisplayPositionId(), newHoneyId, null, containerType, getPageId$default(this, iInsertItemGroupWithNewId$default3, intValue$default, DisplayType.COVER, null, 8, null), 0, 0, i12, 100, null));
                            }
                        }
                        XmlPullParser xmlPullParser9 = this.appsXmlParser;
                        if (xmlPullParser9 == null) {
                            k.Z("appsXmlParser");
                            throw null;
                        }
                        String stringValue$default3 = getStringValue$default(this, xmlPullParser9, ParserConstants.ATTR_POST_POSITION, null, 2, null);
                        XmlPullParser xmlPullParser10 = this.appsXmlParser;
                        if (xmlPullParser10 == null) {
                            k.Z("appsXmlParser");
                            throw null;
                        }
                        parseFolder(xmlPullParser10, newHoneyId, stringValue$default2, intValue$default, -1, -1, stringValue$default3);
                        i11 = i10;
                    }
                }
            }
            i6 = i11;
            i11 = i6;
        }
    }

    private final void parseAppsChild(int i6, int i10, int i11) {
        if (this.loadPostPositionOnly) {
            return;
        }
        XmlPullParser xmlPullParser = this.appsXmlParser;
        if (xmlPullParser == null) {
            k.Z("appsXmlParser");
            throw null;
        }
        int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
        XmlPullParser xmlPullParser2 = this.appsXmlParser;
        if (xmlPullParser2 == null) {
            k.Z("appsXmlParser");
            throw null;
        }
        String stringValue$default = getStringValue$default(this, xmlPullParser2, ParserConstants.ATTR_PACKAGE_NAME, null, 2, null);
        XmlPullParser xmlPullParser3 = this.appsXmlParser;
        if (xmlPullParser3 == null) {
            k.Z("appsXmlParser");
            throw null;
        }
        PromisedItem promisedItemInfo = getPromisedItemInfo(stringValue$default, getStringValue$default(this, xmlPullParser3, ParserConstants.ATTR_CLASS_NAME, null, 2, null));
        if (promisedItemInfo.isValid()) {
            String strFlattenToShortString = promisedItemInfo.flattenToShortString(stringValue$default);
            XmlPullParser xmlPullParser4 = this.appsXmlParser;
            if (xmlPullParser4 == null) {
                k.Z("appsXmlParser");
                throw null;
            }
            HiddenType hiddenValue = getHiddenValue(getStringValue$default(this, xmlPullParser4, ParserConstants.ATTR_HIDDEN, null, 2, null));
            int newHoneyId = this.dataSource.getNewHoneyId();
            HoneyDataSource honeyDataSource = this.dataSource;
            ContainerType containerType = ContainerType.ITEM_GROUP;
            honeyDataSource.insertItem(new ItemData(newHoneyId, ItemType.APP, promisedItemInfo.getTitle(), null, strFlattenToShortString, 0, promisedItemInfo.getIcon(), null, null, 0, 0, 0, promisedItemInfo.getState().getState(), hiddenValue, 0, 0, i11, null, 0, 0, containerType, getPageId$default(this, i6, intValue$default, null, hiddenValue, 4, null), 0.0f, 0.0f, 0.0f, null, 0, 130994088, null));
            if (this.isFoldableModel) {
                HoneyDataSource honeyDataSource2 = this.dataSource;
                int newMultiDisplayPositionId = honeyDataSource2.getNewMultiDisplayPositionId();
                DisplayType displayType = DisplayType.COVER;
                honeyDataSource2.insertMultiDisplayPosition(new MultiDisplayPosition(newMultiDisplayPositionId, newHoneyId, displayType, containerType, getPageId(i10, intValue$default, displayType, hiddenValue), 0, 0, i11, 96, null));
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:45:0x0119  */
    /* JADX WARN: Code duplicated, block: B:47:0x0126  */
    /* JADX WARN: Code duplicated, block: B:49:0x012d  */
    /* JADX WARN: Code duplicated, block: B:58:0x016b  */
    /* JADX WARN: Code duplicated, block: B:61:0x018d  */
    /* JADX WARN: Code duplicated, block: B:63:0x019b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:64:0x019c  */
    /* JADX WARN: Code duplicated, block: B:67:0x01a5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:68:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:71:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:74:0x01c4  */
    /* JADX WARN: Code duplicated, block: B:78:0x01f9  */
    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    /* JADX WARN: Code duplicated, block: B:81:0x0200  */
    /* JADX WARN: Code duplicated, block: B:83:0x0204  */
    /* JADX WARN: Code duplicated, block: B:85:0x020a  */
    /* JADX WARN: Code duplicated, block: B:88:0x021a  */
    /* JADX WARN: Code duplicated, block: B:92:0x0237 A[LOOP:1: B:90:0x0231->B:92:0x0237, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:95:0x01ed A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:97:0x01be A[SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:74:0x01c4, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r14v3 */
    /* JADX WARN: Type inference failed for: r14v4, types: [boolean] */
    /* JADX WARN: Type inference failed for: r14v6 */
    /* JADX WARN: Type inference failed for: r14v7 */
    public final Object parseDefaultData(Continuation<? super n> continuation) throws XmlPullParserException, IOException {
        C02901 c02901;
        int i6;
        ?? r14;
        DataParser dataParser;
        int i10;
        int i11;
        boolean z2;
        int home;
        Iterator it;
        int acrossWorkspacePageId;
        DataParser dataParser2 = this;
        if (continuation instanceof C02901) {
            c02901 = (C02901) continuation;
            int i12 = c02901.label;
            if ((i12 & Integer.MIN_VALUE) != 0) {
                c02901.label = i12 - Integer.MIN_VALUE;
            } else {
                c02901 = dataParser2.new C02901(continuation);
            }
        } else {
            c02901 = dataParser2.new C02901(continuation);
        }
        Object objMigrate = c02901.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i13 = c02901.label;
        n nVar = n.f17980a;
        if (i13 != 0) {
            if (i13 == 1) {
                dataParser2 = (DataParser) c02901.L$0;
                uh.a.l0(objMigrate);
            } else {
                if (i13 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                i11 = c02901.I$1;
                i10 = c02901.I$0;
                dataParser = (DataParser) c02901.L$0;
                uh.a.l0(objMigrate);
            }
            if (((Boolean) objMigrate).booleanValue()) {
                dataParser.parseSpaceLayout(dataParser.spaceLayoutXmlParser);
                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    dataParser.dataSanitizer.updateWrongContainerItemsForFold(true);
                }
                return nVar;
            }
            dataParser.omcOperator.loadOmcIfNecessary(dataParser.context);
            dataParser.autoInstallsLayout.loadAutoInstall();
            dataParser.installingPackages = dataParser.updateInstallPackage();
            r14 = i11;
            dataParser2 = dataParser;
            i6 = i10;
            if (dataParser2.loadPostPositionOnly && (!dataParser2.dataSource.getAllScreens().isEmpty())) {
                return nVar;
            }
            dataParser2.initWorkspaceFileName();
            dataParser2.workspaceXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getWorkspaceLayoutId());
            if (dataParser2.isFoldableModel) {
                dataParser2.initFrontWorkspaceFileName();
                dataParser2.frontWorkspaceXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getFrontWorkspaceLayoutId());
            }
            dataParser2.initAppsFileName();
            dataParser2.appsXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getAppLayoutId());
            if (dataParser2.loadPostPositionOnly) {
                z2 = true;
            } else {
                z2 = true;
                if (!dataParser2.dataSource.getAllScreens().isEmpty()) {
                    return nVar;
                }
            }
            home = dataParser2.parseHome();
            if (dataParser2.isFoldableModel) {
                if (i6 != 0) {
                    dataParser2.syncFoldableHomeOnlyItemsForPair = z2;
                }
                dataParser2.parseFrontHome(home);
                if (i6 != 0) {
                    acrossWorkspacePageId = dataParser2.getAcrossWorkspacePageId(DisplayType.COVER);
                    for (Map.Entry<String, MultiDisplayPosition> entry : dataParser2.foldableHomeOnlyItemsForPair.entrySet()) {
                        LogTagBuildersKt.info(dataParser2, "remained foldableHomeOnlyItemsForPair - " + entry.getValue());
                        if (entry.getValue().getContainerType() == ContainerType.ITEM_GROUP) {
                            entry.getValue().setContainerId(acrossWorkspacePageId);
                        }
                    }
                }
            }
            if (i6 == 0) {
                dataParser2.parseApps();
            }
            if (dataParser2.loadPostPositionOnly) {
                dataParser2.loadPostPositionOnly = false;
                return nVar;
            }
            if (dataParser2.mode != ModeType.DEX) {
                dataParser2.parseSearch();
            }
            dataParser2.parseSpaceLayout(dataParser2.spaceLayoutXmlParser);
            dataParser2.spaceInfo.setFirstLoading(true);
            if (r14 == 0) {
                dataParser2.getSharedPrefs().edit().remove(ChangeMessage.KEY_PREF_ALREADY_COMPLETED).apply();
            }
            it = dataParser2.externalFiles.iterator();
            while (it.hasNext()) {
                new File((String) it.next()).delete();
            }
            return nVar;
        }
        uh.a.l0(objMigrate);
        CoroutineDispatcher coroutineDispatcher = dataParser2.ioDispatcher;
        C02912 c02912 = dataParser2.new C02912(null);
        c02901.L$0 = dataParser2;
        c02901.label = 1;
        if (BuildersKt.withContext(coroutineDispatcher, c02912, c02901) == coroutine_suspended) {
            return coroutine_suspended;
        }
        dataParser2.reloadPostPosition(dataParser2.dataSource.getAllHoneyGroupData().isEmpty());
        LogTagBuildersKt.infoToFile$default(dataParser2, dataParser2.context, dataParser2.scope, "fillDefaultData - mode:" + dataParser2.mode + ", frontMode:" + dataParser2.frontMode + ", postPositionOnly: " + dataParser2.loadPostPositionOnly, null, 8, null);
        if (BnrUtils.INSTANCE.needToRestoreHidden(dataParser2.context)) {
            dataParser2.deleteAndAddHiddenApps();
        }
        if (!dataParser2.loadPostPositionOnly) {
            dataParser2.dataSanitizer.sanitize();
            if (!dataParser2.dataSource.getAllScreens().isEmpty()) {
                return nVar;
            }
        }
        ModeType modeType = dataParser2.mode;
        i6 = modeType == ModeType.HOME_ONLY ? 1 : 0;
        boolean z3 = modeType == ModeType.EASY;
        if (modeType == ModeType.DEX || dataParser2.loadPostPositionOnly) {
            r14 = z3;
        } else {
            boolean z9 = z3;
            LegacyDbMigrator legacyDbMigrator = new LegacyDbMigrator(dataParser2.context, dataParser2.dataSource, dataParser2.preference, dataParser2.commonSettingsDataSource, i6, z9, dataParser2.defaultDispatcher, dataParser2.ioDispatcher, dataParser2.scope, dataParser2.dbDispatcher);
            c02901.L$0 = dataParser2;
            c02901.I$0 = i6;
            c02901.I$1 = z9 ? 1 : 0;
            c02901.label = 2;
            objMigrate = legacyDbMigrator.migrate(c02901);
            if (objMigrate == coroutine_suspended) {
                return coroutine_suspended;
            }
            dataParser = dataParser2;
            i10 = i6;
            i11 = z9 ? 1 : 0;
            if (((Boolean) objMigrate).booleanValue()) {
                dataParser.parseSpaceLayout(dataParser.spaceLayoutXmlParser);
                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    dataParser.dataSanitizer.updateWrongContainerItemsForFold(true);
                }
                return nVar;
            }
            dataParser.omcOperator.loadOmcIfNecessary(dataParser.context);
            dataParser.autoInstallsLayout.loadAutoInstall();
            dataParser.installingPackages = dataParser.updateInstallPackage();
            r14 = i11;
            dataParser2 = dataParser;
            i6 = i10;
        }
        if (dataParser2.loadPostPositionOnly) {
        }
        dataParser2.initWorkspaceFileName();
        dataParser2.workspaceXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getWorkspaceLayoutId());
        if (dataParser2.isFoldableModel) {
            dataParser2.initFrontWorkspaceFileName();
            dataParser2.frontWorkspaceXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getFrontWorkspaceLayoutId());
        }
        dataParser2.initAppsFileName();
        dataParser2.appsXmlParser = dataParser2.getParser(dataParser2.context, dataParser2.getAppLayoutId());
        if (dataParser2.loadPostPositionOnly) {
            z2 = true;
            if (!dataParser2.dataSource.getAllScreens().isEmpty()) {
                return nVar;
            }
        } else {
            z2 = true;
        }
        home = dataParser2.parseHome();
        if (dataParser2.isFoldableModel) {
            if (i6 != 0) {
                dataParser2.syncFoldableHomeOnlyItemsForPair = z2;
            }
            dataParser2.parseFrontHome(home);
            if (i6 != 0) {
                acrossWorkspacePageId = dataParser2.getAcrossWorkspacePageId(DisplayType.COVER);
                while (r2.hasNext()) {
                    LogTagBuildersKt.info(dataParser2, "remained foldableHomeOnlyItemsForPair - " + entry.getValue());
                    if (entry.getValue().getContainerType() == ContainerType.ITEM_GROUP) {
                        entry.getValue().setContainerId(acrossWorkspacePageId);
                    }
                }
            }
        }
        if (i6 == 0) {
            dataParser2.parseApps();
        }
        if (dataParser2.loadPostPositionOnly) {
            dataParser2.loadPostPositionOnly = false;
            return nVar;
        }
        if (dataParser2.mode != ModeType.DEX) {
            dataParser2.parseSearch();
        }
        dataParser2.parseSpaceLayout(dataParser2.spaceLayoutXmlParser);
        dataParser2.spaceInfo.setFirstLoading(true);
        if (r14 == 0) {
            dataParser2.getSharedPrefs().edit().remove(ChangeMessage.KEY_PREF_ALREADY_COMPLETED).apply();
        }
        it = dataParser2.externalFiles.iterator();
        while (it.hasNext()) {
            new File((String) it.next()).delete();
        }
        return nVar;
    }

    private final void parseFolder(XmlPullParser xmlPullParser, int i6, String str, int i10, int i11, int i12, String str2) {
        int depth = xmlPullParser.getDepth();
        while (isLoading(xmlPullParser, depth)) {
            if (xmlPullParser.getEventType() == 2) {
                String name = xmlPullParser.getName();
                if (k.d(name, ParserConstants.TAG_FAVORITE)) {
                    parseFolderFavorite(xmlPullParser, depth, i6, str, i10, i11, i12, str2);
                } else if (k.d(name, ParserConstants.TAG_PAIRAPPS)) {
                    parsePairAppsShortcut(xmlPullParser, depth, ContainerType.FOLDER, i6, getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null));
                }
            }
        }
    }

    private final void parseFolderFavorite(XmlPullParser xmlPullParser, int i6, int i10, String str, int i11, int i12, int i13, String str2) {
        String str3;
        int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
        String stringValue$default = getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME, null, 2, null);
        PromisedItem promisedItemInfo = getPromisedItemInfo(stringValue$default, getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME, null, 2, null));
        if (promisedItemInfo.isValid()) {
            String className = promisedItemInfo.getClassName();
            if (className == null) {
                className = "";
            }
            String strFlattenToShortString = promisedItemInfo.flattenToShortString(stringValue$default);
            String name = xmlPullParser.getName();
            int depth = xmlPullParser.getDepth();
            StringBuilder sbU = android.support.v4.media.e.u("tag ", name, " depth = ", i6, " ");
            sbU.append(depth);
            LogTagBuildersKt.debug(this, sbU.toString());
            if (this.loadPostPositionOnly) {
                str3 = stringValue$default;
            } else {
                if (this.syncFoldableHomeOnlyItemsForPair) {
                    MultiDisplayPosition multiDisplayPairItem = getMultiDisplayPairItem(strFlattenToShortString, ContainerType.FOLDER);
                    if (multiDisplayPairItem != null) {
                        multiDisplayPairItem.setContainerId(i10);
                        multiDisplayPairItem.setRank(intValue$default);
                        this.dataSource.updateMultiDisplayPosition(multiDisplayPairItem);
                        return;
                    }
                    return;
                }
                str3 = stringValue$default;
                ContainerType containerType = ContainerType.FOLDER;
                ItemData itemData = new ItemData(this.dataSource.getNewHoneyId(), ItemType.APP, promisedItemInfo.getTitle(), null, strFlattenToShortString, 0, promisedItemInfo.getIcon(), null, null, 0, 0, 0, promisedItemInfo.getState().getState(), null, 0, 0, intValue$default, null, 0, 0, containerType, i10, 0.0f, 0.0f, 0.0f, null, 0, 131002280, null);
                this.dataSource.insertItem(itemData);
                if (this.needInsertMultiDisplayPositionForHomeOnly) {
                    this.foldableHomeOnlyItemsForPair.put(strFlattenToShortString, insertMultiDisplayPosition(itemData.getId(), containerType));
                } else {
                    XmlPullParser xmlPullParser2 = this.appsXmlParser;
                    if (xmlPullParser2 == null) {
                        k.Z("appsXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser2) && this.isFoldableModel) {
                        insertMultiDisplayPosition(itemData.getId(), containerType);
                    }
                }
            }
            if (this.mode != ModeType.DEX && k.d(ParserConstants.VALUE_TRUE, str2) && promisedItemInfo.getState() == IconState.NONE) {
                if (this.loadPostPositionOnly || checkActivityInfo(str3, className) == null) {
                    XmlPullParser xmlPullParser3 = this.appsXmlParser;
                    if (xmlPullParser3 == null) {
                        k.Z("appsXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser3)) {
                        this.postPositionDataSource.insert(new PostPositionAppsData(strFlattenToShortString, true, str, i11, false, 16, null));
                        if (this.loadPostPositionOnly) {
                            this.applistPostPositionOperator.writeFolderIdToPreference(str, i10);
                            return;
                        }
                        return;
                    }
                    XmlPullParser xmlPullParser4 = this.workspaceXmlParser;
                    if (xmlPullParser4 == null) {
                        k.Z("workspaceXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser4)) {
                        this.postPositionDataSource.insert(new PostPositionHomeData(strFlattenToShortString, 0, true, str, false, false, i11, i12, i13, 0, 0, null, null, false, 15920, null));
                        if (this.loadPostPositionOnly) {
                            this.workspacePostPositionOperator.writeFolderIdToPreference(str, i10, DisplayType.MAIN.getValue());
                            return;
                        }
                        return;
                    }
                    XmlPullParser xmlPullParser5 = this.frontWorkspaceXmlParser;
                    if (xmlPullParser5 == null) {
                        k.Z("frontWorkspaceXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser5)) {
                        this.postPositionDataSource.insert(new PostPositionFrontHomeData(strFlattenToShortString, 0, true, str, false, false, i11, i12, i13, 0, 0, null, null, false, 15920, null));
                        if (this.loadPostPositionOnly) {
                            this.workspacePostPositionOperator.writeFolderIdToPreference(str, i10, DisplayType.COVER.getValue());
                        }
                    }
                }
            }
        }
    }

    private final void parseFrontHome(int i6) throws XmlPullParserException, IOException {
        Collection collectionS0;
        XmlPullParser xmlPullParser = this.frontWorkspaceXmlParser;
        if (xmlPullParser == null) {
            k.Z("frontWorkspaceXmlParser");
            throw null;
        }
        nextUntilTagStartOrEnd(xmlPullParser);
        XmlPullParser xmlPullParser2 = this.frontWorkspaceXmlParser;
        if (xmlPullParser2 == null) {
            k.Z("frontWorkspaceXmlParser");
            throw null;
        }
        int depth = xmlPullParser2.getDepth();
        while (true) {
            XmlPullParser xmlPullParser3 = this.frontWorkspaceXmlParser;
            if (xmlPullParser3 == null) {
                k.Z("frontWorkspaceXmlParser");
                throw null;
            }
            if (!isLoading(xmlPullParser3, depth)) {
                return;
            }
            XmlPullParser xmlPullParser4 = this.frontWorkspaceXmlParser;
            if (xmlPullParser4 == null) {
                k.Z("frontWorkspaceXmlParser");
                throw null;
            }
            if (xmlPullParser4.getEventType() == 2) {
                XmlPullParser xmlPullParser5 = this.frontWorkspaceXmlParser;
                if (xmlPullParser5 == null) {
                    k.Z("frontWorkspaceXmlParser");
                    throw null;
                }
                String name = xmlPullParser5.getName();
                if (name == null) {
                    continue;
                } else {
                    int iHashCode = name.hashCode();
                    if (iHashCode != 3208415) {
                        if (iHashCode != 1099592658) {
                            if (iHashCode == 1214536467 && name.equals(ParserConstants.TAG_HOME_GRID_INFO) && this.mode != ModeType.EASY && !this.loadPostPositionOnly) {
                                XmlPullParser xmlPullParser6 = this.frontWorkspaceXmlParser;
                                if (xmlPullParser6 == null) {
                                    k.Z("frontWorkspaceXmlParser");
                                    throw null;
                                }
                                String stringValue$default = getStringValue$default(this, xmlPullParser6, ParserConstants.ATTR_GRID_DEFAULT, null, 2, null);
                                if (stringValue$default.length() > 0) {
                                    try {
                                        List listA = new dn.f("x").a(stringValue$default);
                                        if (!listA.isEmpty()) {
                                            ListIterator listIterator = listA.listIterator(listA.size());
                                            while (true) {
                                                if (!listIterator.hasPrevious()) {
                                                    collectionS0 = o.f18313e;
                                                    break;
                                                } else {
                                                    if (!(((String) listIterator.previous()).length() == 0)) {
                                                        collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                                                        break;
                                                    }
                                                }
                                            }
                                        } else {
                                            collectionS0 = o.f18313e;
                                            break;
                                        }
                                        String[] strArr = (String[]) collectionS0.toArray(new String[0]);
                                        Integer numValueOf = Integer.valueOf(strArr[0]);
                                        Integer numValueOf2 = Integer.valueOf(strArr[1]);
                                        k.l(numValueOf, "cols");
                                        int iIntValue = numValueOf.intValue();
                                        k.l(numValueOf2, "rows");
                                        setFrontHomeGridInfo(iIntValue, numValueOf2.intValue());
                                    } catch (Exception e3) {
                                        LogTagBuildersKt.info(this, "write default frontHomeGrid exception : " + e3);
                                    }
                                }
                            }
                        } else if (name.equals(ParserConstants.TAG_HOTSEAT)) {
                            XmlPullParser xmlPullParser7 = this.frontWorkspaceXmlParser;
                            if (xmlPullParser7 == null) {
                                k.Z("frontWorkspaceXmlParser");
                                throw null;
                            }
                            parseHotseatChild(xmlPullParser7, insertItemGroupWithNewId$default(this, HoneyType.HOTSEAT.getType(), i6, 0, DisplayType.COVER, 4, null));
                        } else {
                            continue;
                        }
                    } else if (name.equals("home")) {
                        XmlPullParser xmlPullParser8 = this.frontWorkspaceXmlParser;
                        if (xmlPullParser8 == null) {
                            k.Z("frontWorkspaceXmlParser");
                            throw null;
                        }
                        parseWorkspaceChild(xmlPullParser8, insertItemGroupWithNewId$default(this, HoneyType.WORKSPACE.getType(), i6, 0, DisplayType.COVER, 4, null));
                    } else {
                        continue;
                    }
                }
            }
        }
    }

    private final int parseHome() throws XmlPullParserException, IOException {
        Collection collectionS0;
        XmlPullParser xmlPullParser = this.workspaceXmlParser;
        if (xmlPullParser == null) {
            k.Z("workspaceXmlParser");
            throw null;
        }
        nextUntilTagStartOrEnd(xmlPullParser);
        XmlPullParser xmlPullParser2 = this.workspaceXmlParser;
        if (xmlPullParser2 == null) {
            k.Z("workspaceXmlParser");
            throw null;
        }
        int depth = xmlPullParser2.getDepth();
        int iInsertItemGroupWithNewId$default = insertItemGroupWithNewId$default(this, HoneyType.HOME_SCREEN.getType(), -10, 0, null, 12, null);
        while (true) {
            XmlPullParser xmlPullParser3 = this.workspaceXmlParser;
            if (xmlPullParser3 == null) {
                k.Z("workspaceXmlParser");
                throw null;
            }
            if (!isLoading(xmlPullParser3, depth)) {
                return iInsertItemGroupWithNewId$default;
            }
            XmlPullParser xmlPullParser4 = this.workspaceXmlParser;
            if (xmlPullParser4 == null) {
                k.Z("workspaceXmlParser");
                throw null;
            }
            if (xmlPullParser4.getEventType() == 2) {
                XmlPullParser xmlPullParser5 = this.workspaceXmlParser;
                if (xmlPullParser5 == null) {
                    k.Z("workspaceXmlParser");
                    throw null;
                }
                String name = xmlPullParser5.getName();
                if (name == null) {
                    continue;
                } else {
                    int iHashCode = name.hashCode();
                    if (iHashCode != 3208415) {
                        if (iHashCode != 1099592658) {
                            if (iHashCode == 1214536467 && name.equals(ParserConstants.TAG_HOME_GRID_INFO) && this.mode != ModeType.EASY && !this.loadPostPositionOnly) {
                                XmlPullParser xmlPullParser6 = this.workspaceXmlParser;
                                if (xmlPullParser6 == null) {
                                    k.Z("workspaceXmlParser");
                                    throw null;
                                }
                                String stringValue$default = getStringValue$default(this, xmlPullParser6, ParserConstants.ATTR_GRID_DEFAULT, null, 2, null);
                                if (stringValue$default.length() > 0) {
                                    try {
                                        List listA = new dn.f("x").a(stringValue$default);
                                        if (!listA.isEmpty()) {
                                            ListIterator listIterator = listA.listIterator(listA.size());
                                            while (true) {
                                                if (!listIterator.hasPrevious()) {
                                                    collectionS0 = o.f18313e;
                                                    break;
                                                }
                                                if (!(((String) listIterator.previous()).length() == 0)) {
                                                    collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                                                    break;
                                                }
                                            }
                                        } else {
                                            collectionS0 = o.f18313e;
                                            break;
                                        }
                                        String[] strArr = (String[]) collectionS0.toArray(new String[0]);
                                        Integer numValueOf = Integer.valueOf(strArr[0]);
                                        Integer numValueOf2 = Integer.valueOf(strArr[1]);
                                        k.l(numValueOf, "cols");
                                        int iIntValue = numValueOf.intValue();
                                        k.l(numValueOf2, "rows");
                                        setHomeGridInfo(iIntValue, numValueOf2.intValue());
                                    } catch (Exception e3) {
                                        LogTagBuildersKt.info(this, "write default homeGrid exception : " + e3);
                                    }
                                }
                            }
                        } else if (name.equals(ParserConstants.TAG_HOTSEAT)) {
                            XmlPullParser xmlPullParser7 = this.workspaceXmlParser;
                            if (xmlPullParser7 == null) {
                                k.Z("workspaceXmlParser");
                                throw null;
                            }
                            parseHotseatChild(xmlPullParser7, insertItemGroupWithNewId$default(this, HoneyType.HOTSEAT.getType(), iInsertItemGroupWithNewId$default, 0, null, 12, null));
                        } else {
                            continue;
                        }
                    } else if (name.equals("home")) {
                        XmlPullParser xmlPullParser8 = this.workspaceXmlParser;
                        if (xmlPullParser8 == null) {
                            k.Z("workspaceXmlParser");
                            throw null;
                        }
                        parseWorkspaceChild(xmlPullParser8, insertItemGroupWithNewId$default(this, HoneyType.WORKSPACE.getType(), iInsertItemGroupWithNewId$default, 0, null, 12, null));
                    } else {
                        continue;
                    }
                }
            }
        }
    }

    private final void parseHotseatChild(XmlPullParser xmlPullParser, int i6) {
        String name;
        if (this.loadPostPositionOnly) {
            return;
        }
        LogTagBuildersKt.info(this, "parseHotseatChild, container = " + i6);
        int depth = xmlPullParser.getDepth();
        XmlPullParser xmlPullParser2 = xmlPullParser;
        while (isLoading(xmlPullParser2, depth)) {
            if (xmlPullParser.getEventType() != 2 || (name = xmlPullParser.getName()) == null) {
                xmlPullParser2 = xmlPullParser;
            } else {
                int iHashCode = name.hashCode();
                if (iHashCode != -1268966290) {
                    if (iHashCode != 929116236) {
                        if (iHashCode == 1050790300 && name.equals(ParserConstants.TAG_FAVORITE)) {
                            parseHotseatFavorite(xmlPullParser, i6);
                        }
                    } else if (name.equals(ParserConstants.TAG_PAIRAPPS)) {
                        parsePairAppsShortcut(xmlPullParser, depth, ContainerType.ITEM_GROUP, i6, getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null));
                    }
                } else if (name.equals(ParserConstants.TAG_FOLDER)) {
                    int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
                    String stringValue$default = getStringValue$default(this, xmlPullParser, "title", null, 2, null);
                    int newHoneyId = this.dataSource.getNewHoneyId();
                    this.dataSource.insertItem(new ItemData(newHoneyId, ItemType.FOLDER, stringValue$default, null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, intValue$default, null, 0, 0, ContainerType.ITEM_GROUP, i6, 0.0f, 0.0f, 0.0f, null, 0, 130220024, null));
                    parseFolder(xmlPullParser, newHoneyId, stringValue$default, -1, -1, -1, "false");
                    xmlPullParser2 = xmlPullParser;
                    depth = depth;
                }
            }
        }
    }

    private final void parseHotseatFavorite(XmlPullParser xmlPullParser, int i6) {
        int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
        String stringValue$default = getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME, null, 2, null);
        PromisedItem promisedItemInfo = getPromisedItemInfo(stringValue$default, getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME, null, 2, null));
        if (promisedItemInfo.isValid()) {
            String strFlattenToShortString = promisedItemInfo.flattenToShortString(stringValue$default);
            LogTagBuildersKt.info(this, "hotseat app " + strFlattenToShortString + ", " + i6);
            if (this.syncFoldableHomeOnlyItemsForPair) {
                MultiDisplayPosition multiDisplayPairItem = getMultiDisplayPairItem(strFlattenToShortString, ContainerType.ITEM_GROUP);
                if (multiDisplayPairItem != null) {
                    multiDisplayPairItem.setContainerId(i6);
                    multiDisplayPairItem.setRank(intValue$default);
                    this.dataSource.updateMultiDisplayPosition(multiDisplayPairItem);
                    return;
                }
                return;
            }
            ContainerType containerType = ContainerType.ITEM_GROUP;
            ItemData itemData = new ItemData(this.dataSource.getNewHoneyId(), ItemType.APP, promisedItemInfo.getTitle(), null, strFlattenToShortString, 0, promisedItemInfo.getIcon(), null, null, 0, 0, 0, promisedItemInfo.getState().getState(), null, 0, 0, intValue$default, null, 0, 0, containerType, i6, 0.0f, 0.0f, 0.0f, null, 0, 131002280, null);
            this.dataSource.insertItem(itemData);
            if (this.needInsertMultiDisplayPositionForHomeOnly) {
                this.foldableHomeOnlyItemsForPair.put(strFlattenToShortString, insertMultiDisplayPosition(itemData.getId(), containerType));
            }
        }
    }

    private final void parseItemGroupLayout(ItemGroupData itemGroupData, XmlPullParser xmlPullParser) {
        float f10 = 0.0f;
        itemGroupData.setPositionData(new HoneyPositionData(getFloatValue$default(this, xmlPullParser, ExternalMethodEvent.POSITION_X, 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, ExternalMethodEvent.POSITION_Y, 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "width", 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "height", 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "marginLeft", 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "marginTop", 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "marginRight", 0.0f, 2, null), getFloatValue$default(this, xmlPullParser, "marginBottom", 0.0f, 2, null), 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, f10, f10, 65280, (f) null));
    }

    private final void parsePairAppsShortcut(XmlPullParser xmlPullParser, int i6, ContainerType containerType, int i10, int i11) {
        if (this.loadPostPositionOnly) {
            return;
        }
        List<String> listD0 = dn.n.D0(getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_COMPONENTS, null, 2, null), new String[]{";"});
        int intValue$default = getIntValue$default(this, xmlPullParser, "x", 0, 2, null);
        int intValue$default2 = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_Y, 0, 2, null);
        Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(makeStringForIntent(listD0, getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_ORIENTATION, null, 2, null))));
        String name = xmlPullParser.getName();
        int depth = xmlPullParser.getDepth();
        StringBuilder sbU = android.support.v4.media.e.u("tag ", name, " depth = ", i6, " ");
        sbU.append(depth);
        LogTagBuildersKt.debug(this, sbU.toString());
        HoneyDataSource honeyDataSource = this.dataSource;
        honeyDataSource.insertItem(new ItemData(honeyDataSource.getNewHoneyId(), ItemType.PAIR_APPS, null, intent.toUri(0), listD0.toString(), 0, null, null, null, 0, 0, 0, 0, null, 0, 0, i11, null, intValue$default, intValue$default2, containerType, i10, 0.0f, 0.0f, 0.0f, null, 0, 130220004, null));
    }

    private final void parseSearch() {
        insertItemGroupWithNewId$default(this, HoneyType.FINDER.getType(), -10, 0, null, 12, null);
    }

    private final void parseSkip(XmlPullParser xmlPullParser) throws XmlPullParserException {
        int depth = xmlPullParser.getDepth();
        while (isLoading(xmlPullParser, depth)) {
            xmlPullParser.getEventType();
        }
    }

    private final void parseSpaceLayout(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        nextUntilTagStartOrEnd(xmlPullParser);
        int depth = xmlPullParser.getDepth();
        while (isLoading(xmlPullParser, depth)) {
            if (xmlPullParser.getEventType() == 2) {
                ArrayList<DisplayType> arrayListQ = uh.a.Q(DisplayType.MAIN);
                if (this.isFoldableModel) {
                    arrayListQ.add(DisplayType.COVER);
                }
                for (DisplayType displayType : arrayListQ) {
                    HoneyDataSource honeyDataSource = this.dataSource;
                    String name = xmlPullParser.getName();
                    k.l(name, "parser.name");
                    List<ItemGroupData> honeyGroupData = honeyDataSource.getHoneyGroupData(name, displayType);
                    if (!honeyGroupData.isEmpty()) {
                        parseItemGroupLayout(honeyGroupData.get(0), xmlPullParser);
                        this.dataSource.updateItemGroup(honeyGroupData.get(0));
                    }
                }
            }
        }
    }

    private final void parseWorkspaceChild(XmlPullParser xmlPullParser, int i6) throws XmlPullParserException {
        String name;
        XmlPullParser xmlPullParser2;
        int i10;
        int i11;
        String str;
        int newHoneyId;
        XmlPullParser xmlPullParser3 = xmlPullParser;
        LogTagBuildersKt.info(this, "parseWorkspaceChild, workspace = " + i6);
        XmlPullParser xmlPullParser4 = this.workspaceXmlParser;
        if (xmlPullParser4 == null) {
            k.Z("workspaceXmlParser");
            throw null;
        }
        DisplayType displayType = k.d(xmlPullParser3, xmlPullParser4) ? DisplayType.MAIN : DisplayType.COVER;
        AppWidgetHost appWidgetHost = new AppWidgetHost(this.context, displayType == DisplayType.COVER ? HoneyAppWidgetHostHolderKt.COVER_HOST_ID : 1024);
        int depth = xmlPullParser.getDepth();
        while (isLoading(xmlPullParser3, depth)) {
            if (xmlPullParser.getEventType() == 2 && (name = xmlPullParser.getName()) != null) {
                switch (name.hashCode()) {
                    case -1775044699:
                        depth = depth;
                        if (name.equals(ParserConstants.TAG_APPWIDGET)) {
                            xmlPullParser2 = xmlPullParser;
                            parseAppWidget(xmlPullParser2, i6, displayType, appWidgetHost);
                            xmlPullParser3 = xmlPullParser2;
                        } else {
                            xmlPullParser3 = xmlPullParser;
                        }
                        depth = depth;
                        break;
                    case -1268966290:
                        if (name.equals(ParserConstants.TAG_FOLDER)) {
                            int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
                            String stringValue$default = getStringValue$default(this, xmlPullParser, "title", null, 2, null);
                            int intValue$default2 = getIntValue$default(this, xmlPullParser, "x", 0, 2, null);
                            int intValue$default3 = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_Y, 0, 2, null);
                            if (!this.loadPostPositionOnly) {
                                if (this.syncFoldableHomeOnlyItemsForPair) {
                                    MultiDisplayPosition multiDisplayPosition = this.foldableHomeOnlyItemsForPair.get(stringValue$default);
                                    if (multiDisplayPosition != null) {
                                        multiDisplayPosition.setContainerId(getPageId$default(this, i6, intValue$default, displayType, null, 8, null));
                                        multiDisplayPosition.setPosition(intValue$default2, intValue$default3);
                                        this.dataSource.updateMultiDisplayPosition(multiDisplayPosition);
                                        this.foldableHomeOnlyItemsForPair.remove(stringValue$default);
                                    }
                                    parseSkip(xmlPullParser);
                                } else {
                                    depth = depth;
                                    i11 = intValue$default3;
                                    newHoneyId = this.dataSource.getNewHoneyId();
                                    i10 = intValue$default2;
                                    ContainerType containerType = ContainerType.ITEM_GROUP;
                                    ItemData itemData = new ItemData(newHoneyId, ItemType.FOLDER, stringValue$default, null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, i10, i11, containerType, getPageId$default(this, i6, intValue$default, displayType, null, 8, null), 0.0f, 0.0f, 0.0f, null, 0, 130285560, null);
                                    this.dataSource.insertItem(itemData);
                                    if (this.needInsertMultiDisplayPositionForHomeOnly) {
                                        HashMap<String, MultiDisplayPosition> map = this.foldableHomeOnlyItemsForPair;
                                        MultiDisplayPosition multiDisplayPositionInsertMultiDisplayPosition = insertMultiDisplayPosition(itemData.getId(), containerType);
                                        str = stringValue$default;
                                        map.put(str, multiDisplayPositionInsertMultiDisplayPosition);
                                    } else {
                                        str = stringValue$default;
                                    }
                                }
                                depth = depth;
                            } else {
                                depth = depth;
                                i10 = intValue$default2;
                                i11 = intValue$default3;
                                str = stringValue$default;
                                newHoneyId = -1;
                            }
                            parseFolder(xmlPullParser, newHoneyId, str, intValue$default, i10, i11, getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_POST_POSITION, null, 2, null));
                            xmlPullParser3 = xmlPullParser;
                            depth = depth;
                            break;
                        }
                        break;
                    case 929116236:
                        if (name.equals(ParserConstants.TAG_PAIRAPPS)) {
                            parsePairAppsShortcut(xmlPullParser, depth, ContainerType.ITEM_GROUP, getPageId$default(this, i6, getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null), displayType, null, 8, null), 0);
                            xmlPullParser2 = xmlPullParser3;
                            depth = depth;
                            xmlPullParser3 = xmlPullParser2;
                            depth = depth;
                        }
                        break;
                    case 1050790300:
                        if (name.equals(ParserConstants.TAG_FAVORITE)) {
                            parseWorkspaceFavorite(xmlPullParser3, i6, displayType);
                        }
                        break;
                    default:
                        xmlPullParser2 = xmlPullParser3;
                        depth = depth;
                        xmlPullParser3 = xmlPullParser2;
                        depth = depth;
                        break;
                }
            }
        }
    }

    private final void parseWorkspaceFavorite(XmlPullParser xmlPullParser, int i6, DisplayType displayType) {
        int i10;
        int intValue$default = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_SCREEN, 0, 2, null);
        String stringValue$default = getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME, null, 2, null);
        String stringValue$default2 = getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME, null, 2, null);
        int intValue$default2 = getIntValue$default(this, xmlPullParser, "x", 0, 2, null);
        int intValue$default3 = getIntValue$default(this, xmlPullParser, ParserConstants.ATTR_Y, 0, 2, null);
        PromisedItem promisedItemInfo = getPromisedItemInfo(stringValue$default, stringValue$default2);
        if (promisedItemInfo.isValid()) {
            String className = promisedItemInfo.getClassName();
            if (className == null) {
                className = "";
            }
            String str = className;
            String strFlattenToShortString = promisedItemInfo.flattenToShortString(stringValue$default);
            HiddenType hiddenValue = getHiddenValue(getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_HIDDEN, null, 2, null));
            StringBuilder sbU = android.support.v4.media.e.u("parseWorkspaceFavorite : ", strFlattenToShortString, ", ", intValue$default2, ", ");
            sbU.append(intValue$default3);
            LogTagBuildersKt.info(this, sbU.toString());
            if (this.loadPostPositionOnly) {
                i10 = intValue$default2;
            } else {
                if (this.syncFoldableHomeOnlyItemsForPair) {
                    MultiDisplayPosition multiDisplayPairItem = getMultiDisplayPairItem(strFlattenToShortString, ContainerType.ITEM_GROUP);
                    if (multiDisplayPairItem != null) {
                        multiDisplayPairItem.setContainerId(getPageId$default(this, i6, intValue$default, displayType, null, 8, null));
                        multiDisplayPairItem.setPosition(intValue$default2, intValue$default3);
                        this.dataSource.updateMultiDisplayPosition(multiDisplayPairItem);
                        return;
                    }
                    return;
                }
                i10 = intValue$default2;
                ContainerType containerType = ContainerType.ITEM_GROUP;
                ItemData itemData = new ItemData(this.dataSource.getNewHoneyId(), ItemType.APP, promisedItemInfo.getTitle(), null, strFlattenToShortString, 0, promisedItemInfo.getIcon(), null, null, 0, 0, 0, promisedItemInfo.getState().getState(), hiddenValue, 0, 0, 0, null, i10, intValue$default3, containerType, getPageId(i6, intValue$default, displayType, hiddenValue), 0.0f, 0.0f, 0.0f, null, 0, 130273192, null);
                this.dataSource.insertItem(itemData);
                if (this.needInsertMultiDisplayPositionForHomeOnly) {
                    this.foldableHomeOnlyItemsForPair.put(strFlattenToShortString, insertMultiDisplayPosition(itemData.getId(), containerType));
                }
            }
            if (k.d(ParserConstants.VALUE_TRUE, getStringValue$default(this, xmlPullParser, ParserConstants.ATTR_POST_POSITION, null, 2, null)) && promisedItemInfo.getState() == IconState.NONE) {
                if (this.loadPostPositionOnly || checkActivityInfo(stringValue$default, str) == null) {
                    XmlPullParser xmlPullParser2 = this.workspaceXmlParser;
                    if (xmlPullParser2 == null) {
                        k.Z("workspaceXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser2)) {
                        this.postPositionDataSource.insert(new PostPositionHomeData(strFlattenToShortString, 0, true, null, false, false, intValue$default, i10, intValue$default3, 0, 0, null, null, false, 15928, null));
                        return;
                    }
                    XmlPullParser xmlPullParser3 = this.frontWorkspaceXmlParser;
                    if (xmlPullParser3 == null) {
                        k.Z("frontWorkspaceXmlParser");
                        throw null;
                    }
                    if (k.d(xmlPullParser, xmlPullParser3)) {
                        this.postPositionDataSource.insert(new PostPositionFrontHomeData(strFlattenToShortString, 0, true, null, false, false, intValue$default, i10, intValue$default3, 0, 0, null, null, false, 15928, null));
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void reloadPostPosition(boolean z2) {
        if (ParserConstants.Companion.isSupportLayoutForOMC()) {
            this.omcLayout.reset();
        }
        if (this.workspacePostPositionOperator.isReloadNeeded(z2)) {
            LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, "reloadPostPosition", null, 8, null);
            this.loadPostPositionOnly = true;
            removeOmcItem();
        }
    }

    private final void removeOmcItem() {
        List<ItemData> allHoneyData = this.dataSource.getAllHoneyData();
        ArrayList arrayList = new ArrayList();
        for (Object obj : allHoneyData) {
            if (((ItemData) obj).getRestored() == IconState.OMC_RESTORED.getState()) {
                arrayList.add(obj);
            }
        }
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            this.dataSource.deleteItem((ItemData) it.next(), "remove omc item by noFDR");
        }
    }

    private final void setAppsGridInfo(int i6, int i10) {
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, android.support.v4.media.e.m("setAppsGridInfo cols : ", i6, " rows : ", i10), null, 8, null);
        this.preference.setDefaultAppsGrid(i6, i10);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02921(i6, i10, null), 3, null);
    }

    private final void setFrontHomeGridInfo(int i6, int i10) {
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, android.support.v4.media.e.m("setFrontHomeGridInfo cols : ", i6, " rows : ", i10), null, 8, null);
        this.preference.setDefaultFrontHomeGrid(i6, i10);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02931(i6, i10, null), 3, null);
    }

    private final void setHomeGridInfo(int i6, int i10) {
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, android.support.v4.media.e.m("setHomeGridInfo cols : ", i6, " rows : ", i10), null, 8, null);
        this.preference.setDefaultHomeGrid(i6, i10);
        BuildersKt__Builders_commonKt.launch$default(this.scope, null, null, new C02941(i6, i10, null), 3, null);
    }

    private final HashMap<PackageKey, PackageInstaller.SessionInfo> updateInstallPackage() {
        HashMap<PackageKey, PackageInstaller.SessionInfo> activeSessions = this.installSessionHelper.getActiveSessions();
        activeSessions.forEach(new com.honeyspace.ui.common.f(new C02951(this.installSessionHelper), 1));
        return activeSessions;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void updateInstallPackage$lambda$5(e eVar, Object obj, Object obj2) {
        k.m(eVar, "$tmp0");
        eVar.invoke(obj, obj2);
    }

    private final void updatePromisedItemAsPAI(String str, PromisedItem promisedItem) {
        String string;
        HashMap<PackageKey, PackageInstaller.SessionInfo> map = this.installingPackages;
        PackageKey packageKey = null;
        if (map == null) {
            k.Z("installingPackages");
            throw null;
        }
        if (str != null) {
            UserHandle userHandleMyUserHandle = Process.myUserHandle();
            k.l(userHandleMyUserHandle, "myUserHandle()");
            packageKey = new PackageKey(str, userHandleMyUserHandle);
        }
        PackageInstaller.SessionInfo sessionInfo = map.get(packageKey);
        String str2 = "";
        if (sessionInfo != null) {
            promisedItem.setIcon(sessionInfo.getAppIcon());
            if (promisedItem.getIcon() == null) {
                promisedItem.setIcon(this.honeySystemSource.getIconSource().getDefaultIcon());
            }
            CharSequence charSequence = sessionInfo.appLabel;
            if (charSequence != null && (string = charSequence.toString()) != null) {
                str2 = string;
            }
            promisedItem.setTitle(str2);
        } else {
            promisedItem.setIcon(this.honeySystemSource.getIconSource().getDefaultIcon());
            promisedItem.setTitle("");
        }
        promisedItem.setState(IconState.AUTOINSTALL);
    }

    private final void waitLoading() {
        if (this.parsingJob.isCompleted()) {
            return;
        }
        BuildersKt__BuildersKt.runBlocking$default(null, new C02961(null), 1, null);
    }

    public final void fillDefaultData() {
        waitLoading();
    }

    @Override // com.honeyspace.sdk.source.DefaultLayoutDataSource
    public HashMap<ComponentName, HiddenType> getHiddenApps() throws XmlPullParserException, IOException {
        initAppsFileName();
        XmlPullParser parser = getParser(this.context, getAppLayoutId());
        nextUntilTagStartOrEnd(parser);
        HashMap<ComponentName, HiddenType> map = new HashMap<>();
        int depth = parser.getDepth();
        while (isLoading(parser, depth)) {
            if (parser.getEventType() == 2 && k.d(parser.getName(), ParserConstants.TAG_FAVORITE)) {
                String stringValue$default = getStringValue$default(this, parser, ParserConstants.ATTR_PACKAGE_NAME, null, 2, null);
                String stringValue$default2 = getStringValue$default(this, parser, ParserConstants.ATTR_CLASS_NAME, null, 2, null);
                HiddenType hiddenValue = getHiddenValue(getStringValue$default(this, parser, ParserConstants.ATTR_HIDDEN, null, 2, null));
                if (hiddenValue == HiddenType.XML || hiddenValue == HiddenType.TSS) {
                    LogTagBuildersKt.info(this, "Hidden app for restore : " + stringValue$default + ", " + stringValue$default2);
                    map.put(new ComponentName(stringValue$default, stringValue$default2), hiddenValue);
                }
            }
        }
        BnrUtils.INSTANCE.resetRestoreHidden(this.context);
        return map;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    private final String getOMCPath(String str, boolean z2) {
        if (str == null || str.length() == 0) {
            return null;
        }
        String strJ = a.j(str, z2 ? ParserConstants.OMC_LAYOUT_FOLDER_NAME : "");
        if (!isXmlFileExist(strJ)) {
            return null;
        }
        String str2 = this.fileName;
        if (str2 != null) {
            LogTagBuildersKt.info(this, "getFilePath from : " + strJ + ", file: " + str2);
            return getFilePath(strJ);
        }
        k.Z("fileName");
        throw null;
    }

    private final String getFilePath(String str) {
        String str2 = this.fileName;
        if (str2 == null) {
            k.Z("fileName");
            throw null;
        }
        return str + "/" + str2 + XML_EXT_NAME;
    }
}
