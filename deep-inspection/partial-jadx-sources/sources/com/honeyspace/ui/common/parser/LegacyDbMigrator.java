package com.honeyspace.ui.common.parser;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import com.google.api.client.http.HttpMethods;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.presentation.TaskListContainer;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import java.io.File;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import k9.c;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.f;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import mm.d;
import mm.n;
import nm.m;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class LegacyDbMigrator implements LogTag {
    private static final int APPS_BUTTON = 101;
    private static final String APPS_TRAY = "appsTray";
    private static final String APPS_TRAY_EXTRA_POSITION = "appsTrayExtraPosition";
    private static final int CONTAINER_APPS = -102;
    private static final int CONTAINER_HOTSEAT = -101;
    private static final int CONTAINER_HOTSEAT_FRONT = -1011;
    private static final int CONTAINER_HOTSEAT_MAIN = -1010;
    private static final int CONTAINER_WORKSPACE = -100;
    private static final String DB_NAME = "launcher.db";
    private static final String EMPTY_STRING = "";
    private static final String EXTRA_POSITION = "ExtraPosition";
    private static final String FAVORITES = "favorites";
    private static final String FULL_SYNC_BACKUP_POST_FIX = "_full_sync_backup";
    private static final String ICON_DB_NAME = "app_icons.db";
    private static final int INVALID = -1;
    private static final int ITEM_TYPE_APP = 0;
    private static final int ITEM_TYPE_DEEP_SHORTCUT = 6;
    private static final int ITEM_TYPE_FOLDER = 2;
    private static final int ITEM_TYPE_PAIR_APPS = 7;
    private static final int ITEM_TYPE_SHORTCUT = 1;
    private static final int ITEM_TYPE_STACKED_WIDGET = 102;
    private static final int ITEM_TYPE_WIDGET = 4;
    private static final String LOCKED_RECORD_NAME_DEF = "locked_folder_records";
    private static final String LOCK_CONTAINER_MENU = "menu_locked_items";
    private static final String SEPARATOR_PACKAGE = ",";
    private static final String STACKED_WIDGET_DB_NAME = "stacked_widget.db";
    private static final String TABLE_ICONS = "icons";
    private static final String TABLE_STACKED_WIDGET = "stackedwidgetlist";
    private static final String WORKSPACE_SCREENS = "workspaceScreens";
    private final CommonSettingsDataSource commonSettingsDataSource;
    private final Context context;
    private final CoroutineDispatcher dbDispatcher;
    private final CoroutineDispatcher defaultDispatcher;
    private final List<String> dropTables;
    private int favoritesMaxId;
    private Map<String, String> folderLockMap;
    private final HoneyDataSource honeyDataSource;
    private final d iconDb$delegate;
    private final CoroutineDispatcher ioDispatcher;
    private final boolean isFoldableModel;
    private final boolean isHomeOnlyMode;
    private final List<Integer> mainWorkspacePageIds;
    private final ModeType mode;
    private final PreferenceDataSource preferenceDataSource;
    private final CoroutineScope scope;
    private final d sourceDb$delegate;
    private final d stackedWidgetDb$delegate;
    private int stackedWidgetMaxId;
    private final String tag;
    public static final Companion Companion = new Companion(null);
    private static final DisplayType SCREEN_TYPE_MAIN = DisplayType.MAIN;
    private static final DisplayType SCREEN_TYPE_FRONT = DisplayType.COVER;

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'ID' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class AppsTray {
        private static final /* synthetic */ AppsTray[] $VALUES;
        public static final AppsTray COLOR;
        public static final AppsTray COMPONENT_NAME;
        public static final AppsTray CONTAINER;
        public static final AppsTray HIDDEN;
        public static final AppsTray ID;
        public static final AppsTray ITEM_TYPE;
        public static final AppsTray OPTIONS;
        public static final AppsTray PROFILE_ID;
        public static final AppsTray RANK;
        public static final AppsTray RESTORED;
        public static final AppsTray SCREEN;
        public static final AppsTray TITLE;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ AppsTray[] $values() {
            return new AppsTray[]{ID, ITEM_TYPE, COMPONENT_NAME, TITLE, CONTAINER, SCREEN, RANK, OPTIONS, COLOR, HIDDEN, RESTORED, PROFILE_ID};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            ID = new AppsTray("ID", 0, "_id", fieldType);
            ITEM_TYPE = new AppsTray("ITEM_TYPE", 1, "itemType", fieldType);
            FieldType fieldType2 = FieldType.TEXT;
            COMPONENT_NAME = new AppsTray("COMPONENT_NAME", 2, ExternalMethodEvent.COMPONENT_NAME, fieldType2);
            TITLE = new AppsTray("TITLE", 3, "title", fieldType2);
            CONTAINER = new AppsTray("CONTAINER", 4, "container", fieldType);
            SCREEN = new AppsTray("SCREEN", 5, ParserConstants.ATTR_SCREEN, fieldType);
            RANK = new AppsTray("RANK", 6, ExternalMethodEvent.RANK, fieldType);
            OPTIONS = new AppsTray(HttpMethods.OPTIONS, 7, ParserConstants.ATTR_OPTIONS, fieldType);
            COLOR = new AppsTray("COLOR", 8, ParserConstants.ATTR_COLOR, fieldType);
            HIDDEN = new AppsTray("HIDDEN", 9, ParserConstants.ATTR_HIDDEN, fieldType);
            RESTORED = new AppsTray("RESTORED", 10, "restored", fieldType);
            PROFILE_ID = new AppsTray("PROFILE_ID", 11, ParserConstants.ATTR_PROFILE_ID, fieldType);
            $VALUES = $values();
        }

        private AppsTray(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static AppsTray valueOf(String str) {
            return (AppsTray) Enum.valueOf(AppsTray.class, str);
        }

        public static AppsTray[] values() {
            return (AppsTray[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'SCREEN' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class AppsTrayExtraPosition {
        private static final /* synthetic */ AppsTrayExtraPosition[] $VALUES;
        public static final AppsTrayExtraPosition RANK;
        public static final AppsTrayExtraPosition SCREEN;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ AppsTrayExtraPosition[] $values() {
            return new AppsTrayExtraPosition[]{SCREEN, RANK};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            SCREEN = new AppsTrayExtraPosition("SCREEN", 0, "extra_screen", fieldType);
            RANK = new AppsTrayExtraPosition("RANK", 1, "extra_rank", fieldType);
            $VALUES = $values();
        }

        private AppsTrayExtraPosition(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static AppsTrayExtraPosition valueOf(String str) {
            return (AppsTrayExtraPosition) Enum.valueOf(AppsTrayExtraPosition.class, str);
        }

        public static AppsTrayExtraPosition[] values() {
            return (AppsTrayExtraPosition[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'ID' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class Favorites {
        private static final /* synthetic */ Favorites[] $VALUES;
        public static final Favorites APP_WIDGET_ID;
        public static final Favorites APP_WIDGET_PROVIDER;
        public static final Favorites CELL_X;
        public static final Favorites CELL_Y;
        public static final Favorites COLOR;
        public static final Favorites CONTAINER;
        public static final Favorites HIDDEN;
        public static final Favorites ICON;
        public static final Favorites ICON_PACKAGE;
        public static final Favorites ICON_RESOURCE;
        public static final Favorites ID;
        public static final Favorites INTENT;
        public static final Favorites ITEM_TYPE;
        public static final Favorites OPTIONS;
        public static final Favorites PROFILE_ID;
        public static final Favorites RANK;
        public static final Favorites RESTORED;
        public static final Favorites SCREEN;
        public static final Favorites SPAN_X;
        public static final Favorites SPAN_Y;
        public static final Favorites TITLE;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ Favorites[] $values() {
            return new Favorites[]{ID, TITLE, CONTAINER, SCREEN, CELL_X, CELL_Y, SPAN_X, SPAN_Y, RANK, ITEM_TYPE, INTENT, APP_WIDGET_ID, APP_WIDGET_PROVIDER, ICON_PACKAGE, ICON_RESOURCE, ICON, RESTORED, PROFILE_ID, OPTIONS, COLOR, HIDDEN};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            ID = new Favorites("ID", 0, "_id", fieldType);
            FieldType fieldType2 = FieldType.TEXT;
            TITLE = new Favorites("TITLE", 1, "title", fieldType2);
            CONTAINER = new Favorites("CONTAINER", 2, "container", fieldType);
            SCREEN = new Favorites("SCREEN", 3, ParserConstants.ATTR_SCREEN, fieldType);
            CELL_X = new Favorites("CELL_X", 4, "cellX", fieldType);
            CELL_Y = new Favorites("CELL_Y", 5, "cellY", fieldType);
            SPAN_X = new Favorites("SPAN_X", 6, ParserConstants.ATTR_SPAN_X, fieldType);
            SPAN_Y = new Favorites("SPAN_Y", 7, ParserConstants.ATTR_SPAN_Y, fieldType);
            RANK = new Favorites("RANK", 8, ExternalMethodEvent.RANK, fieldType);
            ITEM_TYPE = new Favorites("ITEM_TYPE", 9, "itemType", fieldType);
            INTENT = new Favorites("INTENT", 10, "intent", fieldType2);
            APP_WIDGET_ID = new Favorites("APP_WIDGET_ID", 11, "appWidgetId", fieldType);
            APP_WIDGET_PROVIDER = new Favorites("APP_WIDGET_PROVIDER", 12, "appWidgetProvider", fieldType2);
            ICON_PACKAGE = new Favorites("ICON_PACKAGE", 13, ParserConstants.ATTR_ICON_PACKAGE, fieldType2);
            ICON_RESOURCE = new Favorites("ICON_RESOURCE", 14, ParserConstants.ATTR_ICON_RESOURCE, fieldType2);
            ICON = new Favorites("ICON", 15, ParserConstants.ATTR_ICON, FieldType.BLOB);
            RESTORED = new Favorites("RESTORED", 16, "restored", fieldType);
            PROFILE_ID = new Favorites("PROFILE_ID", 17, ParserConstants.ATTR_PROFILE_ID, fieldType);
            OPTIONS = new Favorites(HttpMethods.OPTIONS, 18, ParserConstants.ATTR_OPTIONS, fieldType);
            COLOR = new Favorites("COLOR", 19, ParserConstants.ATTR_COLOR, fieldType);
            HIDDEN = new Favorites("HIDDEN", 20, ParserConstants.ATTR_HIDDEN, fieldType);
            $VALUES = $values();
        }

        private Favorites(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static Favorites valueOf(String str) {
            return (Favorites) Enum.valueOf(Favorites.class, str);
        }

        public static Favorites[] values() {
            return (Favorites[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'ID' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class FavoritesExtraPosition {
        private static final /* synthetic */ FavoritesExtraPosition[] $VALUES;
        public static final FavoritesExtraPosition CELL_X;
        public static final FavoritesExtraPosition CELL_Y;
        public static final FavoritesExtraPosition CONTAINER;
        public static final FavoritesExtraPosition ID;
        public static final FavoritesExtraPosition ITEM_TYPE;
        public static final FavoritesExtraPosition RANK;
        public static final FavoritesExtraPosition SCREEN;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ FavoritesExtraPosition[] $values() {
            return new FavoritesExtraPosition[]{ID, CONTAINER, SCREEN, CELL_X, CELL_Y, RANK, ITEM_TYPE};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            ID = new FavoritesExtraPosition("ID", 0, "_id", fieldType);
            CONTAINER = new FavoritesExtraPosition("CONTAINER", 1, "container", fieldType);
            SCREEN = new FavoritesExtraPosition("SCREEN", 2, ParserConstants.ATTR_SCREEN, fieldType);
            CELL_X = new FavoritesExtraPosition("CELL_X", 3, "cellX", fieldType);
            CELL_Y = new FavoritesExtraPosition("CELL_Y", 4, "cellY", fieldType);
            RANK = new FavoritesExtraPosition("RANK", 5, ExternalMethodEvent.RANK, fieldType);
            ITEM_TYPE = new FavoritesExtraPosition("ITEM_TYPE", 6, "itemType", fieldType);
            $VALUES = $values();
        }

        private FavoritesExtraPosition(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static FavoritesExtraPosition valueOf(String str) {
            return (FavoritesExtraPosition) Enum.valueOf(FavoritesExtraPosition.class, str);
        }

        public static FavoritesExtraPosition[] values() {
            return (FavoritesExtraPosition[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'ID' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class FavoritesFullSyncMainPosition {
        private static final /* synthetic */ FavoritesFullSyncMainPosition[] $VALUES;
        public static final FavoritesFullSyncMainPosition CELL_X;
        public static final FavoritesFullSyncMainPosition CELL_Y;
        public static final FavoritesFullSyncMainPosition ID;
        public static final FavoritesFullSyncMainPosition RANK;
        public static final FavoritesFullSyncMainPosition SCREEN;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ FavoritesFullSyncMainPosition[] $values() {
            return new FavoritesFullSyncMainPosition[]{ID, SCREEN, CELL_X, CELL_Y, RANK};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            ID = new FavoritesFullSyncMainPosition("ID", 0, "_id", fieldType);
            SCREEN = new FavoritesFullSyncMainPosition("SCREEN", 1, ParserConstants.ATTR_SCREEN, fieldType);
            CELL_X = new FavoritesFullSyncMainPosition("CELL_X", 2, "cellX", fieldType);
            CELL_Y = new FavoritesFullSyncMainPosition("CELL_Y", 3, "cellY", fieldType);
            RANK = new FavoritesFullSyncMainPosition("RANK", 4, ExternalMethodEvent.RANK, fieldType);
            $VALUES = $values();
        }

        private FavoritesFullSyncMainPosition(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static FavoritesFullSyncMainPosition valueOf(String str) {
            return (FavoritesFullSyncMainPosition) Enum.valueOf(FavoritesFullSyncMainPosition.class, str);
        }

        public static FavoritesFullSyncMainPosition[] values() {
            return (FavoritesFullSyncMainPosition[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    public enum FieldType {
        INTEGER,
        TEXT,
        BLOB
    }

    public enum ModeType {
        HOME_APPS("_homeApps"),
        HOME_ONLY(ParserConstants.POST_FIX_HOME_ONLY),
        EASY("_easy");

        private final String postFix;

        ModeType(String str) {
            this.postFix = str;
        }

        public final String getPostFix() {
            return this.postFix;
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'CONTAINER' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class StackedWidget {
        private static final /* synthetic */ StackedWidget[] $VALUES;
        public static final StackedWidget APP_WIDGET_ID;
        public static final StackedWidget APP_WIDGET_PROVIDER;
        public static final StackedWidget CONTAINER;
        public static final StackedWidget RANK;
        public static final StackedWidget SPAN_X;
        public static final StackedWidget SPAN_Y;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ StackedWidget[] $values() {
            return new StackedWidget[]{CONTAINER, SPAN_X, SPAN_Y, RANK, APP_WIDGET_ID, APP_WIDGET_PROVIDER};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            CONTAINER = new StackedWidget("CONTAINER", 0, "container", fieldType);
            SPAN_X = new StackedWidget("SPAN_X", 1, ParserConstants.ATTR_SPAN_X, fieldType);
            SPAN_Y = new StackedWidget("SPAN_Y", 2, ParserConstants.ATTR_SPAN_Y, fieldType);
            RANK = new StackedWidget("RANK", 3, ExternalMethodEvent.RANK, fieldType);
            APP_WIDGET_ID = new StackedWidget("APP_WIDGET_ID", 4, "appWidgetId", fieldType);
            APP_WIDGET_PROVIDER = new StackedWidget("APP_WIDGET_PROVIDER", 5, "appWidgetProvider", FieldType.TEXT);
            $VALUES = $values();
        }

        private StackedWidget(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static StackedWidget valueOf(String str) {
            return (StackedWidget) Enum.valueOf(StackedWidget.class, str);
        }

        public static StackedWidget[] values() {
            return (StackedWidget[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[ItemType.values().length];
            try {
                iArr[ItemType.APP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[ItemType.FOLDER.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[ItemType.SHORTCUT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[ItemType.DEEP_SHORTCUT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[ItemType.PAIR_APPS.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr[ItemType.WIDGET.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr[ItemType.STACKED_WIDGET.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[FieldType.values().length];
            try {
                iArr2[FieldType.INTEGER.ordinal()] = 1;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                iArr2[FieldType.TEXT.ordinal()] = 2;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                iArr2[FieldType.BLOB.ordinal()] = 3;
            } catch (NoSuchFieldError unused10) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    /* JADX WARN: Enum visitor error
    jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'ID' uses external variables
    	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByField(EnumVisitor.java:399)
    	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByWrappedInsn(EnumVisitor.java:364)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:349)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInvoke(EnumVisitor.java:315)
    	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:288)
    	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
    	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
     */
    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    public static final class WorkspaceScreens {
        private static final /* synthetic */ WorkspaceScreens[] $VALUES;
        public static final WorkspaceScreens ID;
        public static final WorkspaceScreens LOCK;
        public static final WorkspaceScreens RANK;
        public static final WorkspaceScreens TYPE;
        private final String key;
        private final FieldType type;

        private static final /* synthetic */ WorkspaceScreens[] $values() {
            return new WorkspaceScreens[]{ID, RANK, LOCK, TYPE};
        }

        static {
            FieldType fieldType = FieldType.INTEGER;
            ID = new WorkspaceScreens("ID", 0, "_id", fieldType);
            RANK = new WorkspaceScreens("RANK", 1, "screenRank", fieldType);
            LOCK = new WorkspaceScreens("LOCK", 2, "lock", fieldType);
            TYPE = new WorkspaceScreens("TYPE", 3, "screenType", fieldType);
            $VALUES = $values();
        }

        private WorkspaceScreens(String str, int i6, String str2, FieldType fieldType) {
            super(str, i6);
            this.key = str2;
            this.type = fieldType;
        }

        public static WorkspaceScreens valueOf(String str) {
            return (WorkspaceScreens) Enum.valueOf(WorkspaceScreens.class, str);
        }

        public static WorkspaceScreens[] values() {
            return (WorkspaceScreens[]) $VALUES.clone();
        }

        public final String getKey() {
            return this.key;
        }

        public final FieldType getType() {
            return this.type;
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2", f = "LegacyDbMigrator.kt", i = {0}, l = {253}, m = "invokeSuspend", n = {"result"}, s = {"Z$0"})
    public static final class AnonymousClass2 extends SuspendLambda implements e {
        boolean Z$0;
        int label;

        /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2$1, reason: invalid class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2$1", f = "LegacyDbMigrator.kt", i = {}, l = {TaskListContainer.ACTION_MOVE_ALLOW_EASY_FLING, ScoverState.TYPE_NFC_SMART_COVER}, m = "invokeSuspend", n = {}, s = {})
        public static final class AnonymousClass1 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ LegacyDbMigrator this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(LegacyDbMigrator legacyDbMigrator, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.this$0 = legacyDbMigrator;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.this$0, continuation);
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
                PreferenceDataSource preferenceDataSource = this.this$0.preferenceDataSource;
                this.label = 1;
                if (preferenceDataSource.migrate(this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                CommonSettingsDataSource commonSettingsDataSource = this.this$0.commonSettingsDataSource;
                this.label = 2;
                if (commonSettingsDataSource.migrate(this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2$2, reason: invalid class name and collision with other inner class name */
        @DebugMetadata(c = "com.honeyspace.ui.common.parser.LegacyDbMigrator$migrate$2$2", f = "LegacyDbMigrator.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        public static final class C00612 extends SuspendLambda implements e {
            int label;
            final /* synthetic */ LegacyDbMigrator this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public C00612(LegacyDbMigrator legacyDbMigrator, Continuation<? super C00612> continuation) {
                super(2, continuation);
                this.this$0 = legacyDbMigrator;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<n> create(Object obj, Continuation<?> continuation) {
                return new C00612(this.this$0, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
                this.this$0.dropLegacyTable();
                this.this$0.closeLegacyDb();
                this.this$0.writeToFileLog("drop complete - legacy table");
                return n.f17980a;
            }

            @Override // um.e
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super n> continuation) {
                return ((C00612) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
            }
        }

        public AnonymousClass2(Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LegacyDbMigrator.this.new AnonymousClass2(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            boolean zMigrateFavorites;
            boolean z2;
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                if (!LegacyDbMigrator.isLegacyDbExist$default(LegacyDbMigrator.this, null, 1, null)) {
                    return Boxing.boxBoolean(false);
                }
                long jQueryNumEntries = DatabaseUtils.queryNumEntries(LegacyDbMigrator.this.getSourceDb(), "sqlite_master");
                if (jQueryNumEntries < 1) {
                    LegacyDbMigrator.this.closeLegacyDb();
                    LegacyDbMigrator.this.context.getDatabasePath(LegacyDbMigrator.DB_NAME).delete();
                    return Boxing.boxBoolean(false);
                }
                LegacyDbMigrator legacyDbMigrator = LegacyDbMigrator.this;
                legacyDbMigrator.writeToFileLog("migrate " + legacyDbMigrator.mode + ", table count : " + jQueryNumEntries + " - " + LegacyDbMigrator.this.getOldTableList());
                Map mapMigrateWorkspaceScreens = LegacyDbMigrator.this.migrateWorkspaceScreens();
                if (mapMigrateWorkspaceScreens.isEmpty()) {
                    LegacyDbMigrator.this.writeToFileLog("workspaceScreens record is not exist");
                    LegacyDbMigrator.this.closeLegacyDb();
                    return Boxing.boxBoolean(false);
                }
                Map linkedHashMap = (Map) mapMigrateWorkspaceScreens.get(LegacyDbMigrator.SCREEN_TYPE_MAIN);
                if (linkedHashMap == null) {
                    linkedHashMap = new LinkedHashMap();
                }
                Map linkedHashMap2 = (Map) mapMigrateWorkspaceScreens.get(LegacyDbMigrator.SCREEN_TYPE_FRONT);
                if (linkedHashMap2 == null) {
                    linkedHashMap2 = new LinkedHashMap();
                }
                zMigrateFavorites = LegacyDbMigrator.this.migrateFavorites(mapMigrateWorkspaceScreens);
                if (zMigrateFavorites && LegacyDbMigrator.this.isFoldableModel) {
                    LegacyDbMigrator legacyDbMigrator2 = LegacyDbMigrator.this;
                    if (legacyDbMigrator2.isTableExists("favorites" + legacyDbMigrator2.mode.getPostFix() + LegacyDbMigrator.FULL_SYNC_BACKUP_POST_FIX)) {
                        LegacyDbMigrator legacyDbMigrator3 = LegacyDbMigrator.this;
                        legacyDbMigrator3.migrateFavoritesFullSyncBackup("favorites" + legacyDbMigrator3.mode.getPostFix() + LegacyDbMigrator.FULL_SYNC_BACKUP_POST_FIX, linkedHashMap);
                    } else if (LegacyDbMigrator.this.isHomeOnlyMode) {
                        LegacyDbMigrator.this.migrateFavoritesExtraPosition(linkedHashMap2);
                    } else {
                        LegacyDbMigrator legacyDbMigrator4 = LegacyDbMigrator.this;
                        String postFix = legacyDbMigrator4.mode.getPostFix();
                        StringBuilder sb2 = new StringBuilder("favorites");
                        sb2.append(postFix);
                        LegacyDbMigrator.this.dropTables.add(legacyDbMigrator4.isTableExists(sb2.toString()) ? android.support.v4.media.e.q("favorites", LegacyDbMigrator.this.mode.getPostFix()) : "favorites");
                    }
                }
                if (zMigrateFavorites && !LegacyDbMigrator.this.isHomeOnlyMode && (zMigrateFavorites = LegacyDbMigrator.this.migrateAppsTray()) && LegacyDbMigrator.this.isFoldableModel) {
                    LegacyDbMigrator legacyDbMigrator5 = LegacyDbMigrator.this;
                    if (legacyDbMigrator5.isTableExists(LegacyDbMigrator.APPS_TRAY + legacyDbMigrator5.mode.getPostFix() + LegacyDbMigrator.FULL_SYNC_BACKUP_POST_FIX)) {
                        LegacyDbMigrator legacyDbMigrator6 = LegacyDbMigrator.this;
                        legacyDbMigrator6.migrateAppsTrayFullSyncBackup(LegacyDbMigrator.APPS_TRAY + legacyDbMigrator6.mode.getPostFix() + LegacyDbMigrator.FULL_SYNC_BACKUP_POST_FIX);
                    } else {
                        LegacyDbMigrator.this.migrateAppsTrayExtraPosition();
                    }
                }
                LegacyDbMigrator.this.addExtraItemGroups();
                if (zMigrateFavorites) {
                    CoroutineDispatcher coroutineDispatcher = LegacyDbMigrator.this.ioDispatcher;
                    AnonymousClass1 anonymousClass1 = new AnonymousClass1(LegacyDbMigrator.this, null);
                    this.Z$0 = zMigrateFavorites;
                    this.label = 1;
                    if (BuildersKt.withContext(coroutineDispatcher, anonymousClass1, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    z2 = zMigrateFavorites;
                } else {
                    LogTagBuildersKt.info(LegacyDbMigrator.this, "migrate result is false. clear DB");
                    LegacyDbMigrator.this.dropLegacyTable();
                    LegacyDbMigrator.this.honeyDataSource.clearAll("migrate result is false");
                    LegacyDbMigrator.this.closeLegacyDb();
                }
                LegacyDbMigrator.this.writeToFileLog("migrate result : " + zMigrateFavorites);
                return Boxing.boxBoolean(zMigrateFavorites);
            }
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = this.Z$0;
            uh.a.l0(obj);
            BuildersKt__Builders_commonKt.launch$default(LegacyDbMigrator.this.scope, LegacyDbMigrator.this.dbDispatcher, null, new C00612(LegacyDbMigrator.this, null), 2, null);
            zMigrateFavorites = z2;
            LegacyDbMigrator.this.writeToFileLog("migrate result : " + zMigrateFavorites);
            return Boxing.boxBoolean(zMigrateFavorites);
        }

        @Override // um.e
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(n.f17980a);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.parser.LegacyDbMigrator$migrateFavoritesFullSyncBackup$1, reason: invalid class name */
    @DebugMetadata(c = "com.honeyspace.ui.common.parser.LegacyDbMigrator$migrateFavoritesFullSyncBackup$1", f = "LegacyDbMigrator.kt", i = {}, l = {441}, m = "invokeSuspend", n = {}, s = {})
    public static final class AnonymousClass1 extends SuspendLambda implements e {
        int label;

        public AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<n> create(Object obj, Continuation<?> continuation) {
            return LegacyDbMigrator.this.new AnonymousClass1(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            int i6 = this.label;
            if (i6 == 0) {
                uh.a.l0(obj);
                String string = LegacyDbMigrator.this.context.getSharedPreferences(TaskbarUtil.TASKBAR_LEGACY_SHARD_PREFS, 0).getString("back_up_time" + LegacyDbMigrator.this.mode.getPostFix(), "");
                String str = string != null ? string : "";
                LogTagBuildersKt.info(LegacyDbMigrator.this, "backup time ".concat(str));
                CommonSettingsDataSource commonSettingsDataSource = LegacyDbMigrator.this.commonSettingsDataSource;
                this.label = 1;
                if (commonSettingsDataSource.save(CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC_TIME, str, this) == coroutine_suspended) {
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

    public LegacyDbMigrator(Context context, HoneyDataSource honeyDataSource, PreferenceDataSource preferenceDataSource, CommonSettingsDataSource commonSettingsDataSource, boolean z2, boolean z3, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher3) {
        k.m(context, "context");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(preferenceDataSource, "preferenceDataSource");
        k.m(commonSettingsDataSource, "commonSettingsDataSource");
        k.m(coroutineDispatcher, "defaultDispatcher");
        k.m(coroutineDispatcher2, "ioDispatcher");
        k.m(coroutineScope, "scope");
        k.m(coroutineDispatcher3, "dbDispatcher");
        this.context = context;
        this.honeyDataSource = honeyDataSource;
        this.preferenceDataSource = preferenceDataSource;
        this.commonSettingsDataSource = commonSettingsDataSource;
        this.isHomeOnlyMode = z2;
        this.defaultDispatcher = coroutineDispatcher;
        this.ioDispatcher = coroutineDispatcher2;
        this.scope = coroutineScope;
        this.dbDispatcher = coroutineDispatcher3;
        this.tag = "LegacyDbMigrator";
        this.isFoldableModel = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME();
        this.folderLockMap = new LinkedHashMap();
        this.sourceDb$delegate = k.G(new LegacyDbMigrator$sourceDb$2(this));
        this.iconDb$delegate = k.G(new LegacyDbMigrator$iconDb$2(this));
        this.stackedWidgetDb$delegate = k.G(new LegacyDbMigrator$stackedWidgetDb$2(this));
        this.mode = z3 ? ModeType.EASY : z2 ? ModeType.HOME_ONLY : ModeType.HOME_APPS;
        this.mainWorkspacePageIds = new ArrayList();
        this.dropTables = new ArrayList();
    }

    private final void addAppWidget(List<? extends Object> list, Map<Integer, Integer> map, boolean z2) {
        int iIntValue;
        Integer num = map.get((Integer) a.h(Favorites.SCREEN, list, "null cannot be cast to non-null type kotlin.Int"));
        int iIntValue2 = num != null ? num.intValue() : -1;
        if (z2) {
            int i6 = this.favoritesMaxId + 1;
            this.favoritesMaxId = i6;
            iIntValue = i6 + this.stackedWidgetMaxId;
        } else {
            iIntValue = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        }
        StringBuilder sbS = android.support.v4.media.e.s("addWidget ", iIntValue, "(", iIntValue2, ") : ");
        sbS.append(list);
        writeToFileLog(sbS.toString());
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        ItemType itemType = ItemType.WIDGET;
        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) a.h(Favorites.APP_WIDGET_PROVIDER, list, "null cannot be cast to non-null type kotlin.String"));
        String strFlattenToShortString = componentNameUnflattenFromString != null ? componentNameUnflattenFromString.flattenToShortString() : null;
        int iIntValue3 = ((Integer) a.h(Favorites.APP_WIDGET_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        Integer num2 = (Integer) list.get(Favorites.CELL_X.ordinal());
        int iIntValue4 = num2 != null ? num2.intValue() : -1;
        Integer num3 = (Integer) list.get(Favorites.CELL_Y.ordinal());
        int iIntValue5 = num3 != null ? num3.intValue() : -1;
        Integer num4 = (Integer) list.get(Favorites.SPAN_X.ordinal());
        int iIntValue6 = num4 != null ? num4.intValue() : 1;
        Integer num5 = (Integer) list.get(Favorites.SPAN_Y.ordinal());
        honeyDataSource.insertItem(new ItemData(iIntValue, itemType, null, null, strFlattenToShortString, iIntValue3, null, null, null, 0, 0, ((Integer) a.h(Favorites.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, null, iIntValue6, num5 != null ? num5.intValue() : 1, 0, null, iIntValue4, iIntValue5, ContainerType.ITEM_GROUP, iIntValue2, 0.0f, 0.0f, 0.0f, null, 0, 130234316, null));
    }

    public static /* synthetic */ void addAppWidget$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        legacyDbMigrator.addAppWidget(list, map, z2);
    }

    private final void addAppsItems(HoneyDataSource honeyDataSource, List<Object> list, Map<Integer, Integer> map, int i6, boolean z2, boolean z3) {
        AppsTray appsTray = AppsTray.SCREEN;
        Integer num = (Integer) list.get(appsTray.ordinal());
        int iIntValue = num != null ? num.intValue() : -1;
        Integer num2 = (Integer) list.get(AppsTray.CONTAINER.ordinal());
        int iIntValue2 = num2 != null ? num2.intValue() : -1;
        ItemType itemTypeTypeString = typeString(((Integer) a.g(AppsTray.ITEM_TYPE, list, "null cannot be cast to non-null type kotlin.Int")).intValue());
        if (itemTypeTypeString == ItemType.FOLDER && iIntValue2 == CONTAINER_APPS && iIntValue == -1) {
            writeToFileLog(b3.d("APPS_TRAY change folder screen : ", iIntValue, " -> 0"));
            iIntValue = 0;
            list.set(appsTray.ordinal(), 0);
        }
        if (iIntValue2 == CONTAINER_APPS && iIntValue != -1 && !map.containsKey(Integer.valueOf(iIntValue))) {
            int newHoneyGroupId = honeyDataSource.getNewHoneyGroupId();
            honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.PAGE.getType(), i6, null, 0, 0, iIntValue, (z2 || z3) ? SCREEN_TYPE_FRONT : SCREEN_TYPE_MAIN, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
            map.put(Integer.valueOf(iIntValue), Integer.valueOf(newHoneyGroupId));
            writeToFileLog("APPS_TRAY add page : " + iIntValue + " - " + newHoneyGroupId);
        }
        int i10 = WhenMappings.$EnumSwitchMapping$0[itemTypeTypeString.ordinal()];
        if (i10 == 1) {
            addAppsTrayApp(list, map, z2, z3);
        } else {
            if (i10 != 2) {
                return;
            }
            addAppsTrayFolder(list, map, z2, z3);
        }
    }

    public static /* synthetic */ void addAppsItems$default(LegacyDbMigrator legacyDbMigrator, HoneyDataSource honeyDataSource, List list, Map map, int i6, boolean z2, boolean z3, int i10, Object obj) {
        legacyDbMigrator.addAppsItems(honeyDataSource, list, map, i6, (i10 & 8) != 0 ? false : z2, (i10 & 16) != 0 ? false : z3);
    }

    /* JADX WARN: Code duplicated, block: B:60:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:63:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:64:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:67:0x0207  */
    /* JADX WARN: Code duplicated, block: B:82:? A[RETURN, SYNTHETIC] */
    private final void addAppsTrayApp(List<? extends Object> list, Map<Integer, Integer> map, boolean z2, boolean z3) {
        Bitmap bitmap;
        AppsTray appsTray;
        int iIntValue;
        AppsTray appsTray2 = AppsTray.CONTAINER;
        Integer num = (Integer) list.get(appsTray2.ordinal());
        ContainerType containerType = (num != null ? num.intValue() : -1) == CONTAINER_APPS ? ContainerType.ITEM_GROUP : ContainerType.FOLDER;
        Integer numValueOf = containerType == ContainerType.FOLDER ? Integer.valueOf(((Integer) a.g(appsTray2, list, "null cannot be cast to non-null type kotlin.Int")).intValue() + this.favoritesMaxId + this.stackedWidgetMaxId) : map.get((Integer) a.g(AppsTray.SCREEN, list, "null cannot be cast to non-null type kotlin.Int"));
        int iIntValue2 = ((Integer) a.g(AppsTray.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue() + this.favoritesMaxId + this.stackedWidgetMaxId;
        writeToFileLog("addAppsTrayApp " + z2 + " : " + iIntValue2 + " (" + numValueOf + ") - " + list);
        String str = (String) list.get(AppsTray.COMPONENT_NAME.ordinal());
        if (str == null) {
            return;
        }
        int iIntValue3 = ((Integer) a.g(AppsTray.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        if (z2) {
            insertMultiDisplayPosition$default(this, iIntValue2, containerType, numValueOf, ((Integer) a.g(AppsTray.RANK, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, 0, 48, null);
            return;
        }
        Integer num2 = (Integer) list.get(AppsTray.RESTORED.ordinal());
        int iIntValue4 = num2 != null ? num2.intValue() : 0;
        ComponentKey componentKey = new ComponentKey(str, iIntValue3);
        Bitmap bitmap2 = null;
        if (iIntValue4 == IconState.NONE.getState() || !isLegacyDbExist(ICON_DB_NAME)) {
            bitmap = bitmap2;
        } else {
            try {
                Cursor cursorRawQuery = getIconDb().rawQuery("SELECT icon FROM icons WHERE componentName='" + componentKey.getComponentName().flattenToString() + "'", null);
                Bitmap bitmapDecodeByteArray = null;
                while (cursorRawQuery.moveToNext()) {
                    try {
                        try {
                            Object value = getValue(cursorRawQuery, 0, FieldType.BLOB);
                            if (value != null) {
                                byte[] bArr = (byte[]) value;
                                boolean z9 = true;
                                if (bArr.length != 0) {
                                    z9 = false;
                                }
                                if (!z9) {
                                    bitmapDecodeByteArray = BitmapFactory.decodeByteArray((byte[]) value, 0, bArr.length);
                                } else {
                                    continue;
                                }
                            }
                        } catch (Exception e3) {
                            e = e3;
                            bitmap2 = bitmapDecodeByteArray;
                            writeToFileLog("addAppsTrayApp (loading icon) err : " + e);
                            bitmap = bitmap2;
                            LogTagBuildersKt.info(this, iIntValue4 + ", " + str + ", " + bitmap);
                            HoneyDataSource honeyDataSource = this.honeyDataSource;
                            ItemType itemType = ItemType.APP;
                            String str2 = (String) list.get(AppsTray.TITLE.ordinal());
                            appsTray = AppsTray.RANK;
                            int iIntValue5 = ((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
                            HiddenType.Companion companion = HiddenType.Companion;
                            Integer num3 = (Integer) list.get(AppsTray.HIDDEN.ordinal());
                            HiddenType type = companion.getType(num3 != null ? num3.intValue() : 0);
                            if (numValueOf != null) {
                                iIntValue = numValueOf.intValue();
                            } else {
                                iIntValue = -1;
                            }
                            String str3 = null;
                            honeyDataSource.insertItem(new ItemData(iIntValue2, itemType, str2, null, str, 0, bitmap, str3, str3, 0, 0, iIntValue3, iIntValue4, type, 0, 0, iIntValue5, null, 0, 0, containerType, iIntValue, 0.0f, 0.0f, 0.0f, null, 0, 130992040, null));
                            if (z3) {
                                insertMultiDisplayPosition$default(this, iIntValue2, containerType, numValueOf, ((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, 0, 48, null);
                            }
                        }
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            c.l(cursorRawQuery, th2);
                            throw th3;
                        }
                    }
                }
                c.l(cursorRawQuery, null);
                bitmap = bitmapDecodeByteArray;
            } catch (Exception e10) {
                e = e10;
            }
        }
        LogTagBuildersKt.info(this, iIntValue4 + ", " + str + ", " + bitmap);
        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
        ItemType itemType2 = ItemType.APP;
        String str4 = (String) list.get(AppsTray.TITLE.ordinal());
        appsTray = AppsTray.RANK;
        int iIntValue6 = ((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        HiddenType.Companion companion2 = HiddenType.Companion;
        Integer num4 = (Integer) list.get(AppsTray.HIDDEN.ordinal());
        HiddenType type2 = companion2.getType(num4 != null ? num4.intValue() : 0);
        if (numValueOf != null) {
            iIntValue = numValueOf.intValue();
        } else {
            iIntValue = -1;
        }
        String str5 = null;
        honeyDataSource2.insertItem(new ItemData(iIntValue2, itemType2, str4, null, str, 0, bitmap, str5, str5, 0, 0, iIntValue3, iIntValue4, type2, 0, 0, iIntValue6, null, 0, 0, containerType, iIntValue, 0.0f, 0.0f, 0.0f, null, 0, 130992040, null));
        if (z3) {
            insertMultiDisplayPosition$default(this, iIntValue2, containerType, numValueOf, ((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, 0, 48, null);
        }
    }

    public static /* synthetic */ void addAppsTrayApp$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            z3 = false;
        }
        legacyDbMigrator.addAppsTrayApp(list, map, z2, z3);
    }

    private final void addAppsTrayFolder(List<? extends Object> list, Map<Integer, Integer> map, boolean z2, boolean z3) {
        int i6 = this.favoritesMaxId + this.stackedWidgetMaxId;
        AppsTray appsTray = AppsTray.ID;
        int iIntValue = i6 + ((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        Integer num = map.get((Integer) a.g(AppsTray.SCREEN, list, "null cannot be cast to non-null type kotlin.Int"));
        int iIntValue2 = num != null ? num.intValue() : -1;
        writeToFileLog("addAppsTrayFolder " + z2 + " : " + iIntValue + " (" + iIntValue2 + ") - " + list);
        if (z2) {
            insertMultiDisplayPosition$default(this, iIntValue, ContainerType.ITEM_GROUP, Integer.valueOf(iIntValue2), ((Integer) a.g(AppsTray.RANK, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, 0, 48, null);
            return;
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        ItemType itemType = ItemType.FOLDER;
        String str = (String) list.get(AppsTray.TITLE.ordinal());
        if (str == null) {
            str = "";
        }
        AppsTray appsTray2 = AppsTray.RANK;
        int iIntValue3 = ((Integer) a.g(appsTray2, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        int iIntValue4 = ((Integer) a.g(AppsTray.OPTIONS, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        int iIntValue5 = ((Integer) a.g(AppsTray.COLOR, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        ContainerType containerType = ContainerType.ITEM_GROUP;
        String str2 = null;
        honeyDataSource.insertItem(new ItemData(iIntValue, itemType, str, null, null, 0, null, str2, str2, iIntValue4, iIntValue5, ((Integer) a.g(AppsTray.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, null, 0, 0, iIntValue3, null, 0, 0, containerType, iIntValue2, 0.0f, 0.0f, 0.0f, null, 0, 131002872, null));
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            collectionLockId(((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), iIntValue);
        }
        if (z3) {
            insertMultiDisplayPosition$default(this, iIntValue, containerType, Integer.valueOf(iIntValue2), ((Integer) a.g(appsTray2, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, 0, 48, null);
        }
    }

    public static /* synthetic */ void addAppsTrayFolder$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            z3 = false;
        }
        legacyDbMigrator.addAppsTrayFolder(list, map, z2, z3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void addExtraItemGroups() {
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        ItemGroupData itemGroupData = new ItemGroupData(honeyDataSource.getNewHoneyGroupId(), HoneyType.FINDER.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null);
        honeyDataSource.insertItemGroup(itemGroupData);
        writeToFileLog("add finder to DB " + itemGroupData);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0030  */
    /* JADX WARN: Code duplicated, block: B:39:0x012f  */
    private final void addFavoritesApp(List<? extends Object> list, Map<Integer, Integer> map, boolean z2, boolean z3) throws URISyntaxException {
        int iIntValue;
        int i6;
        int iIntValue2;
        Bitmap bitmapDecodeByteArray;
        if (z2) {
            Integer num = (Integer) list.get(FavoritesExtraPosition.CONTAINER.ordinal());
            if (num != null) {
                iIntValue = num.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        } else {
            Integer num2 = (Integer) list.get(Favorites.CONTAINER.ordinal());
            if (num2 != null) {
                iIntValue = num2.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        }
        if (i6 == -1) {
            return;
        }
        ContainerType favoritesContainer = getFavoritesContainer(i6);
        Integer favoritesNewContainerId = getFavoritesNewContainerId(list, map, favoritesContainer, i6, z2);
        if (z2) {
            Object obj = list.get(FavoritesExtraPosition.ID.ordinal());
            k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            iIntValue2 = ((Integer) obj).intValue();
        } else if (!z3 || this.isHomeOnlyMode) {
            iIntValue2 = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        } else {
            int i10 = this.favoritesMaxId + 1;
            this.favoritesMaxId = i10;
            iIntValue2 = i10 + this.stackedWidgetMaxId;
        }
        writeToFileLog("addFavoritesApp " + z2 + " " + iIntValue2 + "(" + favoritesNewContainerId + "): " + list);
        if (z2) {
            Object obj2 = list.get(FavoritesExtraPosition.RANK.ordinal());
            k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue3 = ((Integer) obj2).intValue();
            Object obj3 = list.get(FavoritesExtraPosition.CELL_X.ordinal());
            k.k(obj3, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue4 = ((Integer) obj3).intValue();
            Object obj4 = list.get(FavoritesExtraPosition.CELL_Y.ordinal());
            k.k(obj4, "null cannot be cast to non-null type kotlin.Int");
            insertMultiDisplayPosition(iIntValue2, favoritesContainer, favoritesNewContainerId, iIntValue3, iIntValue4, ((Integer) obj4).intValue());
            return;
        }
        Intent uri = Intent.parseUri((String) a.h(Favorites.INTENT, list, "null cannot be cast to non-null type kotlin.String"), 0);
        if (uri.getComponent() == null) {
            writeToFileLog("addFavoritesApp - component is null " + list);
            return;
        }
        byte[] bArr = (byte[]) list.get(Favorites.ICON.ordinal());
        if (bArr == null) {
            bitmapDecodeByteArray = null;
        } else {
            if (true ^ (bArr.length == 0)) {
                bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
            } else {
                bitmapDecodeByteArray = null;
            }
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        ItemType itemType = ItemType.APP;
        String str = (String) list.get(Favorites.TITLE.ordinal());
        ComponentName component = uri.getComponent();
        String strFlattenToShortString = component != null ? component.flattenToShortString() : null;
        Integer num3 = (Integer) list.get(Favorites.RESTORED.ordinal());
        int iIntValue5 = num3 != null ? num3.intValue() : 0;
        HiddenType.Companion companion = HiddenType.Companion;
        Integer num4 = (Integer) list.get(Favorites.HIDDEN.ordinal());
        HiddenType type = companion.getType(num4 != null ? num4.intValue() : 0);
        Favorites favorites = Favorites.CELL_X;
        Integer num5 = (Integer) list.get(favorites.ordinal());
        int iIntValue6 = num5 != null ? num5.intValue() : -1;
        Favorites favorites2 = Favorites.CELL_Y;
        Integer num6 = (Integer) list.get(favorites2.ordinal());
        int iIntValue7 = num6 != null ? num6.intValue() : -1;
        Favorites favorites3 = Favorites.RANK;
        Integer num7 = (Integer) list.get(favorites3.ordinal());
        honeyDataSource.insertItem(new ItemData(iIntValue2, itemType, str, null, strFlattenToShortString, 0, bitmapDecodeByteArray, null, null, 0, 0, ((Integer) a.h(Favorites.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), iIntValue5, type, 0, 0, num7 != null ? num7.intValue() : -1, null, iIntValue6, iIntValue7, favoritesContainer, favoritesNewContainerId != null ? favoritesNewContainerId.intValue() : -1, 0.0f, 0.0f, 0.0f, null, 0, 130205608, null));
        if (z3 && this.isHomeOnlyMode) {
            insertMultiDisplayPosition(iIntValue2, favoritesContainer, favoritesNewContainerId, ((Integer) a.h(favorites3, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites2, list, "null cannot be cast to non-null type kotlin.Int")).intValue());
        }
    }

    public static /* synthetic */ void addFavoritesApp$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, boolean z3, int i6, Object obj) throws URISyntaxException {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            z3 = false;
        }
        legacyDbMigrator.addFavoritesApp(list, map, z2, z3);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0030  */
    private final void addFavoritesFolder(List<? extends Object> list, Map<Integer, Integer> map, boolean z2, boolean z3) {
        int iIntValue;
        int i6;
        int iIntValue2;
        if (z2) {
            Integer num = (Integer) list.get(FavoritesExtraPosition.CONTAINER.ordinal());
            if (num != null) {
                iIntValue = num.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        } else {
            Integer num2 = (Integer) list.get(Favorites.CONTAINER.ordinal());
            if (num2 != null) {
                iIntValue = num2.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        }
        if (i6 == -1) {
            return;
        }
        ContainerType containerType = ContainerType.ITEM_GROUP;
        Integer favoritesNewContainerId = getFavoritesNewContainerId(list, map, containerType, i6, z2);
        if (z2) {
            Object obj = list.get(FavoritesExtraPosition.ID.ordinal());
            k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            iIntValue2 = ((Integer) obj).intValue();
        } else if (!z3 || this.isHomeOnlyMode) {
            iIntValue2 = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        } else {
            int i10 = this.favoritesMaxId + 1;
            this.favoritesMaxId = i10;
            iIntValue2 = i10 + this.stackedWidgetMaxId;
        }
        writeToFileLog("addFavoritesFolder " + z2 + " " + iIntValue2 + "(" + favoritesNewContainerId + "): " + list);
        if (z2) {
            Object obj2 = list.get(FavoritesExtraPosition.RANK.ordinal());
            k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue3 = ((Integer) obj2).intValue();
            Object obj3 = list.get(FavoritesExtraPosition.CELL_X.ordinal());
            k.k(obj3, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue4 = ((Integer) obj3).intValue();
            Object obj4 = list.get(FavoritesExtraPosition.CELL_Y.ordinal());
            k.k(obj4, "null cannot be cast to non-null type kotlin.Int");
            insertMultiDisplayPosition(iIntValue2, containerType, favoritesNewContainerId, iIntValue3, iIntValue4, ((Integer) obj4).intValue());
            return;
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        ItemType itemType = ItemType.FOLDER;
        String str = (String) list.get(Favorites.TITLE.ordinal());
        if (str == null) {
            str = "";
        }
        String str2 = str;
        Favorites favorites = Favorites.CELL_X;
        Integer num3 = (Integer) list.get(favorites.ordinal());
        int iIntValue5 = num3 != null ? num3.intValue() : -1;
        Favorites favorites2 = Favorites.CELL_Y;
        Integer num4 = (Integer) list.get(favorites2.ordinal());
        int iIntValue6 = num4 != null ? num4.intValue() : -1;
        Favorites favorites3 = Favorites.RANK;
        Integer num5 = (Integer) list.get(favorites3.ordinal());
        honeyDataSource.insertItem(new ItemData(iIntValue2, itemType, str2, null, null, 0, null, null, null, ((Integer) a.h(Favorites.OPTIONS, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(Favorites.COLOR, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(Favorites.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, null, 0, 0, num5 != null ? num5.intValue() : -1, null, iIntValue5, iIntValue6, containerType, favoritesNewContainerId != null ? favoritesNewContainerId.intValue() : -1, 0.0f, 0.0f, 0.0f, null, 0, 130216440, null));
        if (z3) {
            if (this.isHomeOnlyMode) {
                insertMultiDisplayPosition(iIntValue2, containerType, favoritesNewContainerId, ((Integer) a.h(favorites3, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites2, list, "null cannot be cast to non-null type kotlin.Int")).intValue());
            } else {
                addFolderChildWithFullSyncBackupData(list, map, iIntValue2);
            }
        }
    }

    public static /* synthetic */ void addFavoritesFolder$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        if ((i6 & 8) != 0) {
            z3 = false;
        }
        legacyDbMigrator.addFavoritesFolder(list, map, z2, z3);
    }

    private final void addFolderChildWithFullSyncBackupData(List<? extends Object> list, Map<Integer, Integer> map, int i6) {
        String strR = android.support.v4.media.e.r("favorites", this.mode.getPostFix(), FULL_SYNC_BACKUP_POST_FIX);
        int iIntValue = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        StringBuilder sbM = i4.e.m("SELECT * FROM ", strR, " WHERE ", Favorites.CONTAINER.getKey(), " = ");
        sbM.append(iIntValue);
        Cursor cursorRawQuery = getSourceDb().rawQuery(sbM.toString(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    for (Favorites favorites : Favorites.values()) {
                        arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favorites.getKey()), favorites.getType()));
                    }
                    arrayList.set(Favorites.CONTAINER.ordinal(), Integer.valueOf(i6));
                    Object obj = arrayList.get(Favorites.ITEM_TYPE.ordinal());
                    k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    ItemType itemTypeTypeString = typeString(((Integer) obj).intValue());
                    int i10 = WhenMappings.$EnumSwitchMapping$0[itemTypeTypeString.ordinal()];
                    if (i10 == 1) {
                        addFavoritesApp$default(this, arrayList, map, false, true, 4, null);
                    } else if (i10 == 3 || i10 == 4 || i10 == 5) {
                        addShortcut$default(this, arrayList, map, itemTypeTypeString, true, false, 16, null);
                    }
                } catch (Exception e3) {
                    writeToFileLog("addFolderChildWithFullSyncBackupData err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
    }

    private final void addHomeMainPageItem(String str, Map<Integer, Integer> map) {
        Cursor cursorRawQuery = getSourceDb().rawQuery("SELECT * FROM " + str + " WHERE " + getSelectionForHomeMainItemFromFullSyncBackup(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    for (Favorites favorites : Favorites.values()) {
                        arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favorites.getKey()), favorites.getType()));
                    }
                    Object obj = arrayList.get(Favorites.ITEM_TYPE.ordinal());
                    k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    ItemType itemTypeTypeString = typeString(((Integer) obj).intValue());
                    switch (WhenMappings.$EnumSwitchMapping$0[itemTypeTypeString.ordinal()]) {
                        case 1:
                            addFavoritesApp$default(this, arrayList, map, false, true, 4, null);
                            break;
                        case 2:
                            addFavoritesFolder$default(this, arrayList, map, false, true, 4, null);
                            break;
                        case 3:
                        case 4:
                        case 5:
                            addShortcut(arrayList, map, itemTypeTypeString, true, true);
                            break;
                        case 6:
                            addAppWidget(arrayList, map, true);
                            break;
                        case 7:
                            addStackedWidget(arrayList, map, true);
                            break;
                    }
                } catch (Exception e3) {
                    writeToFileLog("addHomeMainPageItem err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0030  */
    private final void addShortcut(List<? extends Object> list, Map<Integer, Integer> map, ItemType itemType, boolean z2, boolean z3) {
        int iIntValue;
        int i6;
        int iIntValue2;
        Bitmap bitmapDecodeByteArray;
        if (z2) {
            Integer num = (Integer) list.get(FavoritesExtraPosition.CONTAINER.ordinal());
            if (num != null) {
                iIntValue = num.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        } else {
            Integer num2 = (Integer) list.get(Favorites.CONTAINER.ordinal());
            if (num2 != null) {
                iIntValue = num2.intValue();
                i6 = iIntValue;
            } else {
                i6 = -1;
            }
        }
        if (i6 == -1) {
            return;
        }
        ContainerType favoritesContainer = getFavoritesContainer(i6);
        Integer favoritesNewContainerId = getFavoritesNewContainerId(list, map, favoritesContainer, i6, z2);
        if (z2) {
            Object obj = list.get(FavoritesExtraPosition.ID.ordinal());
            k.k(obj, "null cannot be cast to non-null type kotlin.Int");
            iIntValue2 = ((Integer) obj).intValue();
        } else if (!z3 || this.isHomeOnlyMode) {
            iIntValue2 = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
        } else {
            int i10 = this.favoritesMaxId + 1;
            this.favoritesMaxId = i10;
            iIntValue2 = i10 + this.stackedWidgetMaxId;
        }
        writeToFileLog("addShortcut " + z2 + " " + iIntValue2 + "(" + favoritesNewContainerId + "): " + list);
        if (z2) {
            Object obj2 = list.get(FavoritesExtraPosition.RANK.ordinal());
            k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue3 = ((Integer) obj2).intValue();
            Object obj3 = list.get(FavoritesExtraPosition.CELL_X.ordinal());
            k.k(obj3, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue4 = ((Integer) obj3).intValue();
            Object obj4 = list.get(FavoritesExtraPosition.CELL_Y.ordinal());
            k.k(obj4, "null cannot be cast to non-null type kotlin.Int");
            insertMultiDisplayPosition(iIntValue2, favoritesContainer, favoritesNewContainerId, iIntValue3, iIntValue4, ((Integer) obj4).intValue());
            return;
        }
        byte[] bArr = (byte[]) list.get(Favorites.ICON.ordinal());
        if (itemType == ItemType.SHORTCUT) {
            if (bArr != null) {
                bitmapDecodeByteArray = bArr.length == 0 ? null : BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
            }
            writeToFileLog("shortcut icon is null or empty.");
            return;
        }
        Bitmap bitmap = bitmapDecodeByteArray;
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        String str = (String) list.get(Favorites.TITLE.ordinal());
        String str2 = (String) list.get(Favorites.INTENT.ordinal());
        String str3 = (String) list.get(Favorites.ICON_PACKAGE.ordinal());
        String str4 = (String) list.get(Favorites.ICON_RESOURCE.ordinal());
        Favorites favorites = Favorites.CELL_X;
        Integer num3 = (Integer) list.get(favorites.ordinal());
        int iIntValue5 = num3 != null ? num3.intValue() : -1;
        Favorites favorites2 = Favorites.CELL_Y;
        Integer num4 = (Integer) list.get(favorites2.ordinal());
        int iIntValue6 = num4 != null ? num4.intValue() : -1;
        Favorites favorites3 = Favorites.RANK;
        Integer num5 = (Integer) list.get(favorites3.ordinal());
        honeyDataSource.insertItem(new ItemData(iIntValue2, itemType, str, str2, null, 0, bitmap, str3, str4, 0, 0, ((Integer) a.h(Favorites.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, null, 0, 0, num5 != null ? num5.intValue() : -1, null, iIntValue5, iIntValue6, favoritesContainer, favoritesNewContainerId != null ? favoritesNewContainerId.intValue() : -1, 0.0f, 0.0f, 0.0f, null, 0, 130217520, null));
        if (z3 && this.isHomeOnlyMode) {
            insertMultiDisplayPosition(iIntValue2, favoritesContainer, favoritesNewContainerId, ((Integer) a.h(favorites3, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), ((Integer) a.h(favorites2, list, "null cannot be cast to non-null type kotlin.Int")).intValue());
        }
    }

    public static /* synthetic */ void addShortcut$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, ItemType itemType, boolean z2, boolean z3, int i6, Object obj) {
        legacyDbMigrator.addShortcut(list, map, itemType, (i6 & 8) != 0 ? false : z2, (i6 & 16) != 0 ? false : z3);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final void addStackedWidget(List<? extends Object> list, Map<Integer, Integer> map, boolean z2) {
        int i6;
        if (isLegacyDbExist(STACKED_WIDGET_DB_NAME)) {
            int iIntValue = ((Integer) a.h(Favorites.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
            if (z2) {
                int i10 = this.favoritesMaxId + 1;
                this.favoritesMaxId = i10;
                i6 = i10 + this.stackedWidgetMaxId;
            } else {
                i6 = iIntValue;
            }
            writeToFileLog("addStackedWidget : " + i6 + " " + list);
            HoneyDataSource honeyDataSource = this.honeyDataSource;
            ItemType itemType = ItemType.STACKED_WIDGET;
            Integer num = (Integer) list.get(Favorites.CELL_X.ordinal());
            int iIntValue2 = num != null ? num.intValue() : -1;
            Integer num2 = (Integer) list.get(Favorites.CELL_Y.ordinal());
            int iIntValue3 = num2 != null ? num2.intValue() : -1;
            Integer num3 = (Integer) list.get(Favorites.SPAN_X.ordinal());
            int iIntValue4 = num3 != null ? num3.intValue() : 1;
            Integer num4 = (Integer) list.get(Favorites.SPAN_Y.ordinal());
            int iIntValue5 = num4 != null ? num4.intValue() : 1;
            ContainerType containerType = ContainerType.ITEM_GROUP;
            Integer num5 = map.get((Integer) a.h(Favorites.SCREEN, list, "null cannot be cast to non-null type kotlin.Int"));
            honeyDataSource.insertItem(new ItemData(i6, itemType, null, null, null, 0, null, null, null, 0, 0, ((Integer) a.h(Favorites.PROFILE_ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue(), 0, null, iIntValue4, iIntValue5, 0, null, iIntValue2, iIntValue3, containerType, num5 != null ? num5.intValue() : -1, 0.0f, 0.0f, 0.0f, null, 0, 130234364, null));
            Cursor cursorRawQuery = getStackedWidgetDb().rawQuery("SELECT * FROM stackedwidgetlist WHERE container=" + iIntValue, null);
            Throwable th2 = null;
            while (cursorRawQuery.moveToNext()) {
                try {
                    try {
                        ArrayList arrayList = new ArrayList();
                        for (StackedWidget stackedWidget : StackedWidget.values()) {
                            arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(stackedWidget.getKey()), stackedWidget.getType()));
                        }
                        int i11 = this.stackedWidgetMaxId + 1;
                        this.stackedWidgetMaxId = i11;
                        int i12 = this.favoritesMaxId + i11;
                        writeToFileLog("addStackedWidget child " + i12 + "(" + i6 + "): " + arrayList);
                        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
                        ItemType itemType2 = ItemType.WIDGET;
                        String str = null;
                        String str2 = null;
                        Object obj = arrayList.get(StackedWidget.APP_WIDGET_PROVIDER.ordinal());
                        k.k(obj, "null cannot be cast to non-null type kotlin.String");
                        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString((String) obj);
                        Object objFlattenToShortString = componentNameUnflattenFromString != null ? componentNameUnflattenFromString.flattenToShortString() : th2;
                        Object obj2 = arrayList.get(StackedWidget.APP_WIDGET_ID.ordinal());
                        k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
                        int iIntValue6 = ((Integer) obj2).intValue();
                        Bitmap bitmap = null;
                        String str3 = null;
                        String str4 = null;
                        int i13 = 0;
                        int i14 = 0;
                        int i15 = 0;
                        int i16 = 0;
                        HiddenType hiddenType = null;
                        Integer num6 = (Integer) arrayList.get(StackedWidget.SPAN_X.ordinal());
                        int iIntValue7 = num6 != null ? num6.intValue() : 1;
                        Integer num7 = (Integer) arrayList.get(StackedWidget.SPAN_Y.ordinal());
                        int iIntValue8 = num7 != null ? num7.intValue() : 1;
                        Integer num8 = (Integer) arrayList.get(StackedWidget.RANK.ordinal());
                        honeyDataSource2.insertItem(new ItemData(i12, itemType2, str, str2, objFlattenToShortString, iIntValue6, bitmap, str3, str4, i13, i14, i15, i16, hiddenType, iIntValue7, iIntValue8, num8 != null ? num8.intValue() : 0, null, 0, 0, ContainerType.STACK_WIDGET, i6, 0.0f, 0.0f, 0.0f, null, 0, 130957260, null));
                        LogTagBuildersKt.info(this, "addStackedWidget added : " + i12);
                    } catch (Exception e3) {
                        writeToFileLog("addStackedWidget err : " + e3);
                    }
                    th2 = null;
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        c.l(cursorRawQuery, th3);
                        throw th4;
                    }
                }
            }
            c.l(cursorRawQuery, th2);
            getStackedWidgetDb().execSQL("DELETE FROM stackedwidgetlist WHERE container=" + iIntValue);
        }
    }

    public static /* synthetic */ void addStackedWidget$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, boolean z2, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            z2 = false;
        }
        legacyDbMigrator.addStackedWidget(list, map, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void closeLegacyDb() {
        if (getSourceDb().isOpen()) {
            getSourceDb().close();
        }
        if (getIconDb().isOpen()) {
            getIconDb().close();
        }
    }

    private final void collectionLockId(int i6, int i10) {
        String string = this.context.getSharedPreferences(LOCKED_RECORD_NAME_DEF, 0).getString(LOCK_CONTAINER_MENU, "");
        if (string == null || !dn.n.D0(string, new String[]{SEPARATOR_PACKAGE}).contains(String.valueOf(i6))) {
            return;
        }
        writeToFileLog(android.support.v4.media.e.m("collectionLockId: odlId: ", i6, " newId: ", i10));
        this.folderLockMap.put(String.valueOf(i6), String.valueOf(i10));
    }

    private final void drop(SQLiteDatabase sQLiteDatabase, String str) {
        try {
            sQLiteDatabase.execSQL("DROP TABLE " + str);
            writeToFileLog("drop table : " + str);
        } catch (Exception e3) {
            writeToFileLog("fail to drop table : " + str + " - " + e3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dropLegacyTable() {
        getSourceDb().beginTransaction();
        Iterator<T> it = this.dropTables.iterator();
        while (it.hasNext()) {
            drop(getSourceDb(), (String) it.next());
        }
        getSourceDb().setTransactionSuccessful();
        getSourceDb().endTransaction();
        this.dropTables.clear();
    }

    private final ContainerType getFavoritesContainer(int i6) {
        if (i6 == -1) {
            return ContainerType.UNDEFINED;
        }
        return (i6 == CONTAINER_HOTSEAT || i6 == -100) ? ContainerType.ITEM_GROUP : ContainerType.FOLDER;
    }

    private final Integer getFavoritesNewContainerId(List<? extends Object> list, Map<Integer, Integer> map, ContainerType containerType, int i6, boolean z2) {
        int iIntValue;
        if (i6 == -1) {
            return -1;
        }
        if (containerType == ContainerType.FOLDER) {
            if (z2) {
                Object obj = list.get(FavoritesExtraPosition.CONTAINER.ordinal());
                k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                iIntValue = ((Integer) obj).intValue();
            } else {
                iIntValue = ((Integer) a.h(Favorites.CONTAINER, list, "null cannot be cast to non-null type kotlin.Int")).intValue();
            }
            return Integer.valueOf(iIntValue);
        }
        if (i6 == CONTAINER_HOTSEAT) {
            Integer num = z2 ? (Integer) list.get(FavoritesExtraPosition.SCREEN.ordinal()) : (Integer) list.get(Favorites.SCREEN.ordinal());
            return (num != null && num.intValue() == CONTAINER_HOTSEAT_FRONT) ? map.get(Integer.valueOf(CONTAINER_HOTSEAT_FRONT)) : map.get(Integer.valueOf(CONTAINER_HOTSEAT));
        }
        if (!z2) {
            return map.get((Integer) a.h(Favorites.SCREEN, list, "null cannot be cast to non-null type kotlin.Int"));
        }
        Object obj2 = list.get(FavoritesExtraPosition.SCREEN.ordinal());
        k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
        return map.get((Integer) obj2);
    }

    public static /* synthetic */ Integer getFavoritesNewContainerId$default(LegacyDbMigrator legacyDbMigrator, List list, Map map, ContainerType containerType, int i6, boolean z2, int i10, Object obj) {
        if ((i10 & 16) != 0) {
            z2 = false;
        }
        return legacyDbMigrator.getFavoritesNewContainerId(list, map, containerType, i6, z2);
    }

    private final SQLiteDatabase getIconDb() {
        Object value = this.iconDb$delegate.getValue();
        k.l(value, "<get-iconDb>(...)");
        return (SQLiteDatabase) value;
    }

    private final int getIntValueWithQuery(String str) {
        return (int) DatabaseUtils.longForQuery(getSourceDb(), str, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String getOldTableList() {
        Cursor cursorRawQuery = getSourceDb().rawQuery("SELECT name FROM sqlite_master WHERE type='table'", null);
        String str = "";
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    str = ((Object) str) + cursorRawQuery.getString(0) + ", ";
                } catch (Exception e3) {
                    writeToFileLog("getOldTableList err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
        return str;
    }

    private final String getQueryStringForAppsMainPositionWithAppsTrayFullSyncBackup(String str, String str2) {
        String key = AppsTray.SCREEN.getKey();
        String key2 = AppsTrayExtraPosition.SCREEN.getKey();
        String key3 = AppsTray.RANK.getKey();
        String key4 = AppsTrayExtraPosition.RANK.getKey();
        AppsTray appsTray = AppsTray.COMPONENT_NAME;
        String key5 = appsTray.getKey();
        String key6 = appsTray.getKey();
        AppsTray appsTray2 = AppsTray.PROFILE_ID;
        String key7 = appsTray2.getKey();
        String key8 = appsTray2.getKey();
        AppsTray appsTray3 = AppsTray.ITEM_TYPE;
        String key9 = appsTray3.getKey();
        String key10 = appsTray3.getKey();
        String key11 = appsTray3.getKey();
        AppsTray appsTray4 = AppsTray.CONTAINER;
        String key12 = appsTray4.getKey();
        String key13 = appsTray4.getKey();
        AppsTray appsTray5 = AppsTray.TITLE;
        AppsTray appsTray6 = AppsTray.ID;
        String key14 = appsTray6.getKey();
        String key15 = appsTray6.getKey();
        String key16 = appsTray3.getKey();
        String key17 = appsTray3.getKey();
        String key18 = appsTray3.getKey();
        String key19 = appsTray4.getKey();
        StringBuilder sbM = i4.e.m("SELECT A.*, B.", key, " AS ", key2, ", B.");
        android.support.v4.media.e.A(sbM, key3, " AS ", key4, " FROM ");
        android.support.v4.media.e.A(sbM, str, " AS A JOIN ", str2, " AS B ON ((A.");
        android.support.v4.media.e.A(sbM, key5, " = B.", key6, " AND A.");
        android.support.v4.media.e.A(sbM, key7, " = B.", key8, " AND A.");
        android.support.v4.media.e.A(sbM, key9, " = 0 AND A.", key10, " = B.");
        android.support.v4.media.e.A(sbM, key11, " AND A.", key12, " = B.");
        sbM.append(key13);
        sbM.append(") OR ((A.");
        sbM.append(appsTray5);
        sbM.append(" = B.");
        sbM.append(appsTray5);
        sbM.append(" OR A.");
        sbM.append(key14);
        sbM.append(" = B.");
        android.support.v4.media.e.A(sbM, key15, ") AND A.", key16, " = 2 AND A.");
        android.support.v4.media.e.A(sbM, key17, " = B.", key18, ")) WHERE A.");
        return a.m(sbM, key19, " = -102");
    }

    private final String getQueryStringForMainPositionWithFavoritesFullSyncBackup(String str, String str2) {
        Favorites favorites = Favorites.ID;
        String key = favorites.getKey();
        String key2 = Favorites.SCREEN.getKey();
        String key3 = Favorites.CELL_X.getKey();
        String key4 = Favorites.CELL_Y.getKey();
        String key5 = Favorites.RANK.getKey();
        Favorites favorites2 = Favorites.INTENT;
        String key6 = favorites2.getKey();
        String key7 = favorites2.getKey();
        Favorites favorites3 = Favorites.PROFILE_ID;
        String key8 = favorites3.getKey();
        String key9 = favorites3.getKey();
        Favorites favorites4 = Favorites.ITEM_TYPE;
        String key10 = favorites4.getKey();
        String key11 = favorites4.getKey();
        String key12 = favorites4.getKey();
        String key13 = favorites4.getKey();
        String key14 = favorites4.getKey();
        String key15 = favorites4.getKey();
        Favorites favorites5 = Favorites.TITLE;
        String key16 = favorites5.getKey();
        String key17 = favorites5.getKey();
        String key18 = favorites.getKey();
        String key19 = favorites.getKey();
        String key20 = favorites4.getKey();
        String key21 = favorites4.getKey();
        String key22 = favorites4.getKey();
        Favorites favorites6 = Favorites.CONTAINER;
        String key23 = favorites6.getKey();
        String key24 = favorites6.getKey();
        String key25 = favorites6.getKey();
        String key26 = favorites6.getKey();
        StringBuilder sbM = i4.e.m("SELECT A.", key, ", B.", key2, ", B.");
        android.support.v4.media.e.A(sbM, key3, ", B.", key4, ", B.");
        android.support.v4.media.e.A(sbM, key5, " FROM ", str, " AS A JOIN ");
        android.support.v4.media.e.A(sbM, str2, " AS B ON ((A.", key6, " = B.");
        android.support.v4.media.e.A(sbM, key7, " AND A.", key8, " = B.");
        android.support.v4.media.e.A(sbM, key9, " AND (A.", key10, " = 0 OR A.");
        android.support.v4.media.e.A(sbM, key11, " = 1 OR A.", key12, " = 6 OR A.");
        android.support.v4.media.e.A(sbM, key13, " = 7) AND A.", key14, " = B.");
        android.support.v4.media.e.A(sbM, key15, ") OR ((A.", key16, " = B.");
        android.support.v4.media.e.A(sbM, key17, " OR A.", key18, " = B.");
        android.support.v4.media.e.A(sbM, key19, ") AND A.", key20, " = 2 AND A.");
        android.support.v4.media.e.A(sbM, key21, " = B.", key22, ")) WHERE ((A.");
        android.support.v4.media.e.A(sbM, key23, " = -100 OR A.", key24, " = -101) AND (B.");
        sbM.append(key25);
        sbM.append(" = -100 OR B.");
        sbM.append(key26);
        sbM.append(" = -101))");
        return sbM.toString();
    }

    private final int getRecordCountOrDropTableIfEmpty(String str) {
        int intValueWithQuery = getIntValueWithQuery(android.support.v4.media.e.q("SELECT count(*) FROM ", str));
        if (intValueWithQuery <= 0) {
            LogTagBuildersKt.info(this, "dropTableIfEmpty : " + str);
            getSourceDb().execSQL("DROP TABLE " + str);
        }
        return intValueWithQuery;
    }

    private final String getSelectionForHomeMainItemFromFullSyncBackup() {
        String strM0 = m.M0(this.mainWorkspacePageIds, SEPARATOR_PACKAGE, "(", ")", null, 56);
        if (this.isHomeOnlyMode) {
            String key = Favorites.CONTAINER.getKey();
            String key2 = Favorites.SCREEN.getKey();
            Favorites favorites = Favorites.ITEM_TYPE;
            String key3 = favorites.getKey();
            String key4 = favorites.getKey();
            StringBuilder sbM = i4.e.m("(", key, " = -100 AND ", key2, " in ");
            android.support.v4.media.e.A(sbM, strM0, ") AND (", key3, " = 4 OR ");
            return a.m(sbM, key4, " = 102)");
        }
        Favorites favorites2 = Favorites.CONTAINER;
        String key5 = favorites2.getKey();
        Favorites favorites3 = Favorites.SCREEN;
        String key6 = favorites3.getKey();
        String key7 = favorites2.getKey();
        String key8 = favorites3.getKey();
        StringBuilder sbM2 = i4.e.m("(", key5, " = -100 AND ", key6, " in ");
        android.support.v4.media.e.A(sbM2, strM0, ") OR (", key7, " = -101 AND ");
        return a.m(sbM2, key8, " = -1010)");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final SQLiteDatabase getSourceDb() {
        Object value = this.sourceDb$delegate.getValue();
        k.l(value, "<get-sourceDb>(...)");
        return (SQLiteDatabase) value;
    }

    private final SQLiteDatabase getStackedWidgetDb() {
        Object value = this.stackedWidgetDb$delegate.getValue();
        k.l(value, "<get-stackedWidgetDb>(...)");
        return (SQLiteDatabase) value;
    }

    private final Object getValue(Cursor cursor, int i6, FieldType fieldType) {
        int i10 = WhenMappings.$EnumSwitchMapping$1[fieldType.ordinal()];
        if (i10 == 1) {
            if (cursor.isNull(i6)) {
                return null;
            }
            return Integer.valueOf(cursor.getInt(i6));
        }
        if (i10 == 2) {
            if (cursor.isNull(i6)) {
                return null;
            }
            return cursor.getString(i6);
        }
        if (i10 != 3) {
            throw new y();
        }
        if (cursor.isNull(i6)) {
            return null;
        }
        return cursor.getBlob(i6);
    }

    private final Map<Integer, Integer> getWorkspacePages(Map<DisplayType, ? extends Map<Integer, Integer>> map, boolean z2) {
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (this.isFoldableModel && z2) {
            Map<Integer, Integer> map2 = map.get(SCREEN_TYPE_FRONT);
            if (map2 != null) {
                linkedHashMap.putAll(map2);
            }
        } else {
            Iterator<T> it = map.keySet().iterator();
            while (it.hasNext()) {
                Map<Integer, Integer> map3 = map.get((DisplayType) it.next());
                if (map3 != null) {
                    linkedHashMap.putAll(map3);
                }
            }
        }
        return linkedHashMap;
    }

    private final void insertMultiDisplayPosition(int i6, ContainerType containerType, Integer num, int i10, int i11, int i12) {
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        honeyDataSource.insertMultiDisplayPosition(new MultiDisplayPosition(honeyDataSource.getNewMultiDisplayPositionId(), i6, SCREEN_TYPE_FRONT, containerType, num != null ? num.intValue() : -1, i11, i12, i10));
    }

    public static /* synthetic */ void insertMultiDisplayPosition$default(LegacyDbMigrator legacyDbMigrator, int i6, ContainerType containerType, Integer num, int i10, int i11, int i12, int i13, Object obj) {
        legacyDbMigrator.insertMultiDisplayPosition(i6, containerType, num, i10, (i13 & 16) != 0 ? -1 : i11, (i13 & 32) != 0 ? -1 : i12);
    }

    private final boolean isLegacyDbExist(String str) {
        File databasePath = this.context.getDatabasePath(str);
        k.l(databasePath, "context.getDatabasePath(dbName)");
        return databasePath.exists();
    }

    public static /* synthetic */ boolean isLegacyDbExist$default(LegacyDbMigrator legacyDbMigrator, String str, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = DB_NAME;
        }
        return legacyDbMigrator.isLegacyDbExist(str);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean isTableExists(String str) {
        Cursor cursorQuery = getSourceDb().query(true, "sqlite_master", new String[]{"tbl_name"}, "tbl_name = ?", new String[]{str}, null, null, null, null, null);
        try {
            boolean z2 = cursorQuery.getCount() > 0;
            c.l(cursorQuery, null);
            return z2;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                c.l(cursorQuery, th2);
                throw th3;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean migrateAppsTray() {
        Cursor cursor;
        Throwable th2;
        boolean z2;
        String strQ = isTableExists(android.support.v4.media.e.q(APPS_TRAY, this.mode.getPostFix())) ? android.support.v4.media.e.q(APPS_TRAY, this.mode.getPostFix()) : APPS_TRAY;
        int i6 = 0;
        if (!isTableExists(strQ) || getRecordCountOrDropTableIfEmpty(strQ) <= 0) {
            return false;
        }
        boolean zIsTableExists = isTableExists(android.support.v4.media.e.r(APPS_TRAY, this.mode.getPostFix(), FULL_SYNC_BACKUP_POST_FIX));
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        int newHoneyGroupId = honeyDataSource.getNewHoneyGroupId();
        honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.APP_SCREEN.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null));
        int newHoneyGroupId2 = honeyDataSource.getNewHoneyGroupId();
        honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId2, HoneyType.APPLIST.getType(), newHoneyGroupId, null, 0, 0, 0, zIsTableExists ? SCREEN_TYPE_FRONT : SCREEN_TYPE_MAIN, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32632, null));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        SQLiteDatabase sourceDb = getSourceDb();
        String key = AppsTray.PROFILE_ID.getKey();
        String key2 = AppsTray.ID.getKey();
        StringBuilder sbM = i4.e.m("SELECT * FROM ", strQ, " ORDER BY ", key, ", ");
        sbM.append(key2);
        Cursor cursorRawQuery = sourceDb.rawQuery(sbM.toString(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    AppsTray[] appsTrayArrValues = AppsTray.values();
                    int length = appsTrayArrValues.length;
                    while (i6 < length) {
                        try {
                            AppsTray appsTray = appsTrayArrValues[i6];
                            arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTray.getKey()), appsTray.getType()));
                            i6++;
                        } catch (Throwable th3) {
                            th2 = th3;
                            cursor = cursorRawQuery;
                            try {
                                throw th2;
                            } catch (Throwable th4) {
                                c.l(cursor, th2);
                                throw th4;
                            }
                        }
                    }
                    boolean z3 = zIsTableExists;
                    z2 = zIsTableExists;
                    cursor = cursorRawQuery;
                    try {
                        try {
                            addAppsItems$default(this, honeyDataSource, arrayList, linkedHashMap, newHoneyGroupId2, false, z3, 8, null);
                        } catch (Exception e3) {
                            e = e3;
                            writeToFileLog("migrateAppsTray err : " + e);
                        }
                        i6 = 0;
                        cursorRawQuery = cursor;
                        zIsTableExists = z2;
                    } catch (Throwable th5) {
                        th = th5;
                        th2 = th;
                        throw th2;
                    }
                } catch (Exception e10) {
                    e = e10;
                    z2 = zIsTableExists;
                    cursor = cursorRawQuery;
                }
            } catch (Throwable th6) {
                th = th6;
                cursor = cursorRawQuery;
            }
        }
        c.l(cursorRawQuery, null);
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            updateFolderLockPref();
        }
        if (!this.isFoldableModel) {
            this.dropTables.add(strQ);
        }
        LogTagBuildersKt.info(this, "migrateAppsTray - finish");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean migrateAppsTrayExtraPosition() {
        Cursor cursor;
        Throwable th2;
        HoneyDataSource honeyDataSource;
        LogTagBuildersKt.info(this, "migrateAppsTrayExtraPosition");
        String postFix = this.mode.getPostFix();
        String strQ = APPS_TRAY;
        if (isTableExists(android.support.v4.media.e.q(APPS_TRAY, postFix))) {
            strQ = android.support.v4.media.e.q(APPS_TRAY, this.mode.getPostFix());
        }
        String str = strQ;
        int i6 = 0;
        if (!isTableExists(str)) {
            return false;
        }
        String postFix2 = this.mode.getPostFix();
        String strQ2 = APPS_TRAY_EXTRA_POSITION;
        if (isTableExists(android.support.v4.media.e.q(APPS_TRAY_EXTRA_POSITION, postFix2))) {
            strQ2 = android.support.v4.media.e.q(APPS_TRAY_EXTRA_POSITION, this.mode.getPostFix());
        }
        String str2 = strQ2;
        if (!isTableExists(str2)) {
            return false;
        }
        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
        int id2 = honeyDataSource2.getHoneyGroupData(HoneyType.APP_SCREEN.getType(), DeviceStatusSource.Companion.getDISPLAY_MAIN()).get(0).getId();
        int newHoneyGroupId = honeyDataSource2.getNewHoneyGroupId();
        honeyDataSource2.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.APPLIST.getType(), id2, null, 0, 0, 0, SCREEN_TYPE_FRONT, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32632, null));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        SQLiteDatabase sourceDb = getSourceDb();
        String key = AppsTray.SCREEN.getKey();
        String key2 = AppsTrayExtraPosition.SCREEN.getKey();
        String key3 = AppsTray.RANK.getKey();
        String key4 = AppsTrayExtraPosition.RANK.getKey();
        StringBuilder sbM = i4.e.m("SELECT A.*, B.", key, " AS ", key2, ", B.");
        android.support.v4.media.e.A(sbM, key3, " AS ", key4, " FROM ");
        sbM.append(str);
        sbM.append(" AS A JOIN ");
        sbM.append(str2);
        sbM.append(" AS B ON A._id = B._id");
        Cursor cursorRawQuery = sourceDb.rawQuery(sbM.toString(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    AppsTray[] appsTrayArrValues = AppsTray.values();
                    int length = appsTrayArrValues.length;
                    for (int i10 = i6; i10 < length; i10++) {
                        try {
                            AppsTray appsTray = appsTrayArrValues[i10];
                            arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTray.getKey()), appsTray.getType()));
                        } catch (Throwable th3) {
                            th2 = th3;
                            cursor = cursorRawQuery;
                            try {
                                throw th2;
                            } catch (Throwable th4) {
                                c.l(cursor, th2);
                                throw th4;
                            }
                        }
                    }
                    ArrayList arrayList2 = new ArrayList();
                    AppsTrayExtraPosition[] appsTrayExtraPositionArrValues = AppsTrayExtraPosition.values();
                    int length2 = appsTrayExtraPositionArrValues.length;
                    while (i6 < length2) {
                        AppsTrayExtraPosition appsTrayExtraPosition = appsTrayExtraPositionArrValues[i6];
                        arrayList2.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTrayExtraPosition.getKey()), appsTrayExtraPosition.getType()));
                        i6++;
                    }
                    arrayList.set(AppsTray.SCREEN.ordinal(), arrayList2.get(AppsTrayExtraPosition.SCREEN.ordinal()));
                    arrayList.set(AppsTray.RANK.ordinal(), arrayList2.get(AppsTrayExtraPosition.RANK.ordinal()));
                    HoneyDataSource honeyDataSource3 = honeyDataSource2;
                    honeyDataSource = honeyDataSource2;
                    cursor = cursorRawQuery;
                    try {
                        try {
                            addAppsItems$default(this, honeyDataSource3, arrayList, linkedHashMap, newHoneyGroupId, true, false, 16, null);
                        } catch (Throwable th5) {
                            th = th5;
                            th2 = th;
                            throw th2;
                        }
                    } catch (Exception e3) {
                        e = e3;
                        writeToFileLog("migrateAppsTrayExtraPosition err : " + e);
                    }
                } catch (Exception e10) {
                    e = e10;
                    honeyDataSource = honeyDataSource2;
                    cursor = cursorRawQuery;
                }
                i6 = 0;
                cursorRawQuery = cursor;
                honeyDataSource2 = honeyDataSource;
            } catch (Throwable th6) {
                th = th6;
                cursor = cursorRawQuery;
            }
        }
        c.l(cursorRawQuery, null);
        if (Rune.Companion.getSUPPORT_FOLDER_LOCK()) {
            updateFolderLockPref();
        }
        this.dropTables.add(str);
        this.dropTables.add(str2);
        LogTagBuildersKt.info(this, "migrateAppsTrayExtraPosition - finish");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void migrateAppsTrayFullSyncBackup(String str) {
        LogTagBuildersKt.info(this, "migrateAppsTrayFullSyncBackup");
        String postFix = this.mode.getPostFix();
        String strQ = APPS_TRAY;
        if (isTableExists(android.support.v4.media.e.q(APPS_TRAY, postFix))) {
            strQ = android.support.v4.media.e.q(APPS_TRAY, this.mode.getPostFix());
        }
        String postFix2 = this.mode.getPostFix();
        String strQ2 = APPS_TRAY_EXTRA_POSITION;
        if (isTableExists(android.support.v4.media.e.q(APPS_TRAY_EXTRA_POSITION, postFix2))) {
            strQ2 = android.support.v4.media.e.q(APPS_TRAY_EXTRA_POSITION, this.mode.getPostFix());
        }
        if (!isTableExists(strQ) || !isTableExists(strQ2) || !isTableExists(str)) {
            getSourceDb().execSQL("DROP TABLE IF EXISTS " + strQ);
            getSourceDb().execSQL("DROP TABLE IF EXISTS " + strQ2);
            getSourceDb().execSQL("DROP TABLE IF EXISTS " + str);
            writeToFileLog("apps tray tables are not exists");
            return;
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        int id2 = honeyDataSource.getHoneyGroupData(HoneyType.APP_SCREEN.getType(), DeviceStatusSource.Companion.getDISPLAY_MAIN()).get(0).getId();
        int newHoneyGroupId = honeyDataSource.getNewHoneyGroupId();
        honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.APPLIST.getType(), id2, null, 0, 0, 0, SCREEN_TYPE_MAIN, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32632, null));
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        ArrayList arrayList = new ArrayList();
        Cursor cursorRawQuery = getSourceDb().rawQuery(getQueryStringForAppsMainPositionWithAppsTrayFullSyncBackup(strQ, str), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList2 = new ArrayList();
                    for (AppsTray appsTray : AppsTray.values()) {
                        arrayList2.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTray.getKey()), appsTray.getType()));
                    }
                    ArrayList arrayList3 = new ArrayList();
                    for (AppsTrayExtraPosition appsTrayExtraPosition : AppsTrayExtraPosition.values()) {
                        arrayList3.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTrayExtraPosition.getKey()), appsTrayExtraPosition.getType()));
                    }
                    arrayList2.set(AppsTray.SCREEN.ordinal(), arrayList3.get(AppsTrayExtraPosition.SCREEN.ordinal()));
                    arrayList2.set(AppsTray.RANK.ordinal(), arrayList3.get(AppsTrayExtraPosition.RANK.ordinal()));
                    arrayList.add(Integer.valueOf(updateAppsItem(arrayList2, linkedHashMap, newHoneyGroupId)));
                } catch (Exception e3) {
                    writeToFileLog("migrateAppsTrayFullSyncBackup err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
        updateMainPositionOfRemainAppsItem(newHoneyGroupId, strQ, arrayList);
        this.dropTables.add(strQ);
        this.dropTables.add(strQ2);
        this.dropTables.add(str);
        writeToFileLog("migrateAppsTrayFullSyncBackup - finish");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean migrateFavorites(Map<DisplayType, ? extends Map<Integer, Integer>> map) {
        String strQ = isTableExists(android.support.v4.media.e.q("favorites", this.mode.getPostFix())) ? android.support.v4.media.e.q("favorites", this.mode.getPostFix()) : "favorites";
        if (!isTableExists(strQ)) {
            return false;
        }
        boolean zIsTableExists = isTableExists(android.support.v4.media.e.r("favorites", this.mode.getPostFix(), FULL_SYNC_BACKUP_POST_FIX));
        boolean z2 = this.isFoldableModel && this.isHomeOnlyMode && zIsTableExists;
        int intValueWithQuery = getIntValueWithQuery("SELECT max(" + Favorites.ID.getKey() + ") FROM " + strQ);
        this.favoritesMaxId = intValueWithQuery;
        writeToFileLog("migrateFavorites : " + strQ + " - " + intValueWithQuery);
        Map<Integer, Integer> workspacePages = getWorkspacePages(map, zIsTableExists);
        for (Map.Entry<Integer, Integer> entry : workspacePages.entrySet()) {
            writeToFileLog("PAGES : " + entry.getKey() + " - " + entry.getValue());
        }
        Cursor cursorRawQuery = getSourceDb().rawQuery("SELECT * FROM " + strQ, null);
        int i6 = 0;
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    Favorites[] favoritesArrValues = Favorites.values();
                    int length = favoritesArrValues.length;
                    for (int i10 = i6; i10 < length; i10++) {
                        Favorites favorites = favoritesArrValues[i10];
                        arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favorites.getKey()), favorites.getType()));
                    }
                    Object obj = arrayList.get(Favorites.ITEM_TYPE.ordinal());
                    k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    int iIntValue = ((Integer) obj).intValue();
                    if (iIntValue == 101) {
                        BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new LegacyDbMigrator$migrateFavorites$2$2(this, null), 2, null);
                    }
                    ItemType itemTypeTypeString = typeString(iIntValue);
                    switch (WhenMappings.$EnumSwitchMapping$0[itemTypeTypeString.ordinal()]) {
                        case 1:
                            addFavoritesApp$default(this, arrayList, workspacePages, false, z2, 4, null);
                            break;
                        case 2:
                            addFavoritesFolder$default(this, arrayList, workspacePages, false, z2, 4, null);
                            break;
                        case 3:
                        case 4:
                        case 5:
                            addShortcut$default(this, arrayList, workspacePages, itemTypeTypeString, false, z2, 8, null);
                            break;
                        case 6:
                            addAppWidget$default(this, arrayList, workspacePages, false, 4, null);
                            continue;
                        case 7:
                            addStackedWidget$default(this, arrayList, workspacePages, false, 4, null);
                            break;
                    }
                } catch (Exception e3) {
                    writeToFileLog("migrateFavorites err : " + e3);
                }
                i6 = 0;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
        if (!this.isFoldableModel) {
            this.dropTables.add(strQ);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean migrateFavoritesExtraPosition(Map<Integer, Integer> map) {
        if (!isTableExists("favoritesExtraPosition")) {
            return false;
        }
        String strQ = isTableExists(android.support.v4.media.e.q("favorites", this.mode.getPostFix())) ? android.support.v4.media.e.q("favorites", this.mode.getPostFix()) : "favorites";
        writeToFileLog(android.support.v4.media.e.l("migrateFavoritesExtraPosition : favoritesExtraPosition - ", this.favoritesMaxId));
        for (Map.Entry<Integer, Integer> entry : map.entrySet()) {
            LogTagBuildersKt.info(this, "PAGES : " + entry.getKey() + " - " + entry.getValue());
        }
        Cursor cursorRawQuery = getSourceDb().rawQuery("select B.*, A." + Favorites.ITEM_TYPE.getKey() + " from " + strQ + " AS A JOIN favoritesExtraPosition B on A._id = B._id", null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList = new ArrayList();
                    for (FavoritesExtraPosition favoritesExtraPosition : FavoritesExtraPosition.values()) {
                        arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favoritesExtraPosition.getKey()), favoritesExtraPosition.getType()));
                    }
                    Object obj = arrayList.get(FavoritesExtraPosition.ITEM_TYPE.ordinal());
                    k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    ItemType itemTypeTypeString = typeString(((Integer) obj).intValue());
                    int i6 = WhenMappings.$EnumSwitchMapping$0[itemTypeTypeString.ordinal()];
                    if (i6 == 1) {
                        addFavoritesApp$default(this, arrayList, map, true, false, 8, null);
                    } else if (i6 == 2) {
                        addFavoritesFolder$default(this, arrayList, map, true, false, 8, null);
                    } else if (i6 == 3 || i6 == 4 || i6 == 5) {
                        addShortcut$default(this, arrayList, map, itemTypeTypeString, true, false, 16, null);
                    }
                } catch (Exception e3) {
                    writeToFileLog("migrateFavoritesExtraPosition err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
        this.dropTables.add(strQ);
        this.dropTables.add("favoritesExtraPosition");
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void migrateFavoritesFullSyncBackup(String str, Map<Integer, Integer> map) {
        if (map.isEmpty() || this.mainWorkspacePageIds.isEmpty()) {
            writeToFileLog("migrateFavoritesFullSyncBackupTable : main page is empty");
            this.dropTables.add(str);
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(this.scope, this.ioDispatcher, null, new AnonymousClass1(null), 2, null);
        addHomeMainPageItem(str, map);
        String strQ = isTableExists(android.support.v4.media.e.q("favorites", this.mode.getPostFix())) ? android.support.v4.media.e.q("favorites", this.mode.getPostFix()) : "favorites";
        if (this.isHomeOnlyMode) {
            updateHomeMainPosition(strQ, str, map);
        }
        this.dropTables.add(strQ);
        this.dropTables.add(str);
        if (this.isHomeOnlyMode) {
            this.dropTables.add("favoritesExtraPosition");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Map<DisplayType, Map<Integer, Integer>> migrateWorkspaceScreens() {
        String strQ = isTableExists(android.support.v4.media.e.q(WORKSPACE_SCREENS, this.mode.getPostFix())) ? android.support.v4.media.e.q(WORKSPACE_SCREENS, this.mode.getPostFix()) : WORKSPACE_SCREENS;
        String strR = (this.isFoldableModel && isTableExists(android.support.v4.media.e.r(WORKSPACE_SCREENS, this.mode.getPostFix(), FULL_SYNC_BACKUP_POST_FIX))) ? android.support.v4.media.e.r(WORKSPACE_SCREENS, this.mode.getPostFix(), FULL_SYNC_BACKUP_POST_FIX) : null;
        writeToFileLog("migrateWorkspaceScreens : " + strQ + ", backup table : " + strR);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        if (!isTableExists(strQ) || getRecordCountOrDropTableIfEmpty(strQ) <= 0) {
            return linkedHashMap;
        }
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        honeyDataSource.clearAll("begin migrate");
        int iOrdinal = WorkspaceScreens.ID.ordinal();
        int iOrdinal2 = WorkspaceScreens.RANK.ordinal();
        int iOrdinal3 = WorkspaceScreens.TYPE.ordinal();
        int newHoneyGroupId = honeyDataSource.getNewHoneyGroupId();
        honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.HOME_SCREEN.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null));
        ArrayList<DisplayType> arrayListQ = uh.a.Q(SCREEN_TYPE_MAIN);
        if (this.isFoldableModel) {
            arrayListQ.add(SCREEN_TYPE_FRONT);
        }
        for (DisplayType displayType : arrayListQ) {
            int newHoneyGroupId2 = honeyDataSource.getNewHoneyGroupId();
            String str = strQ;
            honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId2, HoneyType.WORKSPACE.getType(), newHoneyGroupId, null, 0, 0, 0, displayType, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32632, null));
            LinkedHashMap linkedHashMap2 = new LinkedHashMap();
            linkedHashMap.put(displayType, linkedHashMap2);
            String str2 = (strR == null || displayType != SCREEN_TYPE_MAIN) ? str : strR;
            writeToFileLog("migrateWorkspaceScreens : screenType - " + displayType + " " + str2);
            SQLiteDatabase sourceDb = getSourceDb();
            String key = WorkspaceScreens.TYPE.getKey();
            int value = displayType.getValue();
            LinkedHashMap linkedHashMap3 = linkedHashMap;
            StringBuilder sbM = i4.e.m("SELECT * FROM ", str2, " WHERE ", key, "=");
            sbM.append(value);
            Cursor cursorRawQuery = sourceDb.rawQuery(sbM.toString(), null);
            while (cursorRawQuery.moveToNext()) {
                try {
                    try {
                        ArrayList arrayList = new ArrayList();
                        for (WorkspaceScreens workspaceScreens : WorkspaceScreens.values()) {
                            arrayList.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(workspaceScreens.getKey()), workspaceScreens.getType()));
                        }
                        writeToFileLog("legacy workspace screen " + arrayList);
                        if ((arrayList.get(iOrdinal) instanceof Integer) && !linkedHashMap2.containsKey(arrayList.get(iOrdinal))) {
                            int newHoneyGroupId3 = honeyDataSource.getNewHoneyGroupId();
                            Object obj = arrayList.get(iOrdinal2);
                            k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                            int iIntValue = ((Integer) obj).intValue();
                            DisplayType.Companion companion = DisplayType.Companion;
                            Object obj2 = arrayList.get(iOrdinal3);
                            k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
                            honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId3, HoneyType.PAGE.getType(), newHoneyGroupId2, null, 0, 0, iIntValue, companion.getType(((Integer) obj2).intValue()), null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
                            Object obj3 = arrayList.get(iOrdinal);
                            k.k(obj3, "null cannot be cast to non-null type kotlin.Int");
                            int iIntValue2 = ((Integer) obj3).intValue();
                            linkedHashMap2.put(Integer.valueOf(iIntValue2), Integer.valueOf(newHoneyGroupId3));
                            if (displayType == SCREEN_TYPE_MAIN) {
                                this.mainWorkspacePageIds.add(Integer.valueOf(iIntValue2));
                            }
                            writeToFileLog("WORKSPACE_SCREENS : legacy id - " + iIntValue2 + " / id - " + newHoneyGroupId3);
                        }
                    } catch (Exception e3) {
                        writeToFileLog("migrateWorkspaceScreens err : " + e3);
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        c.l(cursorRawQuery, th2);
                        throw th3;
                    }
                }
            }
            c.l(cursorRawQuery, null);
            int newHoneyGroupId4 = honeyDataSource.getNewHoneyGroupId();
            honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId4, HoneyType.HOTSEAT.getType(), newHoneyGroupId, null, 0, 0, 0, displayType, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32632, null));
            if (displayType == SCREEN_TYPE_MAIN) {
                linkedHashMap2.put(Integer.valueOf(CONTAINER_HOTSEAT), Integer.valueOf(newHoneyGroupId4));
            } else {
                linkedHashMap2.put(Integer.valueOf(CONTAINER_HOTSEAT_FRONT), Integer.valueOf(newHoneyGroupId4));
            }
            strQ = str;
            linkedHashMap = linkedHashMap3;
        }
        LinkedHashMap linkedHashMap4 = linkedHashMap;
        this.dropTables.add(strQ);
        if (strR != null) {
            this.dropTables.add(strR);
        }
        return linkedHashMap4;
    }

    private final ItemType typeString(int i6) {
        if (i6 == 0) {
            return ItemType.APP;
        }
        if (i6 == 1) {
            return ItemType.SHORTCUT;
        }
        if (i6 == 2) {
            return ItemType.FOLDER;
        }
        if (i6 == 4) {
            return ItemType.WIDGET;
        }
        if (i6 == 102) {
            return ItemType.STACKED_WIDGET;
        }
        if (i6 != 6) {
            return i6 != 7 ? ItemType.UNDEFINED : ItemType.PAIR_APPS;
        }
        return ItemType.DEEP_SHORTCUT;
    }

    private final int updateAppsItem(List<Object> list, Map<Integer, Integer> map, int i6) {
        HoneyDataSource honeyDataSource;
        AppsTray appsTray = AppsTray.SCREEN;
        Integer num = (Integer) list.get(appsTray.ordinal());
        int iIntValue = num != null ? num.intValue() : -1;
        Integer num2 = (Integer) list.get(AppsTray.CONTAINER.ordinal());
        int iIntValue2 = num2 != null ? num2.intValue() : -1;
        HoneyDataSource honeyDataSource2 = this.honeyDataSource;
        if (iIntValue2 != CONTAINER_APPS || iIntValue == -1 || map.containsKey(Integer.valueOf(iIntValue))) {
            honeyDataSource = honeyDataSource2;
        } else {
            int newHoneyGroupId = honeyDataSource2.getNewHoneyGroupId();
            honeyDataSource = honeyDataSource2;
            honeyDataSource.insertItemGroup(new ItemGroupData(newHoneyGroupId, HoneyType.PAGE.getType(), i6, null, 0, 0, iIntValue, SCREEN_TYPE_MAIN, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
            map.put(Integer.valueOf(iIntValue), Integer.valueOf(newHoneyGroupId));
            LogTagBuildersKt.info(this, "updateAppsItems APPS_TRAY add page : " + iIntValue + " - " + newHoneyGroupId);
        }
        int i10 = WhenMappings.$EnumSwitchMapping$0[typeString(((Integer) a.g(AppsTray.ITEM_TYPE, list, "null cannot be cast to non-null type kotlin.Int")).intValue()).ordinal()];
        if (i10 != 1 && i10 != 2) {
            return -1;
        }
        int iIntValue3 = ((Integer) a.g(AppsTray.ID, list, "null cannot be cast to non-null type kotlin.Int")).intValue() + this.favoritesMaxId + this.stackedWidgetMaxId;
        ItemData honeyData = honeyDataSource.getHoneyData(iIntValue3);
        if (honeyData == null) {
            return iIntValue3;
        }
        Integer num3 = map.get((Integer) a.g(appsTray, list, "null cannot be cast to non-null type kotlin.Int"));
        honeyData.setContainerId(num3 != null ? num3.intValue() : -1);
        honeyData.setRank(((Integer) a.g(AppsTray.RANK, list, "null cannot be cast to non-null type kotlin.Int")).intValue());
        honeyDataSource.updateItem(honeyData);
        return iIntValue3;
    }

    private final void updateFolderLockPref() {
        if (!this.folderLockMap.isEmpty()) {
            StringBuilder sb2 = new StringBuilder("");
            Iterator<Map.Entry<String, String>> it = this.folderLockMap.entrySet().iterator();
            while (it.hasNext()) {
                sb2.append(it.next().getValue());
                sb2.append(SEPARATOR_PACKAGE);
            }
            writeToFileLog("updateFolderLockPref: " + ((Object) sb2));
            this.context.getSharedPreferences(LOCKED_RECORD_NAME_DEF, 0).edit().putString(LOCK_CONTAINER_MENU, sb2.toString()).apply();
            this.folderLockMap.clear();
        }
    }

    private final void updateHomeMainPosition(String str, String str2, Map<Integer, Integer> map) {
        ArrayList arrayList = new ArrayList();
        Cursor cursorRawQuery = getSourceDb().rawQuery(getQueryStringForMainPositionWithFavoritesFullSyncBackup(str, str2), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    ArrayList arrayList2 = new ArrayList();
                    for (FavoritesFullSyncMainPosition favoritesFullSyncMainPosition : FavoritesFullSyncMainPosition.values()) {
                        arrayList2.add(getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favoritesFullSyncMainPosition.getKey()), favoritesFullSyncMainPosition.getType()));
                    }
                    Object obj = arrayList2.get(FavoritesFullSyncMainPosition.ID.ordinal());
                    k.k(obj, "null cannot be cast to non-null type kotlin.Int");
                    int iIntValue = ((Integer) obj).intValue();
                    ItemData honeyData = this.honeyDataSource.getHoneyData(iIntValue);
                    if (honeyData != null) {
                        Object obj2 = arrayList2.get(FavoritesFullSyncMainPosition.SCREEN.ordinal());
                        k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
                        int iIntValue2 = ((Integer) obj2).intValue();
                        Integer num = iIntValue2 == CONTAINER_HOTSEAT_MAIN ? map.get(Integer.valueOf(CONTAINER_HOTSEAT)) : map.get(Integer.valueOf(iIntValue2));
                        honeyData.setContainerId(num != null ? num.intValue() : -1);
                        Object obj3 = arrayList2.get(FavoritesFullSyncMainPosition.CELL_X.ordinal());
                        k.k(obj3, "null cannot be cast to non-null type kotlin.Int");
                        honeyData.setPositionX(((Integer) obj3).intValue());
                        Object obj4 = arrayList2.get(FavoritesFullSyncMainPosition.CELL_Y.ordinal());
                        k.k(obj4, "null cannot be cast to non-null type kotlin.Int");
                        honeyData.setPositionY(((Integer) obj4).intValue());
                        Object obj5 = arrayList2.get(FavoritesFullSyncMainPosition.RANK.ordinal());
                        k.k(obj5, "null cannot be cast to non-null type kotlin.Int");
                        honeyData.setRank(((Integer) obj5).intValue());
                        this.honeyDataSource.updateItem(honeyData);
                        arrayList.add(Integer.valueOf(iIntValue));
                    }
                } catch (Exception e3) {
                    writeToFileLog("updateHomeMainPosition err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
        updateMainPositionOfRemainHomeItem(str, arrayList, map);
    }

    private final void updateMainPositionOfRemainAppsItem(int i6, String str, List<Integer> list) {
        ItemData honeyData;
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        Iterator<T> it = honeyDataSource.getHoneyGroupData(i6, DeviceStatusSource.Companion.getDISPLAY_MAIN()).iterator();
        if (!it.hasNext()) {
            throw new NoSuchElementException();
        }
        Object next = it.next();
        if (it.hasNext()) {
            int rank = ((ItemGroupData) next).getRank();
            do {
                Object next2 = it.next();
                int rank2 = ((ItemGroupData) next2).getRank();
                if (rank < rank2) {
                    next = next2;
                    rank = rank2;
                }
            } while (it.hasNext());
        }
        int id2 = ((ItemGroupData) next).getId();
        SQLiteDatabase sourceDb = getSourceDb();
        String key = AppsTray.ID.getKey();
        String key2 = AppsTray.CONTAINER.getKey();
        StringBuilder sbM = i4.e.m("SELECT ", key, " FROM ", str, " WHERE ");
        sbM.append(key2);
        sbM.append(" = -102");
        Cursor cursorRawQuery = sourceDb.rawQuery(sbM.toString(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    AppsTray appsTray = AppsTray.ID;
                    Object value = getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(appsTray.getKey()), appsTray.getType());
                    k.k(value, "null cannot be cast to non-null type kotlin.Int");
                    int iIntValue = this.favoritesMaxId + this.stackedWidgetMaxId + ((Integer) value).intValue();
                    if (!list.contains(Integer.valueOf(iIntValue)) && (honeyData = honeyDataSource.getHoneyData(iIntValue)) != null) {
                        honeyData.setContainerId(id2);
                        honeyData.setRank(Integer.MAX_VALUE);
                        honeyDataSource.updateItem(honeyData);
                        LogTagBuildersKt.info(this, "update apps undefined " + honeyData);
                    }
                } catch (Exception e3) {
                    writeToFileLog("updateMainPositionOfRemainAppsItem err : " + e3);
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
    }

    private final void updateMainPositionOfRemainHomeItem(String str, List<Integer> list, Map<Integer, Integer> map) {
        ItemData honeyData;
        HoneyDataSource honeyDataSource = this.honeyDataSource;
        Iterator<T> it = map.values().iterator();
        int rank = -1;
        int id2 = -1;
        while (it.hasNext()) {
            ItemGroupData honeyGroupData = honeyDataSource.getHoneyGroupData(((Number) it.next()).intValue());
            if (honeyGroupData != null && honeyGroupData.getRank() > rank) {
                rank = honeyGroupData.getRank();
                id2 = honeyGroupData.getId();
            }
        }
        SQLiteDatabase sourceDb = getSourceDb();
        String key = Favorites.ID.getKey();
        Favorites favorites = Favorites.CONTAINER;
        String key2 = favorites.getKey();
        String key3 = favorites.getKey();
        Favorites favorites2 = Favorites.ITEM_TYPE;
        String key4 = favorites2.getKey();
        String key5 = favorites2.getKey();
        String key6 = favorites2.getKey();
        String key7 = favorites2.getKey();
        String key8 = favorites2.getKey();
        StringBuilder sbM = i4.e.m("SELECT ", key, " FROM ", str, " WHERE (");
        android.support.v4.media.e.A(sbM, key2, " = -100 OR ", key3, " = -101) AND (");
        android.support.v4.media.e.A(sbM, key4, " = 0 OR ", key5, " = 1 OR ");
        android.support.v4.media.e.A(sbM, key6, " = 6 OR ", key7, " = 2 OR ");
        sbM.append(key8);
        sbM.append(" = 7)");
        Cursor cursorRawQuery = sourceDb.rawQuery(sbM.toString(), null);
        while (cursorRawQuery.moveToNext()) {
            try {
                try {
                    Favorites favorites3 = Favorites.ID;
                    Object value = getValue(cursorRawQuery, cursorRawQuery.getColumnIndex(favorites3.getKey()), favorites3.getType());
                    k.k(value, "null cannot be cast to non-null type kotlin.Int");
                    int iIntValue = ((Integer) value).intValue();
                    try {
                        if (!list.contains(Integer.valueOf(iIntValue)) && (honeyData = honeyDataSource.getHoneyData(iIntValue)) != null) {
                            honeyData.setContainerId(id2);
                            try {
                                honeyData.setPosition(-1, -1);
                                honeyDataSource.updateItem(honeyData);
                                LogTagBuildersKt.info(this, "update home undefined " + honeyData);
                            } catch (Exception e3) {
                                e = e3;
                                writeToFileLog("updateMainPositionOfRemainHomeItem err : " + e);
                            }
                        }
                    } catch (Exception e10) {
                        e = e10;
                        writeToFileLog("updateMainPositionOfRemainHomeItem err : " + e);
                    }
                } catch (Exception e11) {
                    e = e11;
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorRawQuery, th2);
                    throw th3;
                }
            }
        }
        c.l(cursorRawQuery, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void writeToFileLog(String str) {
        LogTagBuildersKt.infoToFile$default(this, this.context, this.scope, str, null, 8, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final Object migrate(Continuation<? super Boolean> continuation) {
        return BuildersKt.withContext(this.defaultDispatcher, new AnonymousClass2(null), continuation);
    }
}
