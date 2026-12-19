package com.honeyspace.common.utils;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Point;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.DisplayType;
import dn.f;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.Set;
import nm.m;
import nm.o;
import nm.q;

/* JADX INFO: loaded from: classes.dex */
public final class BnrUtils implements LogTag {
    private static final String ACTION = "com.sec.android.intent.action.";
    public static final String APPS_VIEW_TYPE_ALPHABETIC = "ALPHABETIC";
    public static final String APPS_VIEW_TYPE_CUSTOM = "CUSTOM";
    public static final String AUTO_BACKUP_ACTION = "com.sec.android.app.launcher.action.AUTO_BACKUP";
    public static final String AUTO_BACKUP_FILE = "AutoBackupFile";
    public static final String AUTO_BACKUP_SOURCE = "HomeStar";
    public static final String BACKUP_PREVIEW = "Preview";
    public static final String BACKUP_RESTORE_RESULT = "backup_restore_result";
    public static final String BACKUP_TIME = "backupTime";
    public static final int BNR_ERROR_CODE_INVALID_DATA = 3;
    public static final int BNR_ERROR_CODE_PERMISSION_DENIED = 4;
    public static final int BNR_ERROR_CODE_STORAGE_FULL = 2;
    public static final int BNR_ERROR_CODE_SUCCESS = 0;
    public static final int BNR_ERROR_CODE_TRANSFER_FAIL = 6;
    public static final int BNR_ERROR_CODE_UNKNOWN = 1;
    public static final int BNR_RESULT_FAIL = 1;
    public static final int BNR_RESULT_OK = 0;
    public static final String FILE_PATH = "filePath";
    private static final String INTENT_EXTRA_FIRST_RESTORE = "FIRST_RESTORE";
    private static final String INTENT_EXTRA_RESTORE_STATE_KEY = "EXTRA_RESTORE_STEP";
    private static final String INTENT_EXTRA_SECOND_RESTORE = "SECOND_RESTORE";
    public static final String IOS_HOME_MODE_KEY = "ios_home_mode";
    public static final String KEEP_DUMMY_PREF_KEY = "keep_dummy_pref_key";
    public static final String KEY_DEBUG_LEVEL = "DEBUG_LEVEL";
    public static final String KEY_EXPORT_SESSION_TIME = "EXPORT_SESSION_TIME";
    public static final String KEY_SAVE_PATH_URIS = "SAVE_PATH_URIS";
    public static final String KEY_SECURITY_LEVEL = "SECURITY_LEVEL";
    public static final String KEY_SESSION_KEY = "SESSION_KEY";
    public static final String KEY_SOURCE = "SOURCE";
    private static final String KNOX_SECURE_FOLDER = "com.samsung.knox.securefolder.";
    public static final String MAKE_PREVIEW_URI = "content://com.sec.android.app.launcher.grid_control/preview";
    public static final String METHOD_MAKE_PREVIEW = "make_preview";
    public static final int NO_SPACE = 0;
    public static final String POST_FIX_FRONT = "_front";
    public static final String POST_POSITION_PREFERENCES = "com.sec.android.app.launcher.prefs.PostPosition";
    public static final String RECENTS_SHARED_PREF_KEY = "com.honeyspace.recents.data.prefs";
    public static final String REQUEST_BACKUP_HOMESCREEN = "com.sec.android.intent.action.REQUEST_BACKUP_HOMELAYOUT";
    public static final String REQUEST_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER = "com.samsung.knox.securefolder.REQUEST_BACKUP_HOMESCREEN_LAYOUT";
    public static final String REQUEST_REBUILD_HOMESCREEN = "com.sec.android.intent.action.REQUEST_REBUILD_HOMELAYOUT";
    public static final String REQUEST_RESTORE_HOMESCREEN = "com.sec.android.intent.action.REQUEST_RESTORE_HOMELAYOUT";
    public static final String REQUEST_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER = "com.samsung.knox.securefolder.REQUEST_RESTORE_HOMESCREEN_LAYOUT";
    public static final String RESPONSE_BACKUP_HOMESCREEN = "com.sec.android.intent.action.RESPONSE_BACKUP_HOMELAYOUT";
    public static final String RESPONSE_BACKUP_HOMESCREEN_FOR_SECURE_FOLDER = "com.samsung.knox.securefolder.RESPONSE_BACKUP_HOMESCREEN_LAYOUT";
    public static final String RESPONSE_RESTORE_HOMESCREEN = "com.sec.android.intent.action.RESPONSE_RESTORE_HOMELAYOUT";
    public static final String RESPONSE_RESTORE_HOMESCREEN_FOR_SECURE_FOLDER = "com.samsung.knox.securefolder.RESPONSE_RESTORE_HOMESCREEN_LAYOUT";
    public static final String RESTORED_FROM_IOS = "restored_from_ios";
    public static final int RESTORED_SS_HOME_APPS_MODE = 3;
    public static final int RESTORED_SS_HOME_ONLY_MODE = 4;
    public static final int RESTORED_SUW_HOME_APPS_MODE = 1;
    public static final int RESTORED_SUW_HOME_ONLY_MODE = 2;
    public static final String RESTORE_FILE_EXTENSION = ".exml";
    public static final String RESTORE_STATE_PREFERENCE_KEY = "restore_state_pref_key";
    public static final String SCLOUD_DIR_PATH = "/BackupRestore";
    public static final String SCLOUD_RESTORE_PATH = "/restore";
    public static final String SCLOUD_SOURCE = "SCLOUD";
    private static final String SMARTSWITCH_KEEP_DUMMY_KEY = "EXTRA_KEEP_DUMMY_ITEM";
    private static final String SMARTSWITCH_RESTORE_COVER_TO_BAR = "RESTORE_TYPE_COVER";
    private static final String SMARTSWITCH_RESTORE_HIDDEN = "RESTORE_HIDDEN_VALUE";
    private static final String SMARTSWITCH_RESTORE_HOMEUP_KEY = "EXTRA_RESTORE_HOMEUP";
    private static final String SMARTSWITCH_RESTORE_SCREEN_KEY = "EXTRA_RESTORE_VALUE";
    public static final String SMART_SWITCH_BNR = "SmartSwitchBnr";
    public static final String SMART_SWITCH_RESTORE_START_KEY = "smart_switch_restore_start";
    public static final String START_SMART_SWITCH_RESTORE = "com.samsung.android.intent.action.SMART_SWITCH_RESTORE_START";
    public static final String TSS_PREFERENCES_KEY = "com.sec.android.app.launcher.prefs.TrueSingleSKU";
    private static List<String> appsGrid;
    private static List<String> homeGrid;
    private static boolean isFoldableToBarCoverRestore;
    private static boolean isRunning;
    private static List<String> keepDummyList;
    private static boolean needToRestoreHomeup;
    private static boolean needToSetHomeOnly;
    public static final BnrUtils INSTANCE = new BnrUtils();
    private static final String tag = "BnrUtils";
    private static boolean needToRestoreDefaultGrid = true;

    public enum Action {
        BACKUP,
        RESTORE,
        BNR_START,
        NO_ACTION
    }

    static {
        o oVar = o.f18313e;
        homeGrid = oVar;
        appsGrid = oVar;
    }

    private BnrUtils() {
    }

    private final boolean checkIfRestoreDeviceIsWider(List<? extends Point> list, int i6) {
        int i10 = findMaxSizeGrid(list)[0];
        LogTagBuildersKt.info(this, "current max grid: " + i10 + "  former max grid: " + i6);
        return i10 >= i6;
    }

    private final int[] findMaxSizeGrid(List<? extends Point> list) {
        int[] iArr = {0, 0};
        for (Point point : list) {
            try {
                int i6 = point.x;
                int i10 = point.y;
                int i11 = iArr[0];
                if (i11 < i6 || (i11 == i6 && iArr[1] < i10)) {
                    iArr[0] = i6;
                    iArr[1] = i10;
                }
            } catch (NumberFormatException e3) {
                LogTagBuildersKt.errorInfo(this, "findMaxSizeGrid, invalid parse." + e3);
            }
        }
        return iArr;
    }

    private final void initDummyList(Context context) {
        Set<String> stringSet = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getStringSet(KEEP_DUMMY_PREF_KEY, q.f18315e);
        keepDummyList = stringSet != null ? m.W0(stringSet) : o.f18313e;
    }

    private final boolean isSupportedGridSize(List<String> list, int i6, int i10) {
        Collection collectionS0;
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            List listA = new f("x").a(it.next());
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
            if (strArr.length == 2) {
                int i11 = Integer.parseInt(strArr[0]);
                int i12 = Integer.parseInt(strArr[1]);
                if (i11 == i6 && i12 == i10) {
                    return true;
                }
            }
        }
        return false;
    }

    private final void resetRestoreStateValues(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.remove(RESTORE_STATE_PREFERENCE_KEY);
        editorEdit.apply();
    }

    public final List<String> getAppsGrid() {
        return appsGrid;
    }

    public final List<String> getHomeGrid() {
        return homeGrid;
    }

    public final boolean getNeedToRestoreHomeup() {
        return needToRestoreHomeup;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final boolean isFirstRestore(Context context) {
        k.m(context, "context");
        return k.d(context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getString(RESTORE_STATE_PREFERENCE_KEY, ""), INTENT_EXTRA_FIRST_RESTORE);
    }

    public final boolean isFoldableToBarCoverRestore() {
        return isFoldableToBarCoverRestore;
    }

    public final boolean isNeededToRestoreHomeUpGrid(List<? extends Point> list, int i6, int i10, DisplayType displayType, boolean z2) {
        Collection collectionS0;
        k.m(list, "supportedGridList");
        k.m(displayType, "displayType");
        if (displayType != DisplayType.MAIN) {
            return false;
        }
        List<String> list2 = z2 ? homeGrid : appsGrid;
        ArrayList arrayList = new ArrayList();
        Iterator<String> it = list2.iterator();
        while (it.hasNext()) {
            List listA = new f("x").a(it.next());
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
            if (strArr.length == 2) {
                try {
                    arrayList.add(new Point(Integer.parseInt(strArr[0]), Integer.parseInt(strArr[1])));
                } catch (NumberFormatException unused) {
                }
            }
        }
        if (list2.isEmpty()) {
            return false;
        }
        boolean zIsSupportedGridSize = isSupportedGridSize(list2, i6, i10);
        boolean zCheckIfRestoreDeviceIsWider = checkIfRestoreDeviceIsWider(list, findMaxSizeGrid(arrayList)[0]);
        LogTagBuildersKt.info(this, "isBackupGridSupported: " + zIsSupportedGridSize + "  isRestoreToSameOrWiderDevice: " + zCheckIfRestoreDeviceIsWider);
        return !zIsSupportedGridSize && zCheckIfRestoreDeviceIsWider;
    }

    public final boolean isRunning() {
        return isRunning;
    }

    public final boolean isSecondRestore(Context context) {
        k.m(context, "context");
        return k.d(context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getString(RESTORE_STATE_PREFERENCE_KEY, ""), INTENT_EXTRA_SECOND_RESTORE);
    }

    public final boolean isSmartSwitchRestoring(Context context) {
        k.m(context, "context");
        return context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean(SMART_SWITCH_RESTORE_START_KEY, false);
    }

    public final boolean needKeepDummyItem(Context context, String str) {
        k.m(context, "context");
        if (str != null) {
            return INSTANCE.needKeepDummyItem(context, ComponentName.unflattenFromString(str));
        }
        return false;
    }

    public final boolean needToChangeSpace(boolean z2) {
        LogTagBuildersKt.info(this, "needToChangeSpace - currentHomeOnly : " + z2 + ", needToSetHomeOnly : " + needToSetHomeOnly);
        return z2 != needToSetHomeOnly;
    }

    public final boolean needToRestoreHidden(Context context) {
        k.m(context, "context");
        boolean z2 = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).getBoolean(SMARTSWITCH_RESTORE_HIDDEN, false);
        LogTagBuildersKt.info(this, "needToRestoreHidden : " + z2);
        return z2;
    }

    public final boolean needToSetDefaultGrid(DisplayType displayType) {
        k.m(displayType, "displayType");
        Rune.Companion companion = Rune.Companion;
        return ((companion.getSUPPORT_FOLDABLE_COVER_HOME() && displayType == DisplayType.MAIN) || companion.getSUPPORT_TABLET_TYPE()) && needToRestoreDefaultGrid;
    }

    public final void onCompleted() {
        isRunning = false;
        LogTagBuildersKt.info(this, "onCompleted");
    }

    public final void onPrepared() {
        isRunning = true;
        LogTagBuildersKt.info(this, "onPrepared");
    }

    public final void resetKeepDummyList(Context context) {
        k.m(context, "context");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.remove(KEEP_DUMMY_PREF_KEY);
        editorEdit.apply();
        keepDummyList = null;
    }

    public final void resetRestoreHidden(Context context) {
        k.m(context, "context");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.remove(SMARTSWITCH_RESTORE_HIDDEN);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "resetRestoreHidden");
    }

    public final void resetSmartSwitchStartKey(Context context) {
        k.m(context, "context");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.remove(SMART_SWITCH_RESTORE_START_KEY);
        editorEdit.apply();
    }

    public final void secondRestoreCompleted(Context context) {
        k.m(context, "context");
        isRunning = false;
        SharedPreferences sharedPreferences = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
        k.l(sharedPreferences, "context.getSharedPrefere…xt.MODE_PRIVATE\n        )");
        SharedPreferences.Editor editorEdit = sharedPreferences.edit();
        editorEdit.remove(RESTORE_STATE_PREFERENCE_KEY);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "onCompleted(2nd restore)");
    }

    public final void setAppsGrid(List<String> list) {
        k.m(list, "<set-?>");
        appsGrid = list;
    }

    public final void setFoldableToBarCoverRestore(boolean z2) {
        isFoldableToBarCoverRestore = z2;
    }

    public final void setHomeGrid(List<String> list) {
        k.m(list, "<set-?>");
        homeGrid = list;
    }

    public final void setKeepDummyList(Context context, Intent intent) {
        k.m(context, "context");
        k.m(intent, "intent");
        if (isFirstRestore(context)) {
            SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
            k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
            ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(SMARTSWITCH_KEEP_DUMMY_KEY);
            keepDummyList = stringArrayListExtra;
            editorEdit.putStringSet(KEEP_DUMMY_PREF_KEY, stringArrayListExtra != null ? m.a1(stringArrayListExtra) : q.f18315e);
            editorEdit.apply();
            LogTagBuildersKt.info(this, "setKeepDummyList : " + keepDummyList);
        }
    }

    public final void setNeedToRestoreHomeup(boolean z2) {
        needToRestoreHomeup = z2;
    }

    public final void setRestoreHidden(Context context) {
        k.m(context, "context");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.putBoolean(SMARTSWITCH_RESTORE_HIDDEN, true);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "setRestoreHidden");
    }

    public final void setRestoreHomeup(Intent intent) {
        k.m(intent, "intent");
        boolean booleanExtra = intent.getBooleanExtra(SMARTSWITCH_RESTORE_HOMEUP_KEY, false);
        needToRestoreHomeup = booleanExtra;
        LogTagBuildersKt.info(this, "setRestoreHomeup : " + booleanExtra);
    }

    public final void setRestoreState(Context context, Intent intent) {
        k.m(context, "context");
        k.m(intent, "intent");
        String stringExtra = intent.getStringExtra(INTENT_EXTRA_RESTORE_STATE_KEY);
        if (stringExtra == null) {
            resetRestoreStateValues(context);
            LogTagBuildersKt.info(this, "Restore state extra doesn't exist");
            return;
        }
        boolean zD = k.d(stringExtra, INTENT_EXTRA_FIRST_RESTORE);
        boolean zD2 = k.d(stringExtra, INTENT_EXTRA_SECOND_RESTORE);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.putString(RESTORE_STATE_PREFERENCE_KEY, stringExtra);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "Is SUW first restore : " + zD + "  is SUW second restore : " + zD2);
    }

    public final void setRestoreTargetScreen(Intent intent) {
        k.m(intent, "intent");
        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(SMARTSWITCH_RESTORE_SCREEN_KEY);
        if (stringArrayListExtra == null || stringArrayListExtra.isEmpty()) {
            return;
        }
        isFoldableToBarCoverRestore = k.d(stringArrayListExtra.get(0), SMARTSWITCH_RESTORE_COVER_TO_BAR);
    }

    public final void setRestoredDefaultGrid(boolean z2) {
        needToRestoreDefaultGrid = z2;
    }

    public final void setRestoredSpace(boolean z2) {
        needToSetHomeOnly = z2;
    }

    public final void setSmartSwitchStartKey(Context context) {
        k.m(context, "context");
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit();
        k.l(editorEdit, "context.getSharedPrefere…text.MODE_PRIVATE).edit()");
        editorEdit.putBoolean(SMART_SWITCH_RESTORE_START_KEY, true);
        editorEdit.apply();
    }

    public final boolean needKeepDummyItem(Context context, ComponentName componentName) {
        String packageName;
        k.m(context, "context");
        if (componentName == null || (packageName = componentName.getPackageName()) == null) {
            return false;
        }
        if (keepDummyList == null) {
            initDummyList(context);
        }
        List<String> list = keepDummyList;
        if (list != null) {
            return list.contains(packageName);
        }
        return false;
    }

    public static final class BnrResult {
        private int errorCode;
        private long fileLength;
        private boolean isSecondRestore;
        private int result;

        public BnrResult(int i6, int i10, long j10, boolean z2) {
            this.result = i6;
            this.errorCode = i10;
            this.fileLength = j10;
            this.isSecondRestore = z2;
        }

        public final int getErrorCode() {
            return this.errorCode;
        }

        public final long getFileLength() {
            return this.fileLength;
        }

        public final int getResult() {
            return this.result;
        }

        public final boolean isSecondRestore() {
            return this.isSecondRestore;
        }

        public final void setErrorCode(int i6) {
            this.errorCode = i6;
        }

        public final void setFileLength(long j10) {
            this.fileLength = j10;
        }

        public final void setResult(int i6) {
            this.result = i6;
        }

        public final void setSecondRestore(boolean z2) {
            this.isSecondRestore = z2;
        }

        public /* synthetic */ BnrResult(int i6, int i10, long j10, boolean z2, int i11, kotlin.jvm.internal.f fVar) {
            this(i6, i10, j10, (i11 & 8) != 0 ? false : z2);
        }
    }
}
