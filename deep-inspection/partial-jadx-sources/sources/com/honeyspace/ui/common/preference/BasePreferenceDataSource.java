package com.honeyspace.ui.common.preference;

import android.content.Context;
import android.graphics.Point;
import android.util.Log;
import bn.o;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.util.ResourceUtil;
import dn.l;
import g1.h;
import gi.k;
import j1.d;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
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
public abstract class BasePreferenceDataSource implements PreferenceDataSource {
    static final /* synthetic */ o[] $$delegatedProperties;
    private static final d APPLIST_CELLX;
    private static final d APPLIST_CELLY;
    private static final d APPLIST_VIEW_TYPE;
    private static final d APPS_BUTTON_SETTING;
    public static final Companion Companion;
    private static final d DEFAULT_COVER_HOME_PAGE;
    private static final d DEFAULT_HOME_PAGE;
    private static final d FOLDER_GRID;
    private static final int FOLDER_ICON_GRID = 3;
    private static final d FRONT_APPLIST_CELLX;
    private static final d FRONT_APPLIST_CELLY;
    private static final d FRONT_FOLDER_GRID;
    private static final d FRONT_WORKSPACE_CELLX;
    private static final d FRONT_WORKSPACE_CELLY;
    private static final d FRONT_WORKSPACE_HOTSEAT_COUNT;
    private static final String HOME_UP_DISABLE_WIDGET_RESIZE = "disableWidgetResize";
    public static final int INVALID = -1;
    public static final String LEGACY_FILE_NAME = "com.sec.android.app.launcher.prefs";
    private static final String LEGACY_KEY_FOLDER_GRID = "pref_folder_grid";
    private static final String LEGACY_KEY_FRONT_FOLDER_GRID = "pref_folder_grid_front";
    private static final int MIN_GRID = 3;
    public static final String PREFIX_FRONT = "front_";
    private static final d WORKSPACE_CELLX;
    private static final d WORKSPACE_CELLY;
    private static final d WORKSPACE_HOTSEAT_COUNT;
    private final MutableStateFlow<Integer> _applistCellX;
    private final MutableStateFlow<Integer> _applistCellXForCover;
    private final MutableStateFlow<Integer> _applistCellY;
    private final MutableStateFlow<Integer> _applistCellYForCover;
    private final MutableStateFlow<String> _applistSortType;
    private final MutableStateFlow<Boolean> _appsButton;
    private final MutableStateFlow<Integer> _defaultCoverHomePage;
    private final MutableStateFlow<Integer> _defaultHomePage;
    private final MutableStateFlow<Point> _folderGrid;
    private final MutableStateFlow<Point> _folderGridForCover;
    private final MutableStateFlow<Integer> _hotseatCount;
    private final MutableStateFlow<Integer> _hotseatCountForCover;
    private final MutableStateFlow<Integer> _workspaceCellX;
    private final MutableStateFlow<Integer> _workspaceCellXForCover;
    private final MutableStateFlow<Integer> _workspaceCellY;
    private final MutableStateFlow<Integer> _workspaceCellYForCover;
    private final StateFlow<Integer> applistCellX;
    private final StateFlow<Integer> applistCellXForCover;
    private final StateFlow<Integer> applistCellY;
    private final StateFlow<Integer> applistCellYForCover;
    private final StateFlow<String> applistSortType;
    private final StateFlow<Boolean> appsButton;
    private final Context context;
    private final c dataStore$delegate;
    private final int defaultApplistCellX;
    private final int defaultApplistCellY;
    private final int defaultApplistFrontCellX;
    private final int defaultApplistFrontCellY;
    private final boolean defaultAppsButtonEnabled;
    private final StateFlow<Integer> defaultCoverHomePage;
    private final int defaultFolderCellX;
    private final int defaultFolderCellY;
    private final StateFlow<Integer> defaultHomePage;
    private final int defaultHomePageValue;
    private final int defaultHotseatCount;
    private final int defaultWorkspaceCellX;
    private final int defaultWorkspaceCellY;
    private final int defaultWorkspaceFrontCellX;
    private final int defaultWorkspaceFrontCellY;
    private final String fileName;
    private final StateFlow<Point> folderGrid;
    private final StateFlow<Point> folderGridForCover;
    private final mm.d homeUpDataSource$delegate;
    private final StateFlow<Integer> hotseatCount;
    private final StateFlow<Integer> hotseatCountForCover;
    private final boolean isDexSpace;
    private final boolean isEasySpace;
    private final mm.d isLargeTablet$delegate;
    private final CoroutineScope scope;
    private final StateFlow<Integer> workspaceCellX;
    private final StateFlow<Integer> workspaceCellXForCover;
    private final StateFlow<Integer> workspaceCellY;
    private final StateFlow<Integer> workspaceCellYForCover;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.BasePreferenceDataSource$default$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource$default$1", f = "BasePreferenceDataSource.kt", i = {}, l = {358}, m = "invokeSuspend", n = {}, s = {})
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
            return BasePreferenceDataSource.this.new AnonymousClass1(this.$default, this.$this_default, continuation);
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
            BasePreferenceDataSource basePreferenceDataSource = BasePreferenceDataSource.this;
            basePreferenceDataSource.getDataStore(basePreferenceDataSource.getContext()).getData();
            k.Y();
            throw null;
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super R> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.BasePreferenceDataSource$isLargeTablet$2, reason: invalid class name */
    public static final class AnonymousClass2 extends kotlin.jvm.internal.k implements um.a {
        public AnonymousClass2() {
            super(0);
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public final Boolean mo181invoke() {
            int i6 = BasePreferenceDataSource.this.getContext().getResources().getDisplayMetrics().widthPixels;
            int i10 = BasePreferenceDataSource.this.getContext().getResources().getDisplayMetrics().heightPixels;
            float f10 = i6 / BasePreferenceDataSource.this.getContext().getResources().getDisplayMetrics().xdpi;
            float f11 = i10 / BasePreferenceDataSource.this.getContext().getResources().getDisplayMetrics().ydpi;
            return Boolean.valueOf(((float) Math.sqrt((double) ((f11 * f11) + (f10 * f10)))) >= 14.0f);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.BasePreferenceDataSource$migrateFolderGrid$1, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource", f = "BasePreferenceDataSource.kt", i = {0, 0, 0}, l = {473}, m = "migrateFolderGrid", n = {"this", "$this$migrateFolderGrid_u24lambda_u243", "editor"}, s = {"L$0", "L$1", "L$2"})
    public static final class C02971 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        /* synthetic */ Object result;

        public C02971(Continuation<? super C02971> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return BasePreferenceDataSource.this.migrateFolderGrid(null, this);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.preference.BasePreferenceDataSource$save$2, reason: invalid class name and case insensitive filesystem */
    @DebugMetadata(c = "com.honeyspace.ui.common.preference.BasePreferenceDataSource$save$2", f = "BasePreferenceDataSource.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    public static final class C02982 extends SuspendLambda implements e {
        final /* synthetic */ DisplayType $displayType;
        final /* synthetic */ String $key;
        final /* synthetic */ Object $value;
        /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ BasePreferenceDataSource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C02982(String str, Object obj, DisplayType displayType, BasePreferenceDataSource basePreferenceDataSource, Continuation<? super C02982> continuation) {
            super(2, continuation);
            this.$key = str;
            this.$value = obj;
            this.$displayType = displayType;
            this.this$0 = basePreferenceDataSource;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            C02982 c02982 = new C02982(this.$key, this.$value, this.$displayType, this.this$0, continuation);
            c02982.L$0 = obj;
            return c02982;
        }

        @Override // um.e
        public final Object invoke(j1.a aVar, Continuation<? super n> continuation) {
            return ((C02982) create(aVar, continuation)).invokeSuspend(n.f17980a);
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:101:0x01ea  */
        /* JADX WARN: Code duplicated, block: B:102:0x020d  */
        /* JADX WARN: Code duplicated, block: B:105:0x0217  */
        /* JADX WARN: Code duplicated, block: B:106:0x0234  */
        /* JADX WARN: Code duplicated, block: B:109:0x023c  */
        /* JADX WARN: Code duplicated, block: B:112:0x0254  */
        /* JADX WARN: Code duplicated, block: B:113:0x025b  */
        /* JADX WARN: Code duplicated, block: B:116:0x0263  */
        /* JADX WARN: Code duplicated, block: B:119:0x027b  */
        /* JADX WARN: Code duplicated, block: B:120:0x0282  */
        /* JADX WARN: Code duplicated, block: B:123:0x028a  */
        /* JADX WARN: Code duplicated, block: B:124:0x02a5  */
        /* JADX WARN: Code duplicated, block: B:127:0x02af  */
        /* JADX WARN: Code duplicated, block: B:128:0x02ca  */
        /* JADX WARN: Code duplicated, block: B:131:0x02d4  */
        /* JADX WARN: Code duplicated, block: B:132:0x02ef  */
        /* JADX WARN: Code duplicated, block: B:135:0x02f9  */
        /* JADX WARN: Code duplicated, block: B:138:0x0311  */
        /* JADX WARN: Code duplicated, block: B:139:0x0320  */
        /* JADX WARN: Code duplicated, block: B:142:0x0329  */
        /* JADX WARN: Code duplicated, block: B:145:0x0340  */
        /* JADX WARN: Code duplicated, block: B:146:0x0346  */
        /* JADX WARN: Code duplicated, block: B:149:0x034f  */
        /* JADX WARN: Code duplicated, block: B:152:0x0366  */
        /* JADX WARN: Code duplicated, block: B:153:0x036c  */
        /* JADX WARN: Code duplicated, block: B:156:0x0375  */
        /* JADX WARN: Code duplicated, block: B:157:0x038f  */
        /* JADX WARN: Code duplicated, block: B:27:0x007f  */
        /* JADX WARN: Code duplicated, block: B:28:0x0088  */
        /* JADX WARN: Code duplicated, block: B:31:0x009b  */
        /* JADX WARN: Code duplicated, block: B:56:0x00d9  */
        /* JADX WARN: Code duplicated, block: B:58:0x00e3  */
        /* JADX WARN: Code duplicated, block: B:59:0x00e7  */
        /* JADX WARN: Code duplicated, block: B:61:0x00eb  */
        /* JADX WARN: Code duplicated, block: B:63:0x00fa  */
        /* JADX WARN: Code duplicated, block: B:65:0x0114  */
        /* JADX WARN: Code duplicated, block: B:66:0x0117  */
        /* JADX WARN: Code duplicated, block: B:68:0x011b A[RETURN] */
        /* JADX WARN: Code duplicated, block: B:72:0x0129  */
        /* JADX WARN: Code duplicated, block: B:75:0x0133  */
        /* JADX WARN: Code duplicated, block: B:76:0x014e  */
        /* JADX WARN: Code duplicated, block: B:79:0x0156  */
        /* JADX WARN: Code duplicated, block: B:82:0x016e  */
        /* JADX WARN: Code duplicated, block: B:83:0x0175  */
        /* JADX WARN: Code duplicated, block: B:86:0x017d  */
        /* JADX WARN: Code duplicated, block: B:89:0x0195  */
        /* JADX WARN: Code duplicated, block: B:90:0x019c  */
        /* JADX WARN: Code duplicated, block: B:93:0x01a4  */
        /* JADX WARN: Code duplicated, block: B:94:0x01bf  */
        /* JADX WARN: Code duplicated, block: B:97:0x01c7  */
        /* JADX WARN: Code duplicated, block: B:98:0x01e2  */
        /* JADX WARN: Code restructure failed: missing block: B:101:0x01ea, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FOLDER_GRID;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.String");
            r1.d(r2, (java.lang.String) r3);
            r18.this$0._folderGrid.setValue(r18.this$0.toPoint((java.lang.String) r18.$value));
         */
        /* JADX WARN: Code restructure failed: missing block: B:103:0x0213, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING) == true) goto L105;
         */
        /* JADX WARN: Code restructure failed: missing block: B:105:0x0217, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.APPS_BUTTON_SETTING;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Boolean");
            r1.d(r2, (java.lang.Boolean) r3);
            r18.this$0._appsButton.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:107:0x0238, code lost:
        
            if (r2.equals("front_Workspace.CellY") == true) goto L109;
         */
        /* JADX WARN: Code restructure failed: missing block: B:109:0x023c, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_WORKSPACE_CELLY;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._workspaceCellYForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:110:0x0250, code lost:
        
            if (r1 != null) goto L112;
         */
        /* JADX WARN: Code restructure failed: missing block: B:112:0x0254, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:114:0x025f, code lost:
        
            if (r2.equals("front_Workspace.CellX") == true) goto L116;
         */
        /* JADX WARN: Code restructure failed: missing block: B:116:0x0263, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_WORKSPACE_CELLX;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._workspaceCellXForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:117:0x0277, code lost:
        
            if (r1 != null) goto L119;
         */
        /* JADX WARN: Code restructure failed: missing block: B:119:0x027b, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:121:0x0286, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY) == true) goto L123;
         */
        /* JADX WARN: Code restructure failed: missing block: B:123:0x028a, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.WORKSPACE_CELLY;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r18.this$0._workspaceCellY.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:125:0x02ab, code lost:
        
            if (r2.equals(r17) == true) goto L127;
         */
        /* JADX WARN: Code restructure failed: missing block: B:127:0x02af, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.WORKSPACE_CELLX;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r18.this$0._workspaceCellX.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:129:0x02d0, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_WORKSPACE_HOTSEAT_COUNT) == true) goto L131;
         */
        /* JADX WARN: Code restructure failed: missing block: B:131:0x02d4, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.WORKSPACE_HOTSEAT_COUNT;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r18.this$0._hotseatCount.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:133:0x02f5, code lost:
        
            if (r2.equals("front_Folder.Grid") == true) goto L135;
         */
        /* JADX WARN: Code restructure failed: missing block: B:135:0x02f9, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_FOLDER_GRID;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.String");
            r1.d(r2, (java.lang.String) r3);
            r1 = r18.this$0._folderGridForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:136:0x030d, code lost:
        
            if (r1 != null) goto L138;
         */
        /* JADX WARN: Code restructure failed: missing block: B:138:0x0311, code lost:
        
            r1.setValue(r18.this$0.toPoint((java.lang.String) r18.$value));
         */
        /* JADX WARN: Code restructure failed: missing block: B:140:0x0326, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_DEFAULT_COVER_HOME_PAGE) == true) goto L142;
         */
        /* JADX WARN: Code restructure failed: missing block: B:142:0x0329, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.DEFAULT_COVER_HOME_PAGE;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._defaultCoverHomePage;
         */
        /* JADX WARN: Code restructure failed: missing block: B:143:0x033d, code lost:
        
            if (r1 != null) goto L145;
         */
        /* JADX WARN: Code restructure failed: missing block: B:145:0x0340, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:147:0x034c, code lost:
        
            if (r2.equals("front_Workspace.Hotseat.Count") == true) goto L149;
         */
        /* JADX WARN: Code restructure failed: missing block: B:149:0x034f, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_WORKSPACE_HOTSEAT_COUNT;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._hotseatCountForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:150:0x0363, code lost:
        
            if (r1 != null) goto L152;
         */
        /* JADX WARN: Code restructure failed: missing block: B:152:0x0366, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:154:0x0372, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPLIST_VIEW_TYPE) == true) goto L156;
         */
        /* JADX WARN: Code restructure failed: missing block: B:156:0x0375, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.APPLIST_VIEW_TYPE;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.String");
            r1.d(r2, (java.lang.String) r3);
            r18.this$0._applistSortType.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:157:0x038f, code lost:
        
            android.support.v4.media.e.y("[save] not support key : ", r18.$key, "BasePreferenceDataSource");
         */
        /* JADX WARN: Code restructure failed: missing block: B:33:0x00a5, code lost:
        
            if (r2.equals("front_Apps.CellY") == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:36:0x00ac, code lost:
        
            if (r2.equals("front_Apps.CellX") == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:39:0x00b3, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPLIST_CELLY) == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:42:0x00ba, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPLIST_CELLX) == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:45:0x00c1, code lost:
        
            if (r2.equals("front_Workspace.CellY") == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:48:0x00c8, code lost:
        
            if (r2.equals("front_Workspace.CellX") == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:51:0x00cf, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY) == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:54:0x00d6, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX) == true) goto L56;
         */
        /* JADX WARN: Code restructure failed: missing block: B:79:0x0156, code lost:
        
            com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_APPLIST_CELLY;
            r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._applistCellYForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:80:0x016a, code lost:
        
            if (r1 != null) goto L82;
         */
        /* JADX WARN: Code restructure failed: missing block: B:82:0x016e, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:84:0x0179, code lost:
        
            if (r2.equals("front_Apps.CellX") == true) goto L86;
         */
        /* JADX WARN: Code restructure failed: missing block: B:86:0x017d, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.FRONT_APPLIST_CELLX;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r1 = r18.this$0._applistCellXForCover;
         */
        /* JADX WARN: Code restructure failed: missing block: B:87:0x0191, code lost:
        
            if (r1 != null) goto L89;
         */
        /* JADX WARN: Code restructure failed: missing block: B:89:0x0195, code lost:
        
            r1.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:91:0x01a0, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPLIST_CELLY) == true) goto L93;
         */
        /* JADX WARN: Code restructure failed: missing block: B:93:0x01a4, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.APPLIST_CELLY;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r18.this$0._applistCellY.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:95:0x01c3, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_APPLIST_CELLX) == true) goto L97;
         */
        /* JADX WARN: Code restructure failed: missing block: B:97:0x01c7, code lost:
        
            r2 = com.honeyspace.ui.common.preference.BasePreferenceDataSource.APPLIST_CELLX;
            r3 = r18.$value;
            gi.k.k(r3, "null cannot be cast to non-null type kotlin.Int");
            r1.d(r2, (java.lang.Integer) r3);
            r18.this$0._applistCellX.setValue(r18.$value);
         */
        /* JADX WARN: Code restructure failed: missing block: B:99:0x01e6, code lost:
        
            if (r2.equals(com.honeyspace.sdk.source.PreferenceDataSource.Constants.KEY_FOLDER_GRID) == true) goto L101;
         */
        /* JADX WARN: Failed to clean up code after switch over string restore
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v36 kotlinx.coroutines.flow.MutableStateFlow, still in use, count: 2, list:
          (r1v36 kotlinx.coroutines.flow.MutableStateFlow) from 0x016a: IF  (r1v36 kotlinx.coroutines.flow.MutableStateFlow) != (null kotlinx.coroutines.flow.MutableStateFlow)  -> B:82:0x016e A[HIDDEN, REMOVE]
          (r1v36 kotlinx.coroutines.flow.MutableStateFlow) from 0x0170: INVOKE 
          (r1v36 kotlinx.coroutines.flow.MutableStateFlow)
          (wrap java.lang.Object:0x016e: IGET (r18v0 'this' com.honeyspace.ui.common.preference.BasePreferenceDataSource$save$2 A[IMMUTABLE_TYPE, THIS]) A[WRAPPED] com.honeyspace.ui.common.preference.BasePreferenceDataSource.save.2.$value java.lang.Object)
         INTERFACE call: kotlinx.coroutines.flow.MutableStateFlow.setValue(java.lang.Object):void A[MD:(T):void (m), REMOVE]
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
        	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
        	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
        	at jadx.core.utils.InsnRemover.perform(InsnRemover.java:75)
        	at jadx.core.utils.InsnRemover.removeAllMarked(InsnRemover.java:276)
        	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.replaceWithMergedSwitch(SwitchOverStringVisitor.java:354)
        	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:111)
        	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:72)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:140)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:47)
        	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:66)
         */
        /* JADX WARN: Instruction removed from duplicated block: B:63:0x00fa, please report this as an issue */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        /*
            Code decompiled incorrectly, please refer to instructions dump.
        */
        public final Object invokeSuspend(Object obj) {
            Integer num;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a.l0(obj);
            j1.a aVar = (j1.a) this.L$0;
            Log.i("BasePreferenceDataSource", "[save] preference " + this.$key + ", " + this.$value + " - " + this.$displayType);
            String strQ = this.$key;
            DisplayType displayType = this.$displayType;
            DisplayType displayType2 = DisplayType.COVER;
            String str = PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX;
            if (displayType == displayType2) {
                switch (strQ) {
                    case "Workspace.Hotseat.Count":
                    case "Workspace.CellX":
                    case "Workspace.CellY":
                    case "Folder.Grid":
                    case "Apps.CellX":
                    case "Apps.CellY":
                        strQ = android.support.v4.media.e.q("front_", this.$key);
                        break;
                    default:
                        strQ = this.$key;
                        break;
                }
            }
            strQ.hashCode();
            n nVar = n.f17980a;
            switch (strQ) {
                case "Workspace.CellX":
                case "Workspace.CellY":
                case "front_Workspace.CellX":
                case "front_Workspace.CellY":
                case "Apps.CellX":
                case "Apps.CellY":
                case "front_Apps.CellX":
                case "front_Apps.CellY":
                    Object obj2 = this.$value;
                    n nVar2 = null;
                    if (obj2 instanceof Integer) {
                        num = (Integer) obj2;
                    } else {
                        num = null;
                    }
                    if (num != null) {
                        num.intValue();
                        if (((Number) obj2).intValue() < 3) {
                            Log.e("BasePreferenceDataSource", "[Err] check grid value : " + ((Object) strQ) + " : " + obj2);
                            return nVar;
                        }
                        nVar2 = nVar;
                    }
                    if (nVar2 == null) {
                        return nVar;
                    }
                default:
                    str = PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX;
            }
        }
    }

    static {
        t tVar = new t(BasePreferenceDataSource.class);
        a0.f16605a.getClass();
        $$delegatedProperties = new o[]{tVar};
        Companion = new Companion(null);
        APPS_BUTTON_SETTING = tm.a.b(PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING);
        WORKSPACE_CELLX = tm.a.S(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX);
        WORKSPACE_CELLY = tm.a.S(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY);
        WORKSPACE_HOTSEAT_COUNT = tm.a.S(PreferenceDataSource.Constants.KEY_WORKSPACE_HOTSEAT_COUNT);
        APPLIST_CELLX = tm.a.S(PreferenceDataSource.Constants.KEY_APPLIST_CELLX);
        APPLIST_CELLY = tm.a.S(PreferenceDataSource.Constants.KEY_APPLIST_CELLY);
        APPLIST_VIEW_TYPE = new d(PreferenceDataSource.Constants.KEY_APPLIST_VIEW_TYPE);
        FOLDER_GRID = new d(PreferenceDataSource.Constants.KEY_FOLDER_GRID);
        FRONT_FOLDER_GRID = new d("front_Folder.Grid");
        DEFAULT_HOME_PAGE = tm.a.S(PreferenceDataSource.Constants.KEY_DEFAULT_HOME_PAGE);
        DEFAULT_COVER_HOME_PAGE = tm.a.S(PreferenceDataSource.Constants.KEY_DEFAULT_COVER_HOME_PAGE);
        FRONT_WORKSPACE_CELLX = tm.a.S("front_Workspace.CellX");
        FRONT_WORKSPACE_CELLY = tm.a.S("front_Workspace.CellY");
        FRONT_WORKSPACE_HOTSEAT_COUNT = tm.a.S("front_Workspace.Hotseat.Count");
        FRONT_APPLIST_CELLX = tm.a.S("front_Apps.CellX");
        FRONT_APPLIST_CELLY = tm.a.S("front_Apps.CellY");
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0078  */
    /* JADX WARN: Code duplicated, block: B:45:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:79:0x010a  */
    /* JADX WARN: Code duplicated, block: B:85:0x0118  */
    public BasePreferenceDataSource(Context context, String str, CoroutineScope coroutineScope, String str2) {
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        MutableStateFlow<Point> MutableStateFlow;
        k.m(context, "context");
        k.m(str, "fileName");
        k.m(coroutineScope, "scope");
        k.m(str2, "spaceName");
        this.context = context;
        this.fileName = str;
        this.scope = coroutineScope;
        this.dataStore$delegate = zn.a.S(str);
        this.isLargeTablet$delegate = k.G(new AnonymousClass2());
        boolean zD = k.d(str2, HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
        this.isEasySpace = zD;
        boolean zD2 = k.d(str2, HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME);
        this.isDexSpace = zD2;
        int i15 = 8;
        if (zD) {
            if (ModelFeature.Companion.isFoldModel()) {
                i6 = 4;
            } else {
                i6 = 3;
            }
        } else if (zD2) {
            i6 = 14;
        } else {
            ModelFeature.Companion companion = ModelFeature.Companion;
            if (companion.isTabletModel()) {
                if (isLargeTablet()) {
                    i6 = 8;
                }
            } else if (!companion.isFoldModel()) {
                i6 = 4;
            }
            i6 = 6;
        }
        this.defaultWorkspaceCellX = i6;
        if (zD) {
            i10 = 4;
        } else if (zD2) {
            i10 = 7;
        } else {
            ModelFeature.Companion companion2 = ModelFeature.Companion;
            if (companion2.isTabletModel()) {
                isLargeTablet();
            } else {
                companion2.isFoldModel();
            }
            i10 = 5;
        }
        this.defaultWorkspaceCellY = i10;
        if (!zD) {
            ModelFeature.Companion companion3 = ModelFeature.Companion;
            if (companion3.isTabletModel()) {
                if (isLargeTablet()) {
                    i11 = 8;
                }
            } else if (!companion3.isFoldModel()) {
                i11 = 4;
            }
            i11 = 6;
        } else if (ModelFeature.Companion.isFoldModel()) {
            i11 = 4;
        } else {
            i11 = 3;
        }
        this.defaultApplistCellX = i11;
        if (zD) {
            i12 = 5;
        } else {
            ModelFeature.Companion companion4 = ModelFeature.Companion;
            if (companion4.isTabletModel()) {
                isLargeTablet();
            } else if (companion4.isFoldModel() || companion4.isFlipModel()) {
                i12 = 6;
            }
            i12 = 5;
        }
        this.defaultApplistCellY = i12;
        int i16 = zD ? 3 : 4;
        this.defaultWorkspaceFrontCellX = i16;
        this.defaultWorkspaceFrontCellY = 5;
        int i17 = zD ? 3 : 4;
        this.defaultApplistFrontCellX = i17;
        int i18 = zD ? 5 : 6;
        this.defaultApplistFrontCellY = i18;
        if (zD) {
            i13 = 3;
        } else {
            ModelFeature.Companion companion5 = ModelFeature.Companion;
            if (companion5.isTabletModel()) {
                i13 = 5;
            } else if (companion5.isFoldModel()) {
                i13 = 4;
            } else {
                i13 = 3;
            }
        }
        this.defaultFolderCellX = i13;
        if (zD) {
            i14 = 3;
        } else {
            ModelFeature.Companion companion6 = ModelFeature.Companion;
            if (companion6.isTabletModel()) {
                i14 = 3;
            } else {
                companion6.isFoldModel();
                i14 = 4;
            }
        }
        this.defaultFolderCellY = i14;
        if (zD) {
            i15 = ModelFeature.Companion.isFoldModel() ? 4 : 3;
        } else {
            ModelFeature.Companion companion7 = ModelFeature.Companion;
            if (companion7.isTabletModel()) {
                if (ResourceUtil.INSTANCE.getScreenInches(context) >= 10.0d) {
                    i15 = 14;
                }
            } else if (!companion7.isFoldModel()) {
                i15 = 5;
            }
        }
        this.defaultHotseatCount = i15;
        this.defaultHomePageValue = zD ? 1 : 0;
        this.defaultAppsButtonEnabled = zD;
        MutableStateFlow<Boolean> MutableStateFlow2 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$createFlow$1(this, Boolean.valueOf(zD), APPS_BUTTON_SETTING, null), 1, null));
        this._appsButton = MutableStateFlow2;
        this.appsButton = FlowKt.asStateFlow(MutableStateFlow2);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlow = createGridFlow(WORKSPACE_CELLX, i6);
        this._workspaceCellX = mutableStateFlowCreateGridFlow;
        this.workspaceCellX = FlowKt.asStateFlow(mutableStateFlowCreateGridFlow);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlowForCover = createGridFlowForCover(FRONT_WORKSPACE_CELLX, i16);
        this._workspaceCellXForCover = mutableStateFlowCreateGridFlowForCover;
        this.workspaceCellXForCover = mutableStateFlowCreateGridFlowForCover != null ? FlowKt.asStateFlow(mutableStateFlowCreateGridFlowForCover) : null;
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlow2 = createGridFlow(WORKSPACE_CELLY, i10);
        this._workspaceCellY = mutableStateFlowCreateGridFlow2;
        this.workspaceCellY = FlowKt.asStateFlow(mutableStateFlowCreateGridFlow2);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlowForCover2 = createGridFlowForCover(FRONT_WORKSPACE_CELLY, 5);
        this._workspaceCellYForCover = mutableStateFlowCreateGridFlowForCover2;
        this.workspaceCellYForCover = mutableStateFlowCreateGridFlowForCover2 != null ? FlowKt.asStateFlow(mutableStateFlowCreateGridFlowForCover2) : null;
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlow3 = createGridFlow(WORKSPACE_HOTSEAT_COUNT, i15);
        this._hotseatCount = mutableStateFlowCreateGridFlow3;
        this.hotseatCount = FlowKt.asStateFlow(mutableStateFlowCreateGridFlow3);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlowForCover3 = createGridFlowForCover(FRONT_WORKSPACE_HOTSEAT_COUNT, 5);
        this._hotseatCountForCover = mutableStateFlowCreateGridFlowForCover3;
        this.hotseatCountForCover = mutableStateFlowCreateGridFlowForCover3 != null ? FlowKt.asStateFlow(mutableStateFlowCreateGridFlowForCover3) : null;
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlow4 = createGridFlow(APPLIST_CELLX, i11);
        this._applistCellX = mutableStateFlowCreateGridFlow4;
        this.applistCellX = FlowKt.asStateFlow(mutableStateFlowCreateGridFlow4);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlowForCover4 = createGridFlowForCover(FRONT_APPLIST_CELLX, i17);
        this._applistCellXForCover = mutableStateFlowCreateGridFlowForCover4;
        this.applistCellXForCover = mutableStateFlowCreateGridFlowForCover4 != null ? FlowKt.asStateFlow(mutableStateFlowCreateGridFlowForCover4) : null;
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlow5 = createGridFlow(APPLIST_CELLY, i12);
        this._applistCellY = mutableStateFlowCreateGridFlow5;
        this.applistCellY = FlowKt.asStateFlow(mutableStateFlowCreateGridFlow5);
        MutableStateFlow<Integer> mutableStateFlowCreateGridFlowForCover5 = createGridFlowForCover(FRONT_APPLIST_CELLY, i18);
        this._applistCellYForCover = mutableStateFlowCreateGridFlowForCover5;
        this.applistCellYForCover = mutableStateFlowCreateGridFlowForCover5 != null ? FlowKt.asStateFlow(mutableStateFlowCreateGridFlowForCover5) : null;
        MutableStateFlow<String> MutableStateFlow3 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$createFlow$2(this, PreferenceDataSource.SortType.CUSTOM_GRID.name(), APPLIST_VIEW_TYPE, null), 1, null));
        this._applistSortType = MutableStateFlow3;
        this.applistSortType = FlowKt.asStateFlow(MutableStateFlow3);
        MutableStateFlow<Integer> MutableStateFlow4 = StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$createFlow$3(this, Integer.valueOf(zD ? 1 : 0), DEFAULT_HOME_PAGE, null), 1, null));
        this._defaultHomePage = MutableStateFlow4;
        this.defaultHomePage = FlowKt.asStateFlow(MutableStateFlow4);
        d dVar = DEFAULT_COVER_HOME_PAGE;
        Integer numValueOf = Integer.valueOf(zD ? 1 : 0);
        Rune.Companion companion8 = Rune.Companion;
        MutableStateFlow<Integer> MutableStateFlow5 = !companion8.getSUPPORT_FOLDABLE_COVER_HOME() ? null : StateFlowKt.MutableStateFlow(BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$createFlowForCover$1(this, numValueOf, dVar, null), 1, null));
        this._defaultCoverHomePage = MutableStateFlow5;
        this.defaultCoverHomePage = MutableStateFlow5 != null ? FlowKt.asStateFlow(MutableStateFlow5) : null;
        MutableStateFlow<Point> MutableStateFlow6 = StateFlowKt.MutableStateFlow(toPoint((String) BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$default$1(this, i13 + "X" + i14, FOLDER_GRID, null), 1, null)));
        this._folderGrid = MutableStateFlow6;
        this.folderGrid = FlowKt.asStateFlow(MutableStateFlow6);
        if (companion8.getSUPPORT_FOLDABLE_COVER_HOME()) {
            MutableStateFlow = StateFlowKt.MutableStateFlow(toPoint((String) BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$special$$inlined$default$2(this, i13 + "X" + i14, FRONT_FOLDER_GRID, null), 1, null)));
        } else {
            MutableStateFlow = null;
        }
        this._folderGridForCover = MutableStateFlow;
        this.folderGridForCover = MutableStateFlow != null ? FlowKt.asStateFlow(MutableStateFlow) : null;
        this.homeUpDataSource$delegate = k.G(new BasePreferenceDataSource$homeUpDataSource$2(this));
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

    private final MutableStateFlow<Integer> createGridFlow(d dVar, int i6) {
        int iIntValue = ((Number) BuildersKt__BuildersKt.runBlocking$default(null, new BasePreferenceDataSource$createGridFlow$$inlined$default$1(this, Integer.valueOf(i6), dVar, null), 1, null)).intValue();
        if (iIntValue < 3) {
            Log.e("BasePreferenceDataSource", "[Error] createFlow default value : " + iIntValue);
        } else {
            i6 = iIntValue;
        }
        return StateFlowKt.MutableStateFlow(Integer.valueOf(i6));
    }

    private final MutableStateFlow<Integer> createGridFlowForCover(d dVar, int i6) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return createGridFlow(dVar, i6);
        }
        return null;
    }

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final <T, R> R m167default(d dVar, R r10) {
        k.Y();
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final h getDataStore(Context context) {
        return (h) this.dataStore$delegate.getValue(context, $$delegatedProperties[0]);
    }

    private final BasePreferenceDataSource$homeUpDataSource$2.AnonymousClass1 getHomeUpDataSource() {
        return (BasePreferenceDataSource$homeUpDataSource$2.AnonymousClass1) this.homeUpDataSource$delegate.getValue();
    }

    private final boolean isIntString(String str) {
        Integer numE0;
        if (str == null || (numE0 = l.e0(str)) == null) {
            return false;
        }
        numE0.intValue();
        return true;
    }

    private final boolean isLargeTablet() {
        return ((Boolean) this.isLargeTablet$delegate.getValue()).booleanValue();
    }

    private final List<String> parseFolderGrid(String str) {
        String str2 = this.defaultFolderCellX + "X" + this.defaultFolderCellY;
        if (str == null) {
            str = str2;
        }
        if (!dn.n.h0(str, "X", false)) {
            str = str2;
        }
        List<String> listD0 = dn.n.D0(str, new String[]{"X"});
        if (listD0.size() != 2) {
            listD0 = dn.n.D0(str2, new String[]{"X"});
        }
        return (isIntString(listD0.get(0)) && isIntString(listD0.get(1))) ? listD0 : dn.n.D0(str2, new String[]{"X"});
    }

    public static /* synthetic */ Object save$suspendImpl(BasePreferenceDataSource basePreferenceDataSource, String str, Object obj, DisplayType displayType, Continuation<? super n> continuation) {
        Object objP = s.p(basePreferenceDataSource.getDataStore(basePreferenceDataSource.context), new C02982(str, obj, displayType, basePreferenceDataSource, null), continuation);
        return objP == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objP : n.f17980a;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Point toPoint(String str) {
        List<String> folderGrid = parseFolderGrid(str);
        return new Point(Integer.parseInt(folderGrid.get(0)), Integer.parseInt(folderGrid.get(1)));
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getApplistCellX() {
        return this.applistCellX;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getApplistCellXForCover() {
        return this.applistCellXForCover;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getApplistCellY() {
        return this.applistCellY;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getApplistCellYForCover() {
        return this.applistCellYForCover;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<String> getApplistSortType() {
        return this.applistSortType;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Boolean> getAppsButton() {
        return this.appsButton;
    }

    public final Context getContext() {
        return this.context;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getDefaultCoverHomePage() {
        return this.defaultCoverHomePage;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getDefaultHomePage() {
        return this.defaultHomePage;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public EasyModeWidgetDataSource getEasyModeWidgetDataSource(int i6) {
        return new BasePreferenceDataSource$getEasyModeWidgetDataSource$dataSource$1(this, tm.a.S("easy_mode_widget_theme_" + i6), tm.a.S("easy_mode_type_" + i6), tm.a.S("easy_mode_widget_transparency_" + i6), tm.a.b("easy_mode_widget_dark_mode_match_" + i6));
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Point> getFolderGrid() {
        return this.folderGrid;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Point> getFolderGridForCover() {
        return this.folderGridForCover;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public HomeUpDataSource getHomeUp() {
        return getHomeUpDataSource();
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getHotseatCount() {
        return this.hotseatCount;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getHotseatCountForCover() {
        return this.hotseatCountForCover;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public String getSharedPreferencesFileName() {
        return this.fileName;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getWorkspaceCellX() {
        return this.workspaceCellX;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getWorkspaceCellXForCover() {
        return this.workspaceCellXForCover;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getWorkspaceCellY() {
        return this.workspaceCellY;
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public StateFlow<Integer> getWorkspaceCellYForCover() {
        return this.workspaceCellYForCover;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x007f  */
    /* JADX WARN: Code duplicated, block: B:28:0x00be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x0099 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:32:0x0079 A[ADDED_TO_REGION, REMOVE, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:24:0x00b9 -> B:25:0x00bb). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:17:0x007f
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public final java.lang.Object migrateFolderGrid(java.lang.String r13, kotlin.coroutines.Continuation<? super mm.n> r14) {
        /*
            r12 = this;
            boolean r0 = r14 instanceof com.honeyspace.ui.common.preference.BasePreferenceDataSource.C02971
            if (r0 == 0) goto L13
            r0 = r14
            com.honeyspace.ui.common.preference.BasePreferenceDataSource$migrateFolderGrid$1 r0 = (com.honeyspace.ui.common.preference.BasePreferenceDataSource.C02971) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r3 = r1 & r2
            if (r3 == 0) goto L13
            int r1 = r1 - r2
            r0.label = r1
            goto L18
        L13:
            com.honeyspace.ui.common.preference.BasePreferenceDataSource$migrateFolderGrid$1 r0 = new com.honeyspace.ui.common.preference.BasePreferenceDataSource$migrateFolderGrid$1
            r0.<init>(r14)
        L18:
            java.lang.Object r14 = r0.result
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 1
            if (r2 == 0) goto L42
            if (r2 != r3) goto L3a
            java.lang.Object r12 = r0.L$3
            java.util.Iterator r12 = (java.util.Iterator) r12
            java.lang.Object r13 = r0.L$2
            android.content.SharedPreferences$Editor r13 = (android.content.SharedPreferences.Editor) r13
            java.lang.Object r2 = r0.L$1
            android.content.SharedPreferences r2 = (android.content.SharedPreferences) r2
            java.lang.Object r4 = r0.L$0
            com.honeyspace.ui.common.preference.BasePreferenceDataSource r4 = (com.honeyspace.ui.common.preference.BasePreferenceDataSource) r4
            uh.a.l0(r14)
            goto Lbb
        L3a:
            java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
            java.lang.String r13 = "call to 'resume' before 'invoke' with coroutine"
            r12.<init>(r13)
            throw r12
        L42:
            uh.a.l0(r14)
            android.content.Context r14 = r12.context
            r2 = 0
            android.content.SharedPreferences r13 = r14.getSharedPreferences(r13, r2)
            android.content.SharedPreferences$Editor r14 = r13.edit()
            r4 = 2
            mm.f[] r4 = new mm.f[r4]
            mm.f r5 = new mm.f
            java.lang.String r6 = "pref_folder_grid"
            java.lang.String r7 = "Folder.Grid"
            r5.<init>(r6, r7)
            r4[r2] = r5
            mm.f r2 = new mm.f
            java.lang.String r5 = "pref_folder_grid_front"
            java.lang.String r6 = "front_Folder.Grid"
            r2.<init>(r5, r6)
            r4[r3] = r2
            java.util.Map r2 = nm.u.u0(r4)
            java.util.Set r2 = r2.entrySet()
            java.util.Iterator r2 = r2.iterator()
            r11 = r13
            r13 = r12
            r12 = r2
            r2 = r11
        L79:
            boolean r4 = r12.hasNext()
            if (r4 == 0) goto Lbe
            java.lang.Object r4 = r12.next()
            java.util.Map$Entry r4 = (java.util.Map.Entry) r4
            java.lang.Object r5 = r4.getKey()
            java.lang.String r5 = (java.lang.String) r5
            java.lang.Object r4 = r4.getValue()
            r6 = r4
            java.lang.String r6 = (java.lang.String) r6
            r4 = 0
            java.lang.String r7 = r2.getString(r5, r4)
            if (r7 == 0) goto L79
            int r4 = r7.length()
            r5 = 3
            if (r4 != r5) goto L79
            r8 = 0
            r9 = 4
            r10 = 0
            r0.L$0 = r13
            r0.L$1 = r2
            r0.L$2 = r14
            r0.L$3 = r12
            r0.label = r3
            r4 = r13
            r5 = r6
            r6 = r7
            r7 = r8
            r8 = r0
            java.lang.Object r4 = com.honeyspace.sdk.source.PreferenceDataSource.DefaultImpls.save$default(r4, r5, r6, r7, r8, r9, r10)
            if (r4 != r1) goto Lb9
            return r1
        Lb9:
            r4 = r13
            r13 = r14
        Lbb:
            r14 = r13
            r13 = r4
            goto L79
        Lbe:
            r14.apply()
            mm.n r12 = mm.n.f17980a
            return r12
        */
        throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.ui.common.preference.BasePreferenceDataSource.migrateFolderGrid(java.lang.String, kotlin.coroutines.Continuation):java.lang.Object");
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public Object save(String str, Object obj, DisplayType displayType, Continuation<? super n> continuation) {
        return save$suspendImpl(this, str, obj, displayType, continuation);
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public void setDefaultAppsGrid(int i6, int i10) {
        this._applistCellX.setValue(Integer.valueOf(i6));
        this._applistCellY.setValue(Integer.valueOf(i10));
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public void setDefaultFrontHomeGrid(int i6, int i10) {
        MutableStateFlow<Integer> mutableStateFlow = this._workspaceCellXForCover;
        if (mutableStateFlow != null) {
            mutableStateFlow.setValue(Integer.valueOf(i6));
        }
        MutableStateFlow<Integer> mutableStateFlow2 = this._workspaceCellYForCover;
        if (mutableStateFlow2 == null) {
            return;
        }
        mutableStateFlow2.setValue(Integer.valueOf(i10));
    }

    @Override // com.honeyspace.sdk.source.PreferenceDataSource
    public void setDefaultHomeGrid(int i6, int i10) {
        this._workspaceCellX.setValue(Integer.valueOf(i6));
        this._workspaceCellY.setValue(Integer.valueOf(i10));
    }
}
