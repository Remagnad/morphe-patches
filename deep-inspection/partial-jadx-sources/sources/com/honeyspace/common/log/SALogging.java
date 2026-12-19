package com.honeyspace.common.log;

import an.c;
import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.plugin.HPlugInAutoBackup;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.sdk.source.entity.ShortcutItem;
import com.samsung.android.app.SemDualAppManager;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Singleton;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import mm.d;
import mm.n;
import nm.u;
import um.e;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class SALogging implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final String DATE_FORMAT = "yyyy-MM-dd";
    public static final String HOME_SA_STATUS_SHARED_PREFS = "com.sec.android.app.launcher.prefs.sa";
    public static final int INVALID_INT_VALUE = -1;
    public static final long INVALID_LONG_VALUE = -1;
    public static final String INVALID_STRING_VALUE = "";
    private static final int MODE_INDEX = 1;
    private static final String NO_AFFIX = "";
    private static final String NO_AFFIX_DEX = "_D";
    private static final String PREFIX_COVER_DISPLAY_ID = "1";
    private static final String PREFIX_MAIN_DISPLAY_ID = "0";
    private static final String STATUS_APPS = "status_apps";
    private static final String STATUS_EDGE = "status_edge";
    private static final String STATUS_FINDER = "status_finder";
    private static final String STATUS_HOME = "status_home";
    private static final long STATUS_LOGGING_INTERVAL = 21600000;
    private static final String STATUS_LOGGING_LAST_DATE_KEY = "status_logging_last_date";
    private static final String STATUS_RECENTS = "status_recents";
    private static final String SUFFIX_LANDSCAPE_ID = "_L";
    private static final String SUFFIX_LANDSCAPE_ID_DEX = "_L_D";
    private final MutableStateFlow<LocalDateTime> _statusLoggingEvent;
    private final HPlugInAutoBackup autoBackup;
    private final Context context;
    private final DeviceStatusSource deviceStatusSource;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private final d sharedPref$delegate;
    private final StateFlow<LocalDateTime> statusLoggingEvent;
    private final DateTimeFormatter statusLoggingLastDateFormatter;
    private final String tag;

    /* JADX INFO: renamed from: com.honeyspace.common.log.SALogging$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.common.log.SALogging$1", f = "SALogging.kt", i = {}, l = {64}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return SALogging.this.new AnonymousClass1(continuation);
        }

        /* JADX WARN: Code duplicated, block: B:11:0x0025 A[RETURN] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:10:0x0023 -> B:12:0x0026). Please report as a decompilation issue!!! */
        /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
            jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached at block B:11:0x0025
            	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
            	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
            	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
            */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final java.lang.Object invokeSuspend(java.lang.Object r6) {
            /*
                r5 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r5.label
                r2 = 1
                if (r1 == 0) goto L17
                if (r1 != r2) goto Lf
                uh.a.l0(r6)
                goto L26
            Lf:
                java.lang.IllegalStateException r5 = new java.lang.IllegalStateException
                java.lang.String r6 = "call to 'resume' before 'invoke' with coroutine"
                r5.<init>(r6)
                throw r5
            L17:
                uh.a.l0(r6)
            L1a:
                r5.label = r2
                r3 = 21600000(0x1499700, double:1.0671818E-316)
                java.lang.Object r6 = kotlinx.coroutines.DelayKt.delay(r3, r5)
                if (r6 != r0) goto L26
                return r0
            L26:
                java.time.LocalDateTime r6 = java.time.LocalDateTime.now()
                com.honeyspace.common.log.SALogging r1 = com.honeyspace.common.log.SALogging.this
                java.lang.String r3 = "status logging is updated."
                com.honeyspace.common.log.LogTagBuildersKt.info(r1, r3)
                com.honeyspace.common.log.SALogging r1 = com.honeyspace.common.log.SALogging.this
                kotlinx.coroutines.flow.MutableStateFlow r1 = com.honeyspace.common.log.SALogging.access$get_statusLoggingEvent$p(r1)
                r1.setValue(r6)
                com.honeyspace.common.log.SALogging r1 = com.honeyspace.common.log.SALogging.this
                com.honeyspace.common.plugin.HPlugInAutoBackup r1 = com.honeyspace.common.log.SALogging.access$getAutoBackup$p(r1)
                com.honeyspace.common.log.SALogging r3 = com.honeyspace.common.log.SALogging.this
                java.time.format.DateTimeFormatter r3 = com.honeyspace.common.log.SALogging.access$getStatusLoggingLastDateFormatter$p(r3)
                java.lang.String r6 = r3.format(r6)
                java.lang.String r3 = "statusLoggingLastDateFormatter.format(now)"
                gi.k.l(r6, r3)
                java.lang.String r3 = "yyyy-MM-dd"
                r1.run(r6, r3)
                goto L1a
            */
            throw new UnsupportedOperationException("Method not decompiled: com.honeyspace.common.log.SALogging.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
            return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public static final class Constants {

        public static final class Detail {
            public static final String CLOSE_BY_BACK_KEY = "1";
            public static final String CLOSE_BY_HOME_KEY = "3";
            public static final String CLOSE_BY_OTHERS = "4";
            public static final String CLOSE_BY_TAP = "2";
            public static final String DEEP_SHORTCUT_TYPE = "DeepShortcut";
            public static final String DETAIL_VALUE_1 = "1";
            public static final String DETAIL_VALUE_2 = "2";
            public static final String FOLDER_TYPE = "Folder";
            public static final Detail INSTANCE = new Detail();
            public static final String ITEMS_ADDED_TO_HOTSEAT_FROM_APPS = "2";
            public static final String ITEMS_ADDED_TO_HOTSEAT_FROM_ETC = "3";
            public static final String ITEMS_ADDED_TO_HOTSEAT_FROM_HOME = "1";
            public static final String ITEM_CLICK_APP = "3";
            public static final String ITEM_CLICK_APP_FOLDER = "6";
            public static final String ITEM_CLICK_DEEP_SHORTCUT_POSTFIX = "DeepShortcut";
            public static final String ITEM_CLICK_HOME = "1";
            public static final String ITEM_CLICK_HOME_FOLDER = "4";
            public static final String ITEM_CLICK_HOTSEAT = "2";
            public static final String ITEM_CLICK_HOTSEAT_FOLDER = "5";
            public static final String ITEM_CLICK_PAIR_SHORTCUT_POSTFIX = "PairedShortcut";
            public static final String ITEM_CLICK_SHORTCUT_POSTFIX = "Shortcut";
            public static final String KEY_DET = "det";
            public static final String KEY_LOCATION = "Location";
            public static final String KEY_LOCATION_DETAIL = "LocationDetail";
            public static final String KEY_METHOD = "Method";
            public static final String KEY_PACKAGE_NAME = "PackageName";
            public static final String KEY_TYPE = "type";
            public static final String LAUNCHED_IN_DEX = "2";
            public static final String LAUNCHED_IN_HOME = "1";
            public static final String LOCATION_HOTSEAT = "Hotseat";
            public static final String LOCATION_RECENTS = "Recents";
            public static final String NEW_DEX_HOTSEAT_ITEM_POSITION = "HotseatLocation";
            public static final String NEW_DEX_RUNNING_ITEM_POSITION = "RunningLocation";
            public static final String PAIR_APPS_TYPE = "PairedShortcut";
            public static final int PIN_REQUEST_ADD_BUTTON = 2;
            public static final int PIN_REQUEST_LONG_CLICK = 1;
            public static final String SEPARATOR = "_";
            public static final String SHORTCUT_TYPE = "Shortcut";
            public static final String TYPE_NORMAL_WIDGET = "1";
            public static final String TYPE_STACKED_WIDGET = "2";

            private Detail() {
            }
        }

        public static final class Event {
            public static final String ADD_ITEMS_ON_HOTSEAT = "1080";
            public static final String ADD_PAIR_APPS = "1038";
            public static final String ADD_PINNED_SHORTCUT = "1039";
            public static final String ADD_PINNED_SHORTCUT_FROM_APP_OPTIONS = "1040";
            public static final String ADD_SHORTCUT_ADD_TO_HOME_QUICK_OPTION = "1071";
            public static final String ADD_SHORTCUT_DRAGNDROP_MULTIPLE_ITEM_AUTO = "1075";
            public static final String ADD_SHORTCUT_DRAGNDROP_MULTIPLE_ITEM_MANUAL = "1077";
            public static final String ADD_SHORTCUT_DRAGNDROP_SINGLE_ITEM_AUTO = "1074";
            public static final String ADD_SHORTCUT_DRAGNDROP_SINGLE_ITEM_MANUAL = "1076";
            public static final String ADD_SHORTCUT_LONG_PRESS_MULTIPLE_ITEM = "1079";
            public static final String ADD_SHORTCUT_LONG_PRESS_SINGLE_ITEM = "1078";
            public static final String ADD_SHORTCUT_PINNING_POPUP_ADD_BUTTON = "1072";
            public static final String ADD_SHORTCUT_PINNING_POPUP_LONG_PRESS = "1073";
            public static final String ADD_SHORTCUT_PLAY_STORE = "1070";
            public static final String ADD_TO_FOLDER_GESTURE = "1057";
            public static final String ALL_APPS_OPEN_IN_TASKBAR = "9014";
            public static final String APPLY_CLEAN_UP = "2055";
            public static final String APPLY_HIDE_APPS = "3050";
            public static final String APPS_ADD_TO_HOME_DRAM_TO_BOTTOM = "2035";
            public static final String APPS_ADD_TO_HOME_DRAM_TO_TOP = "2034";
            public static final String APPS_ADD_TO_HOME_LONG_PRESS = "2036";
            public static final String APPS_CLEAN_UP_PAGES = "2011";
            public static final String APPS_FOLDER_LAUNCH_RANK = "3010";
            public static final String APPS_GRID_APPLY = "7020";
            public static final String APPS_GRID_BNR = "7034";
            public static final String APPS_GRID_CANCEL = "7019";
            public static final String APPS_GRID_CHANGE_TO_10X5 = "7045";
            public static final String APPS_GRID_CHANGE_TO_10X6 = "7051";
            public static final String APPS_GRID_CHANGE_TO_3X5 = "7042";
            public static final String APPS_GRID_CHANGE_TO_4X5 = "7032";
            public static final String APPS_GRID_CHANGE_TO_4X6 = "7021";
            public static final String APPS_GRID_CHANGE_TO_5X5 = "7033";
            public static final String APPS_GRID_CHANGE_TO_5X6 = "7022";
            public static final String APPS_GRID_CHANGE_TO_6X5 = "7035";
            public static final String APPS_GRID_CHANGE_TO_6X6 = "7036";
            public static final String APPS_GRID_CHANGE_TO_8X5 = "7043";
            public static final String APPS_GRID_CHANGE_TO_8X6 = "7044";
            public static final String APPS_SEARCH_BAR = "2007";
            public static final String APPS_SETTINGS = "2012";
            public static final String APPS_SORT = "2010";
            public static final String APPS_SORT_CANCEL = "2015";
            public static final String APPS_SORT_STATUS = "2014";
            public static final String APP_TWO_HAND_DRAG_AND_DROP = "1066";
            public static final String CANCEL_ADDING_WIDGET = "1035";
            public static final String CANCEL_CLEAN_UP = "2054";
            public static final String CANCEL_DELETE_FOLDER_POPUP = "1087";
            public static final String CANCEL_DISABLE_POPUP = "1083";
            public static final String CANCEL_HIDE_APPS = "3053";
            public static final String CANCEL_PIN_SHORTCUT = "1042";
            public static final String CANCEL_UNINSTALL_POPUP = "1085";
            public static final String CHANGE_FOLDER_COLOR = "3007";
            public static final String CHANGE_PAGE = "2056";
            public static final String CLICK_ABOUT_PAGE = "7026";
            public static final String CLICK_ADD_APPS_TO_HOME = "7031";
            public static final String CLICK_APPS_BUTTON = "7005";
            public static final String CLICK_APPS_SCREEN_GRID = "7004";
            public static final String CLICK_APP_ICON_BADGES = "7007";
            public static final String CLICK_APP_OPTION_APP = "1020";
            public static final String CLICK_COVER_MIRRORING_APPLY = "7049";
            public static final String CLICK_COVER_MIRRORING_OFF = "7048";
            public static final String CLICK_COVER_MIRRORING_ON = "7047";
            public static final String CLICK_COVER_MIRRORING_SETTING = "7011";
            public static final String CLICK_COVER_MIRRORING_USED_PERIOD = "7050";
            public static final String CLICK_FOLDER_GRID_SETTING = "7010";
            public static final String CLICK_HANDOFF = "11102";
            public static final String CLICK_HIDE_APPS = "7006";
            public static final String CLICK_HOME_SCREEN_GRID = "7003";
            public static final String CLICK_HOME_SCREEN_LAYOUT = "7002";
            public static final String CLICK_ICON_IN_TASKBAR = "9011";
            public static final String CLICK_LOCK_HOME_SCREEN_LAYOUT = "7009";
            public static final String CLICK_MEDIA_PAGE_SETTING = "7052";
            public static final String CLICK_NAVIGATE_UP = "7001";
            public static final String CLICK_OPEN_QUICK_PANEL = "7025";
            public static final String CLICK_PORTRAIT_MODE_ONLY = "7029";
            public static final String CLICK_QUICK_ACCESS_FINDER = "7045";
            public static final String CLICK_QUICK_OPTION_APP = "1017";
            public static final String CLICK_QUICK_OPTION_FOLDER = "1018";
            public static final String CLICK_QUICK_OPTION_SHORTCUT = "1082";
            public static final String CLICK_QUICK_OPTION_STACKED_WIDGET = "102A";
            public static final String CLICK_QUICK_OPTION_WIDGET = "1019";
            public static final String CLICK_ROTATE_TO_LANDSCAPE = "7046";
            public static final String CLOSE_ALL = "5104";
            public static final String CLOSE_AN_APP = "5105";
            public static final String CLOSE_HANDOFF_CUE = "5151";
            public static final String CLOSE_QUICK_OPTIONS = "1050";
            public static final String CREATE_FOLDER_COMBINED_TWO_ITEMS = "1056";
            public static final String CREATE_STACK = "101A";
            public static final String DIRECT_SWITCH_PREVIOUS_APP = "5131";
            public static final String DISABLE_DISABLE_POPUP = "1084";
            public static final String DISMISS_NOTIFICATION = "1023";
            public static final String DONE_RESIZING_WIDGET = "1034";
            public static final String DOUBLE_TAP_TO_SLEEP = "1047";
            public static final String EDGE_PRESS_AND_HOLD_ON_OVERLAY_APPS = "2062";
            public static final String EDGE_TAP_ON_OVERLAY_APPS = "2061";
            public static final String EDGE_TAP_ON_SEARCH_RESULT = "2064";
            public static final String EDGE_TAP_SEARCH_BAR = "2063";
            public static final String EDIT_ADD_PAGE = "6015";
            public static final String EDIT_CANCEL_DELETE_PAGE = "6010";
            public static final String EDIT_CHANGE_DEFAULT_HOME = "6001";
            public static final String EDIT_DELETE_PAGE = "6011";
            public static final String EDIT_ENABLE_MINUS_ONE_PAGE = "6018";
            public static final String EDIT_ENTER_SETTINGS = "6007";
            public static final String EDIT_ENTER_THEMES = "6017";
            public static final String EDIT_ENTER_WALLPAPERS = "6016";
            public static final String EDIT_ENTER_WIDGETS = "6006";
            public static final String EDIT_MINUS_ONE_PAGE_CONTENTS = "6019";
            public static final String EDIT_MOVE_PAGE = "6008";
            public static final String EDIT_REMOVE_PAGE = "6002";
            public static final String ENTER_APPS = "1010";
            public static final String ENTER_EDIT = "1005";
            public static final String ENTER_HOME = "2006";
            public static final String ENTER_MINUS_ONE_PAGE = "1062";
            public static final String ENTER_RECENTS = "5160";
            public static final String ENTER_RESIZING_WIDGET = "1033";
            public static final String EXIT_DOCKING = "1037";
            public static final String EXIT_FOLDER_COLOR = "3008";
            public static final String FOLDER_ADD_APPS = "3006";
            public static final String FOLDER_ADD_APPS_ADD = "3040";
            public static final String FOLDER_ADD_APPS_CANCEL = "3043";
            public static final String FOLDER_ADD_APPS_SEARCH = "3041";
            public static final String FOLDER_ADD_APPS_VOICE_SEARCH = "3042";
            public static final String FOLDER_CLOSE = "3017";
            public static final String FOLDER_COLOR_PICKER = "3005";
            public static final String FOLDER_OPEN_IN_TASKBAR = "9013";
            public static final String FOLDER_RENAME = "3004";
            public static final String FOLDER_TRANSPARENCY = "3009";
            public static final String FROM_RECENT_PRESS_AND_HOLD_ON_OVERLAY_APPS = "2066";
            public static final String FROM_RECENT_TAP_ON_OVERLAY_APPS = "2065";
            public static final String FROM_RECENT_TAP_ON_SEARCH_RESULT = "2068";
            public static final String FROM_RECENT_TAP_SEARCH_BAR = "2067";
            public static final String HIDE_FLOATING_TASKBAR = "9022";
            public static final String HIDE_TASKBAR = "9016";
            public static final String HOME_FOLDER_LAUNCH_RANK = "1045";
            public static final String HOME_GRID_APPLY = "7015";
            public static final String HOME_GRID_BNR = "7035";
            public static final String HOME_GRID_CANCEL = "7014";
            public static final String HOME_GRID_CHANGE_TO_10X5 = "7040";
            public static final String HOME_GRID_CHANGE_TO_10X6 = "7041";
            public static final String HOME_GRID_CHANGE_TO_3X5 = "7037";
            public static final String HOME_GRID_CHANGE_TO_4X4 = "7028";
            public static final String HOME_GRID_CHANGE_TO_4X5 = "7016";
            public static final String HOME_GRID_CHANGE_TO_4X6 = "7017";
            public static final String HOME_GRID_CHANGE_TO_5X5 = "7018";
            public static final String HOME_GRID_CHANGE_TO_5X6 = "7027";
            public static final String HOME_GRID_CHANGE_TO_6X5 = "7029";
            public static final String HOME_GRID_CHANGE_TO_8X5 = "7038";
            public static final String HOME_GRID_CHANGE_TO_8X6 = "7039";
            public static final String HOME_SCREEN_LAYOUT_APPLY = "7008";
            public static final String HOME_SCREEN_LAYOUT_HOMEANDAPPS = "7023";
            public static final String HOME_SCREEN_LAYOUT_HOMEONLY = "7024";
            public static final String HOW_PIN_SHORTCUT = "1041";
            public static final Event INSTANCE = new Event();
            public static final String KEEP_OPEN_FOR_QUICK_LAUNCHING = "5121";
            public static final String LAUNCH_APP = "1001";
            public static final String LAUNCH_SECOND_APP = "1002";
            public static final String LAUNCH_SUGGESTED_APPS = "5120";
            public static final String LAUNCH_WIDGET = "1003";
            public static final String LOCK_HOME_MOVE_APP = "1089";
            public static final String LOCK_HOME_MOVE_FOLDER = "1091";
            public static final String LOCK_HOME_MOVE_WIDGET = "1090";
            public static final String LONG_CLICK_ICON_IN_TASKBAR = "9012";
            public static final String LONG_PRESS_AND_MAKE_MW = "5127";
            public static final String MENU_CONTACT_US = "2013";
            public static final String MORE_APP_INFO = "5112";
            public static final String MORE_CONTACT_US = "5111";
            public static final String MORE_GO_TO_SETTINGS = "5119";
            public static final String MORE_OPTIONS = "5116";
            public static final String MOVE_APP = "1027";
            public static final String MOVE_APP_FROM_FOLDER = "3018";
            public static final String MOVE_APP_TO_OTHER_FOLDER = "3023";
            public static final String MOVE_FOLDER = "1029";
            public static final String MOVE_FROM_FOLDER_DRAG_TO_BOTTOM = "3022";
            public static final String MOVE_FROM_FOLDER_DRAG_TO_TOP = "3021";
            public static final String MOVE_TO_HOTSEAT = "1030";
            public static final String MOVE_WIDGET = "1028";
            public static final String MULTISELECT_CANCEL = "1060";
            public static final String MULTISELECT_CREATE_FOLDER = "1054";
            public static final String MULTISELECT_DISABLE = "1052";
            public static final String MULTISELECT_MOVE_ITEM = "1058";
            public static final String MULTISELECT_REMOVE = "1053";
            public static final String MULTISELECT_UNINSTALL = "1051";
            public static final String MW_PRESS_AND_HOLD_ON_OVERLAY_APPS = "2070";
            public static final String MW_TAP_ON_OVERLAY_APPS = "2069";
            public static final String MW_TAP_ON_SEARCH_RESULT = "2072";
            public static final String MW_TAP_SEARCH_BAR = "2071";
            public static final String NAVIGATE_PAGE = "1004";
            public static final String NEW_DEX_CLICK_ICON_IN_TASKBAR = "D081";
            public static final String NEW_DEX_LONG_CLICK_ICON_IN_TASKBAR = "D012";
            public static final String NEW_DEX_OPEN_MULTI_INSTANCE_SALVES_TASKBAR = "D073";
            public static final String NEW_DEX_TAP_ALL_APPS_TASKBAR = "D084";
            public static final String NEW_DEX_TAP_FOLDER_TASKBAR = "D083";
            public static final String NEW_DEX_TAP_MORE_RUNNING = "D071";
            public static final String NEW_DEX_TAP_MULTI_INSTANCE_WINDOW_TASKBAR = "D074";
            public static final String NEW_DEX_VIEW_QUICK_OPTION_TASKBAR = "D072";
            public static final String OK_DELETE_FOLDER_POPUP = "1088";
            public static final String OK_UNINSTALL_POPUP = "1086";
            public static final String OPEN_APP_OPTIONS = "5102";
            public static final String OPEN_CONTINUOUS_APP = "5150";
            public static final String OPEN_QUICK_PANEL_WITH_GESTURE = "1043";
            public static final String OPEN_RECENT_APP = "5101";
            public static final String OPEN_SEARCH_APPS_WITH_GESTURE = "1344";
            public static final String OPTIONS_LOCK_APP = "5114";
            public static final String OPTIONS_OPEN_IN_FULL_SCREEN_VIEW = "5135";
            public static final String OPTIONS_OPEN_IN_POPUP_VIEW = "5118";
            public static final String OPTIONS_OPEN_IN_SPLIT_SCREEN_VIEW = "5117";
            public static final String OPTIONS_PIN_THIS_APP = "5115";
            public static final String PRESS_CTRL_F_BY_BT_KEYBOARD = "8001";
            public static final String QUICK_OPTIONS_APP = "1007";
            public static final String QUICK_OPTIONS_FOLDER = "1008";
            public static final String QUICK_OPTIONS_SHORTCUT = "1081";
            public static final String QUICK_OPTIONS_WIDGET = "1009";
            public static final String QUICK_SWITCH = "9015";
            public static final String REMOVE_FROM_HOTSEAT = "1031";
            public static final String RESIZE_WIDGET = "1048";
            public static final String ROTATE_LAUNCHER = "1063";
            public static final String ROTATE_LAUNCHER_MANUAL = "1065";
            public static final String ROTATE_LAUNCHER_SYSTEM = "1064";
            public static final String SEARCH_FROM_HOME = "7345";
            public static final String SEARCH_HIDE_APPS = "3051";
            public static final String SELECT_FGS = "5153";
            public static final String SELECT_SEARCH = "5107";
            public static final String SHOW_FLOATING_TASKBAR = "9021";
            public static final String SHOW_HANDOFF = "11101";
            public static final String SHOW_TASKBAR = "9017";
            public static final String STACKED_WIDGET_ADDWIDGET = "5023";
            public static final String STACKED_WIDGET_ADD_MAXIMUM = "5025";
            public static final String STACKED_WIDGET_AUTOROTATION = "5021";
            public static final String STACKED_WIDGET_DELETEWIDGET = "5022";
            public static final String STACKED_WIDGET_REORDERING = "5026";
            public static final String STACKED_WIDGET_SWIPE = "5024";
            public static final String START_DOCKING = "1036";
            public static final String START_FINDER_FROM = "FD_101";
            public static final String START_NEW_DEX = "D000";
            public static final String STOP_KEEPING_OPEN = "5123";
            public static final String SUGGESTED_APPS = "5108";
            public static final String SUW_HOME_SCREEN_LAYOUT_APPLY = "7108";
            public static final String SUW_HOME_SCREEN_LAYOUT_HOMEANDAPPS = "7123";
            public static final String SUW_HOME_SCREEN_LAYOUT_HOMEONLY = "7124";
            public static final String TASKBAR_PRESS_AND_HOLD_ON_OVERLAY_APPS = "9132";
            public static final String TASKBAR_TAP_FOLDER_ON_OVERLAY_APPS = "9135";
            public static final String TASKBAR_TAP_ON_OVERLAY_APPS = "9131";
            public static final String TASKBAR_TAP_ON_SEARCH_RESULT = "9134";
            public static final String TASKBAR_TAP_SEARCH_BAR = "9133";
            public static final String TASKBAR_TWO_HAND_DRAG_AND_DROP = "9018";
            public static final String UNLOCK_APP = "5103";
            public static final String VIEW_MAIN_NOTIFICATION = "1021";
            public static final String VIEW_SUB_NOTIFICATION = "1022";
            public static final String VOICE_SEARCH_HIDE_APPS = "3052";
            public static final String WIDGET_ADD = "1068";
            public static final String WIDGET_ADD_FROM_LIST = "4012";
            public static final String WIDGET_CLOSE_SCREEN = "5009";
            public static final String WIDGET_HEADER_CLOSE = "4011";
            public static final String WIDGET_HEADER_OPEN = "4010";
            public static final String WIDGET_SEARCH = "5001";
            public static final String WIDGET_VOICE_SEARCH = "5002";

            private Event() {
            }
        }

        public static final class Screen {
            public static final String APPS_CLEAN_UP_PAGES = "205";
            public static final String APPS_FOLDER_ADD_APPS = "405";
            public static final String APPS_FOLDER_PRIMARY = "401";
            public static final String APPS_FOLDER_QUICK_OPTIONS = "402";
            public static final String APPS_FOLDER_SELECTED = "403";
            public static final String APPS_FOLDER_SELECT_MODE = "404";
            public static final String APPS_PAGE = "201";
            public static final String APPS_QUICK_OPTIONS = "202";
            public static final String APPS_SELECTED = "203";
            public static final String APPS_SELECT_MODE = "204";
            public static final String APPS_SORT_STATUS = "206";
            public static final String EDIT_STACKED_WIDGETS = "503";
            public static final String FINDER_PAGE = "FD_1002";
            public static final String HOME_ADD_SHORTCUT = "106";
            public static final String HOME_ADD_WIDGET = "107";
            public static final String HOME_DOCKING_MODE = "105";
            public static final String HOME_FOLDER_ADD_APPS = "305";
            public static final String HOME_FOLDER_PAGE = "301";
            public static final String HOME_FOLDER_QUICK_OPTIONS = "302";
            public static final String HOME_FOLDER_SELECTED = "303";
            public static final String HOME_FOLDER_SELECT_MODE = "304";
            public static final String HOME_PAGE = "101";
            public static final String HOME_PAGE_DEFAULT = "100";
            public static final String HOME_PAGE_EDIT = "601";
            public static final String HOME_QUICK_OPTIONS = "102";
            public static final String HOME_SELECTED = "103";
            public static final String HOME_SELECT_MODE = "104";
            public static final Screen INSTANCE = new Screen();
            public static final String NEW_DEX_TASKBAR = "900";
            public static final String OVERLAY_APPS_FROM_EDGE = "209";
            public static final String OVERLAY_APPS_FROM_MW = "208";
            public static final String OVERLAY_APPS_FROM_RECENT = "207";
            public static final String OVERLAY_APPS_TASKBAR = "910";
            public static final String RECENTS = "500";
            public static final String RECENTS_HANDOFF = "111";
            public static final String SETTINGS_APPS_GRID = "704";
            public static final String SETTINGS_COVER_MIRRORING = "707";
            public static final String SETTINGS_HIDE_APPS = "706";
            public static final String SETTINGS_HOME_GRID = "703";
            public static final String SETTINGS_LAYOUT = "702";
            public static final String SETTINGS_LIST = "701";
            public static final String TASKBAR = "900";
            public static final String TASKBAR_APPS = "910";
            public static final String TASKBAR_SHOW_RECENT_APPS = "902";
            public static final String WIDGET_EXPANDED_LIST = "502";
            public static final String WIDGET_FOLDER = "406";
            public static final String WIDGET_LIST = "501";

            private Screen() {
            }
        }

        public static final class Status {
            public static final String ACTIVE_PANELS = "EG_1133";
            public static final String ADD_APPS_TO_HOME = "0077";
            public static final String APPS_APP_ICON_COUNT = "0064";
            public static final String APPS_BUTTON = "0073";
            public static final String APPS_FOLDER_APP_COUNT = "0090";
            public static final String APPS_FOLDER_APP_LIST = "0080";
            public static final String APPS_FOLDER_COLOR = "0088";
            public static final String APPS_FOLDER_COUNT = "0062";
            public static final String APPS_FOLDER_CUSTOM_NAME = "0024";
            public static final String APPS_FOLDER_NOT_DEFAULT_COLOR_COUNT = "0065";
            public static final String APPS_PAGE_COUNT = "0063";
            public static final String APPS_SCREEN_GRID = "0072";
            public static final String APPS_SCREEN_MIRRORING_GRID = "00A3";
            public static final String APPS_SORT_STATUS = "0066";
            public static final String APP_ICON_BADGE = "0083";
            public static final String COUNT_KEEP_OPENED_TASK = "5125";
            public static final String COUNT_LOCKED_TASK = "5126";
            public static final String COVER_MIRRORING = "00A1";
            public static final String DEFAULT_APP_ICON_LIST = "0050";
            public static final String DEFAULT_PAGE_INDEX = "0049";
            public static final String DEFAULT_WIDGET_COUNT = "0022";
            public static final String DEFAULT_WIDGET_LIST = "0051";
            public static final String DOWN_PANELS_COUNT = "EG_1134";
            public static final String DOWN_PANELS_SELECTED_COUNT = "EG_1135";
            public static final String EIGHTH_HOTSEAT_APP = "0093";
            public static final String ELEVENTH_HOTSEAT_APP = "0096";
            public static final String ENTER_COUNT_OF_GSW = "0058";
            public static final String FIFTH_HOTSEAT_APP = "0046";
            public static final String FIRST_HOTSEAT_APP = "0042";
            public static final String FOLDER_GRID = "0173";
            public static final String FOURTEENTH_HOTSEAT_APP = "0099";
            public static final String FOURTH_HOTSEAT_APP = "0045";
            public static final String FRONT_APPS_SCREEN_GRID = "1072";
            public static final String FRONT_HOME_SCREEN_GRID = "1071";
            public static final String HANDLER_AREA = "EG_1190";
            public static final String HANDLER_POSITION = "EG_1191";
            public static final String HANDLER_SIZE = "EG_1194";
            public static final String HANDLER_TRANSPARENCY = "EG_1192";
            public static final String HANDLER_VIBRATION = "EG_1193";
            public static final String HANDLER_WIDTH = "EG_1195";
            public static final String HANDLE_COLOR_SET = "EG_1137";
            public static final String HIDE_APPS_COUNT = "007A";
            public static final String HIDE_APPS_LIST = "007B";
            public static final String HOME_1X1_SHORTCUT_COUNT = "0055";
            public static final String HOME_AND_APPS_SCREEN_GRID = "0087";
            public static final String HOME_APP_ICON_COUNT = "0053";
            public static final String HOME_APP_ICON_LIST = "0047";
            public static final String HOME_EMPTY_PAGE_COUNT = "0056";
            public static final String HOME_FOLDER_APP_COUNT = "0085";
            public static final String HOME_FOLDER_APP_LIST = "0079";
            public static final String HOME_FOLDER_COLOR = "0089";
            public static final String HOME_FOLDER_COUNT = "0041";
            public static final String HOME_FOLDER_CUSTOM_NAME = "0023";
            public static final String HOME_FOLDER_NOT_DEFAULT_COLOR_COUNT = "0057";
            public static final String HOME_PAGE_COUNT = "0052";
            public static final String HOME_PAIR_SHORTCUT_COUNT = "0081";
            public static final String HOME_PINNED_SHORTCUT_COUNT = "0082";
            public static final String HOME_SCREEN_GRID = "0071";
            public static final String HOME_SCREEN_MIRRORING_GRID = "00A2";
            public static final String HOME_SCREEN_MODE = "0070";
            public static final String HOME_WIDGET_COUNT = "0054";
            public static final String HOME_WIDGET_LIST = "0048";
            public static final String HOTSEAT_FOLDERS_COUNT = "0021";
            public static final String HOTSEAT_ITEMS_COUNT = "0020";
            public static final Status INSTANCE = new Status();
            public static final String KEY_SEARCH_FOR_PLACE = "FD_com.samsung.android.app.galaxyfinder/branch";
            public static final String KEY_SELECT_SEARCH_LOCATIONS = "FD_key_select_search_locations";
            public static final String KEY_SHOW_DOWNLOADS_SCREENSHOTS = "FD_key_show_downloads_screenshots";
            public static final String KEY_SHOW_HIDDEN_APPS = "FD_key_show_hidden_apps";
            public static final String KEY_SHOW_SEARCH_HISTORY = "FD_key_show_search_history";
            public static final String KEY_SHOW_SEARCH_SUGGESTION = "FD_key_show_search_suggestion";
            public static final String KEY_SHOW_SUGGESTED_APPS = "FD_key_show_suggested_apps";
            public static final String KEY_SHOW_SUGGESTED_SETTINGS = "FD_key_show_suggested_settings";
            public static final String KEY_SUGGESTED_APPS_ROW = "FD_suggested_apps_row";
            public static final String LOCATION_OF_GSW = "0061";
            public static final String LOCK_HOME_SCREEN_LAYOUT = "0084";
            public static final String MINUS_ONE_PAGE = "0069";
            public static final String MINUS_ONE_PAGE_ON_OFF = "6069";
            public static final String NAVI_TYPE_HOTSEAT_RECENT_MAX = "9010";
            public static final String NINTH_HOTSEAT_APP = "0094";
            public static final String NUMBER_OF_EMPTY_CELLS_AFTER_LAST_ITEM = "0012";
            public static final String NUMBER_OF_EMPTY_CELLS_BEFORE_LAST_ITEM = "0011";
            public static final String NUMBER_OF_HOME_COMPONENTS = "0032";
            public static final String NUMBER_OF_STACKED_WIDGETS_ON_HOME = "003B";
            public static final String NUMBER_OF_WIDGETS_IN_STACKED_WIDGETS = "003C";
            public static final String OPEN_QUICK_PANEL = "0076";
            public static final String PAGE_OF_GSW = "0060";
            public static final String PORTRAIT_MODE_ONLY = "0078";
            public static final String QUICK_ACCESS_FINDER = "0086";
            public static final String RECENT_APPS_IN_TASKBAR = "9009";
            public static final String RESTORED_APP_ICON_ON_APPS = "0030";
            public static final String RESTORED_APP_ICON_ON_HOME = "0026";
            public static final String RESTORED_APP_ICON_ON_HOME_ONLY = "0326";
            public static final String RESTORED_FOLDER_ON_APPS = "0031";
            public static final String RESTORED_FOLDER_ON_HOME = "0027";
            public static final String RESTORED_FOLDER_ON_HOME_ONLY = "0327";
            public static final String RESTORED_HOME_MODE = "0025";
            public static final String RESTORED_SHORTCUTS_ON_HOME = "0028";
            public static final String RESTORED_SHORTCUTS_ON_HOME_ONLY = "0328";
            public static final String RESTORED_WIDGET_ON_HOME = "0029";
            public static final String RESTORED_WIDGET_ON_HOME_ONLY = "0329";
            public static final String ROTATE_TO_LANDSCAPE = "0091";
            public static final String SECOND_HOTSEAT_APP = "0043";
            public static final String SEVENTH_HOTSEAT_APP = "0068";
            public static final String SHOW_HIDE_TASKBAR = "9008";
            public static final String SHOW_ON = "EG_1138";
            public static final String SIXTH_HOTSEAT_APP = "0067";
            public static final String SIZE_OF_GSW = "0059";
            public static final String STACKED_WIDGETS_ON_HOME_SCREEN = "003A";
            public static final String STACKED_WIDGET_AUTO_ROTATE = "003D";
            public static final String SUGGESTED_APPS_SETTING = "5130";
            public static final String TASKBAR_APP_ICON_COUNT = "9003";
            public static final String TASKBAR_DEEP_SHORTCUTS_COUNT = "9005";
            public static final String TASKBAR_FOLDER_COUNT = "9007";
            public static final String TASKBAR_ITEMS_COUNT = "9002";
            public static final String TASKBAR_ON_OFF = "9001";
            public static final String TASKBAR_PAIR_SHORTCUTS_COUNT = "9006";
            public static final String TASKBAR_SHORTCUTS_COUNT = "9004";
            public static final String TENTH_HOTSEAT_APP = "0095";
            public static final String THIRD_HOTSEAT_APP = "0044";
            public static final String THIRTEENTH_HOTSEAT_APP = "0098";
            public static final String TWELFTH_HOTSEAT_APP = "0097";
            public static final String USING_EDGE_PANEL = "EG_1131";
            public static final String USING_MOVE_FROM_ANY_SCREEN = "EG_1136";
            public static final String USING_NUM_Of_PANELS = "EG_1132";

            private Status() {
            }
        }
    }

    public enum HomeMode {
        HOME_AND_APPS("0"),
        HOME_ONLY("3"),
        EASY_MODE(Constants.Detail.ITEM_CLICK_HOTSEAT_FOLDER);

        private final String prefix;

        HomeMode(String str) {
            this.prefix = str;
        }

        public final String getPrefix() {
            return this.prefix;
        }
    }

    @Inject
    public SALogging(@ApplicationContext Context context, DeviceStatusSource deviceStatusSource, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, HPlugInAutoBackup hPlugInAutoBackup) {
        k.m(context, "context");
        k.m(deviceStatusSource, "deviceStatusSource");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher, "ioDispatcher");
        k.m(hPlugInAutoBackup, "autoBackup");
        this.context = context;
        this.deviceStatusSource = deviceStatusSource;
        this.autoBackup = hPlugInAutoBackup;
        this.tag = "SALogging";
        this.sharedPref$delegate = k.G(new SALogging$sharedPref$2(this));
        MutableStateFlow<LocalDateTime> MutableStateFlow = StateFlowKt.MutableStateFlow(null);
        this._statusLoggingEvent = MutableStateFlow;
        this.statusLoggingEvent = FlowKt.asStateFlow(MutableStateFlow);
        this.statusLoggingLastDateFormatter = DateTimeFormatter.ofPattern(DATE_FORMAT);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new AnonymousClass1(null), 2, null);
    }

    private final String changeIdByDisplayType(String str, HomeMode homeMode) {
        if (str.length() < 4 || homeMode != HomeMode.HOME_AND_APPS) {
            return str;
        }
        String strSubstring = str.substring(1);
        k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
        return "1".concat(strSubstring);
    }

    private final String changeIdByHomeMode(String str, HomeMode homeMode) {
        return (1 >= str.length() || homeMode == HomeMode.HOME_AND_APPS) ? str : dn.n.A0(str, new c(1, 1), homeMode.getPrefix()).toString();
    }

    private final String changeIdByHomeModeStartDeX(String str, HomeMode homeMode) {
        return (1 >= str.length() || homeMode == HomeMode.HOME_AND_APPS) ? str : dn.n.A0(str, new c(1, 1), "1").toString();
    }

    private final String changeScreenIdByDisplayType(Context context, String str) {
        return com.honeyspace.ui.common.parser.a.k(DeviceStatusSource.DefaultImpls.isCoverState$default(this.deviceStatusSource, false, 1, null) ? "1" : "", str, context.getResources().getConfiguration().orientation == 2 ? SUFFIX_LANDSCAPE_ID : "");
    }

    private final String changeScreenIdByDisplayTypeDex(Context context, String str) {
        return com.honeyspace.ui.common.parser.a.j(str, context.getResources().getConfiguration().orientation == 2 ? SUFFIX_LANDSCAPE_ID_DEX : NO_AFFIX_DEX);
    }

    private final String getDetailForTaskbarIcon(BaseItem baseItem) {
        if (baseItem instanceof AppItem) {
            return "1";
        }
        if (baseItem instanceof ShortcutItem) {
            return ((ShortcutItem) baseItem).isDeepShortcut() ? "2" : "3";
        }
        return baseItem instanceof PairAppsItem ? "4" : "-1";
    }

    private final String getEventIdForLaunchingIcon(Context context, BaseItem baseItem) {
        if ((baseItem instanceof AppItem) && SemDualAppManager.getInstance(context.getApplicationContext()).isSupported()) {
            SemWrapper semWrapper = SemWrapper.INSTANCE;
            AppItem appItem = (AppItem) baseItem;
            if (semWrapper.isDualAppId(appItem.getComponent().getUserId()) && semWrapper.isInstalledAllowlistedPackage(appItem.getComponent().getPackageName())) {
                return Constants.Event.LAUNCH_SECOND_APP;
            }
        }
        return Constants.Event.LAUNCH_APP;
    }

    private final HomeMode getHomeMode() {
        if (getHoneySpaceInfo().isEasySpace()) {
            return HomeMode.EASY_MODE;
        }
        return getHoneySpaceInfo().isHomeOnlySpace() ? HomeMode.HOME_ONLY : HomeMode.HOME_AND_APPS;
    }

    private final HoneySpaceInfo getHoneySpaceInfo() {
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(getGeneratedComponentManager(), 0, 1, null), HoneySpaceComponentEntryPoint.class)).getHoneySpaceInfo();
    }

    private final String getPackageNameForLaunchingIcon(BaseItem baseItem) {
        String packageName;
        if (baseItem instanceof AppItem) {
            return ((AppItem) baseItem).getComponent().getPackageName();
        }
        if (baseItem instanceof ShortcutItem) {
            ShortcutItem shortcutItem = (ShortcutItem) baseItem;
            ComponentName component = shortcutItem.getIntent().getComponent();
            if (component == null || (packageName = component.getPackageName()) == null) {
                packageName = shortcutItem.getIntent().getPackage();
            }
            return com.honeyspace.ui.common.parser.a.j(packageName, shortcutItem.isDeepShortcut() ? "_DeepShortcut" : "_Shortcut");
        }
        String str = "";
        if (!(baseItem instanceof PairAppsItem)) {
            return "";
        }
        Iterator<T> it = ((PairAppsItem) baseItem).getChildren().iterator();
        while (it.hasNext()) {
            str = ((Object) str) + ((PairAppsItem.PairAppChildren) it.next()).getComponentKey().getPackageName() + "_";
        }
        return ((Object) str) + "PairedShortcut";
    }

    private final SharedPreferences getSharedPref() {
        return (SharedPreferences) this.sharedPref$delegate.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void insertEventLog$default(SALogging sALogging, Context context, String str, String str2, long j10, String str3, Map map, int i6, Object obj) {
        sALogging.insertEventLog(context, str, str2, (i6 & 8) != 0 ? -1L : j10, (i6 & 16) != 0 ? "" : str3, (i6 & 32) != 0 ? new LinkedHashMap() : map);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void insertEventLogDeX$default(SALogging sALogging, Context context, String str, String str2, long j10, String str3, Map map, int i6, Object obj) {
        sALogging.insertEventLogDeX(context, str, str2, (i6 & 8) != 0 ? -1L : j10, (i6 & 16) != 0 ? "" : str3, (i6 & 32) != 0 ? new LinkedHashMap() : map);
    }

    private final void insertEventLogStartDeX(String str, String str2, long j10, String str3, Map<String, String> map) {
        SALoggingUtils.INSTANCE.sendEvent(str2, changeIdByHomeModeStartDeX(str, getHomeMode()), str3, j10, map);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void insertEventLogStartDeX$default(SALogging sALogging, String str, String str2, long j10, String str3, Map map, int i6, Object obj) {
        sALogging.insertEventLogStartDeX(str, (i6 & 2) != 0 ? "" : str2, (i6 & 4) != 0 ? -1L : j10, (i6 & 8) == 0 ? str3 : "", (i6 & 16) != 0 ? new LinkedHashMap() : map);
    }

    public static /* synthetic */ void insertStatusLog$default(SALogging sALogging, Context context, String str, int i6, String str2, boolean z2, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = -1;
        }
        int i11 = i6;
        if ((i10 & 8) != 0) {
            str2 = "";
        }
        String str3 = str2;
        if ((i10 & 16) != 0) {
            z2 = false;
        }
        sALogging.insertStatusLog(context, str, i11, str3, z2);
    }

    private final Map<String, String> makeStatusIdMap() {
        return u.u0(new mm.f(Constants.Status.NUMBER_OF_EMPTY_CELLS_BEFORE_LAST_ITEM, STATUS_HOME), new mm.f(Constants.Status.NUMBER_OF_EMPTY_CELLS_AFTER_LAST_ITEM, STATUS_HOME), new mm.f(Constants.Status.HOTSEAT_ITEMS_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOTSEAT_FOLDERS_COUNT, STATUS_HOME), new mm.f(Constants.Status.DEFAULT_PAGE_INDEX, STATUS_HOME), new mm.f(Constants.Status.NUMBER_OF_HOME_COMPONENTS, STATUS_HOME), new mm.f(Constants.Status.HOME_PAGE_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_APP_ICON_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_APP_ICON_LIST, STATUS_HOME), new mm.f(Constants.Status.HOME_WIDGET_LIST, STATUS_HOME), new mm.f(Constants.Status.DEFAULT_APP_ICON_LIST, STATUS_HOME), new mm.f(Constants.Status.HOME_WIDGET_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_1X1_SHORTCUT_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_EMPTY_PAGE_COUNT, STATUS_HOME), new mm.f(Constants.Status.DEFAULT_WIDGET_LIST, STATUS_HOME), new mm.f(Constants.Status.DEFAULT_WIDGET_COUNT, STATUS_HOME), new mm.f(Constants.Status.STACKED_WIDGETS_ON_HOME_SCREEN, STATUS_HOME), new mm.f(Constants.Status.NUMBER_OF_STACKED_WIDGETS_ON_HOME, STATUS_HOME), new mm.f(Constants.Status.NUMBER_OF_WIDGETS_IN_STACKED_WIDGETS, STATUS_HOME), new mm.f(Constants.Status.HOME_FOLDER_NOT_DEFAULT_COLOR_COUNT, STATUS_HOME), new mm.f(Constants.Status.ENTER_COUNT_OF_GSW, STATUS_HOME), new mm.f(Constants.Status.SIZE_OF_GSW, STATUS_HOME), new mm.f(Constants.Status.PAGE_OF_GSW, STATUS_HOME), new mm.f(Constants.Status.HOME_PAIR_SHORTCUT_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_PINNED_SHORTCUT_COUNT, STATUS_HOME), new mm.f(Constants.Status.LOCATION_OF_GSW, STATUS_HOME), new mm.f(Constants.Status.MINUS_ONE_PAGE, STATUS_HOME), new mm.f(Constants.Status.MINUS_ONE_PAGE_ON_OFF, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_ON_OFF, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_ITEMS_COUNT, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_APP_ICON_COUNT, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_SHORTCUTS_COUNT, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_DEEP_SHORTCUTS_COUNT, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_PAIR_SHORTCUTS_COUNT, STATUS_HOME), new mm.f(Constants.Status.TASKBAR_FOLDER_COUNT, STATUS_HOME), new mm.f(Constants.Status.SHOW_HIDE_TASKBAR, STATUS_HOME), new mm.f(Constants.Status.RECENT_APPS_IN_TASKBAR, STATUS_HOME), new mm.f(Constants.Status.HOME_SCREEN_MODE, STATUS_HOME), new mm.f(Constants.Status.APPS_BUTTON, STATUS_HOME), new mm.f(Constants.Status.OPEN_QUICK_PANEL, STATUS_HOME), new mm.f(Constants.Status.ADD_APPS_TO_HOME, STATUS_HOME), new mm.f(Constants.Status.APP_ICON_BADGE, STATUS_HOME), new mm.f(Constants.Status.LOCK_HOME_SCREEN_LAYOUT, STATUS_HOME), new mm.f(Constants.Status.ROTATE_TO_LANDSCAPE, STATUS_HOME), new mm.f(Constants.Status.QUICK_ACCESS_FINDER, STATUS_HOME), new mm.f(Constants.Status.COVER_MIRRORING, STATUS_HOME), new mm.f(Constants.Status.HOME_SCREEN_GRID, STATUS_HOME), new mm.f(Constants.Status.APPS_SCREEN_GRID, STATUS_HOME), new mm.f(Constants.Status.FOLDER_GRID, STATUS_HOME), new mm.f(Constants.Status.USING_EDGE_PANEL, STATUS_EDGE), new mm.f(Constants.Status.USING_NUM_Of_PANELS, STATUS_EDGE), new mm.f(Constants.Status.ACTIVE_PANELS, STATUS_EDGE), new mm.f(Constants.Status.DOWN_PANELS_COUNT, STATUS_EDGE), new mm.f(Constants.Status.DOWN_PANELS_SELECTED_COUNT, STATUS_EDGE), new mm.f(Constants.Status.USING_MOVE_FROM_ANY_SCREEN, STATUS_EDGE), new mm.f(Constants.Status.HANDLE_COLOR_SET, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_AREA, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_POSITION, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_TRANSPARENCY, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_VIBRATION, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_SIZE, STATUS_EDGE), new mm.f(Constants.Status.HANDLER_WIDTH, STATUS_EDGE), new mm.f(Constants.Status.SHOW_ON, STATUS_EDGE), new mm.f(Constants.Status.KEY_SHOW_SUGGESTED_APPS, STATUS_FINDER), new mm.f(Constants.Status.KEY_SUGGESTED_APPS_ROW, STATUS_FINDER), new mm.f(Constants.Status.KEY_SHOW_SEARCH_SUGGESTION, STATUS_FINDER), new mm.f(Constants.Status.KEY_SHOW_SUGGESTED_SETTINGS, STATUS_FINDER), new mm.f(Constants.Status.KEY_SHOW_DOWNLOADS_SCREENSHOTS, STATUS_FINDER), new mm.f(Constants.Status.KEY_SHOW_SEARCH_HISTORY, STATUS_FINDER), new mm.f(Constants.Status.KEY_SHOW_HIDDEN_APPS, STATUS_FINDER), new mm.f(Constants.Status.KEY_SELECT_SEARCH_LOCATIONS, STATUS_FINDER), new mm.f(Constants.Status.KEY_SEARCH_FOR_PLACE, STATUS_FINDER), new mm.f(Constants.Status.FIRST_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.SECOND_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.THIRD_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.FOURTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.FIFTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.SIXTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.SEVENTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.EIGHTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.NINTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.TENTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.ELEVENTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.TWELFTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.THIRTEENTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.FOURTEENTH_HOTSEAT_APP, STATUS_HOME), new mm.f(Constants.Status.APPS_FOLDER_COUNT, STATUS_APPS), new mm.f(Constants.Status.APPS_PAGE_COUNT, STATUS_APPS), new mm.f(Constants.Status.APPS_APP_ICON_COUNT, STATUS_APPS), new mm.f(Constants.Status.APPS_FOLDER_NOT_DEFAULT_COLOR_COUNT, STATUS_APPS), new mm.f(Constants.Status.APPS_SORT_STATUS, STATUS_APPS), new mm.f(Constants.Status.HOME_FOLDER_APP_COUNT, STATUS_HOME), new mm.f(Constants.Status.HOME_FOLDER_COLOR, STATUS_HOME), new mm.f(Constants.Status.HOME_FOLDER_APP_LIST, STATUS_HOME), new mm.f(Constants.Status.HOME_FOLDER_CUSTOM_NAME, STATUS_HOME), new mm.f(Constants.Status.APPS_FOLDER_APP_COUNT, STATUS_APPS), new mm.f(Constants.Status.APPS_FOLDER_COLOR, STATUS_HOME), new mm.f(Constants.Status.APPS_FOLDER_APP_LIST, STATUS_HOME), new mm.f(Constants.Status.APPS_FOLDER_CUSTOM_NAME, STATUS_HOME));
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getGeneratedComponentManager() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        k.Z("generatedComponentManager");
        throw null;
    }

    public final StateFlow<LocalDateTime> getStatusLoggingEvent() {
        return this.statusLoggingEvent;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void insertEventLog(Context context, String str, String str2, long j10, String str3, Map<String, String> map) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(str2, "eventId");
        k.m(str3, "stringValue");
        k.m(map, "dimension");
        SALoggingUtils.INSTANCE.sendEvent(changeScreenIdByDisplayType(context, str), changeIdByHomeMode(str2, getHomeMode()), str3, j10, map);
    }

    public final void insertEventLogDeX(Context context, String str, String str2, long j10, String str3, Map<String, String> map) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(str2, "eventId");
        k.m(str3, "stringValue");
        k.m(map, "dimension");
        SALoggingUtils.INSTANCE.sendEvent(changeScreenIdByDisplayTypeDex(context, str), changeIdByHomeMode(str2, getHomeMode()), str3, j10, map);
    }

    public final void insertStatusLog(Context context, String str, int i6, String str2, boolean z2) {
        k.m(context, "context");
        k.m(str, "id");
        k.m(str2, "stringValue");
        String strChangeIdByHomeMode = changeIdByHomeMode(str, getHomeMode());
        if (z2) {
            strChangeIdByHomeMode = changeIdByDisplayType(strChangeIdByHomeMode, getHomeMode());
        }
        SharedPreferences.Editor editorEdit = getSharedPref().edit();
        if (i6 != -1 && k.d(str2, "")) {
            editorEdit.putInt(strChangeIdByHomeMode, i6);
        } else if (i6 == -1 && !k.d(str2, "")) {
            editorEdit.putString(strChangeIdByHomeMode, str2);
        }
        editorEdit.apply();
    }

    public final void loggingForLaunchingIcon(Context context, String str, String str2, BaseItem baseItem) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(str2, "detail");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        insertEventLog$default(this, context, str, getEventIdForLaunchingIcon(context, baseItem), 0L, str2, u.v0(new mm.f(Constants.Detail.KEY_PACKAGE_NAME, getPackageNameForLaunchingIcon(baseItem))), 8, null);
    }

    public final void loggingForLaunchingIconDeX(Context context, String str, String str2, int i6, String str3, BaseItem baseItem) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(str2, "eventId");
        k.m(str3, "detail");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        insertEventLogDeX$default(this, context, str, str2, 0L, null, u.v0(new mm.f(Constants.Detail.KEY_PACKAGE_NAME, getPackageNameForLaunchingIcon(baseItem)), new mm.f(str3, String.valueOf(i6))), 24, null);
    }

    public final void loggingForLaunchingTaskbarIcon(Context context, String str, BaseItem baseItem, String str2, String str3) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        k.m(str2, "location");
        k.m(str3, ExternalMethodEvent.RANK);
        insertEventLog$default(this, context, str, Constants.Event.CLICK_ICON_IN_TASKBAR, 0L, null, u.v0(new mm.f("det", getDetailForTaskbarIcon(baseItem)), new mm.f(Constants.Detail.KEY_PACKAGE_NAME, getPackageNameForLaunchingIcon(baseItem)), new mm.f(Constants.Detail.KEY_LOCATION, str2), new mm.f(Constants.Detail.KEY_LOCATION_DETAIL, str3)), 24, null);
    }

    public final void loggingForLongPressTaskbarIcon(Context context, String str, BaseItem baseItem, String str2) {
        k.m(context, "context");
        k.m(str, "screenId");
        k.m(baseItem, ParserConstants.TAG_ITEM);
        k.m(str2, "location");
        insertEventLog$default(this, context, str, Constants.Event.LONG_CLICK_ICON_IN_TASKBAR, 0L, null, u.v0(new mm.f("det", getDetailForTaskbarIcon(baseItem)), new mm.f(Constants.Detail.KEY_PACKAGE_NAME, getPackageNameForLaunchingIcon(baseItem)), new mm.f(Constants.Detail.KEY_LOCATION, str2)), 24, null);
    }

    public final void loggingForStartDeX(String str) {
        k.m(str, "eventId");
        insertEventLogStartDeX$default(this, str, null, 0L, null, null, 30, null);
    }

    public final void registerStatusLoggingList() {
        ArrayList arrayList = new ArrayList();
        for (Map.Entry<String, String> entry : makeStatusIdMap().entrySet()) {
            if (k.d(entry.getValue(), STATUS_HOME) || k.d(entry.getValue(), STATUS_APPS)) {
                for (HomeMode homeMode : HomeMode.values()) {
                    String strChangeIdByHomeMode = changeIdByHomeMode(entry.getKey(), homeMode);
                    arrayList.add(strChangeIdByHomeMode);
                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                        k.m(strChangeIdByHomeMode, "<this>");
                        int iQ0 = dn.n.q0(strChangeIdByHomeMode, "0", 0, false, 2);
                        if (iQ0 >= 0) {
                            strChangeIdByHomeMode = dn.n.z0(strChangeIdByHomeMode, iQ0, iQ0 + 1, "1").toString();
                        }
                        arrayList.add(strChangeIdByHomeMode);
                    }
                }
            } else {
                arrayList.add(entry.getKey());
            }
        }
        SALoggingUtils.INSTANCE.registerSharedPreference(HOME_SA_STATUS_SHARED_PREFS, arrayList);
    }

    public final void setGeneratedComponentManager(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        k.m(honeyGeneratedComponentManager, "<set-?>");
        this.generatedComponentManager = honeyGeneratedComponentManager;
    }
}
