package com.honeyspace.common.postposition;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SemSystemProperties;
import android.support.v4.media.e;
import android.text.TextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.parser.a;
import dn.n;
import gi.k;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.ListIterator;
import java.util.Map;
import kotlin.jvm.internal.f;
import nm.m;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class PostPositionSharedPref implements LogTag {
    public static final Companion Companion = new Companion(null);
    private static final int DISABLED = -1;
    private static final String PERSIST_SYS_OMC_ETC_PATH = "persist.sys.omc_etcpath";
    private static final String PERSIST_SYS_OMC_PATH = "persist.sys.omc_path";
    private static final String PERSIST_SYS_OMS_SUPPORT = "persist.sys.omc_support";
    public static final String PREFERENCES = "com.sec.android.app.launcher.prefs.PostPosition";
    private static final String PREFS_APPS = "Apps_";
    public static final String PREFS_FOLDER_ID = "FolderId";
    private static final String PREFS_FOLDER_NAME = "FolderName";
    public static final String PREFS_FOLDER_READY_ID = "FolderReadyId";
    private static final String PREFS_FRONT = "_1";
    private static final String PREFS_HOME = "Home_";
    private static final String PREFS_MAIN = "_0";
    private static final String PREFS_OMC_PATH = "OMC_PATH";
    private static final String PREFS_POST_POSITION_ENABLED = "PostPositionEnabled";
    public static final String PREFS_PRELOADED_FOLDER_ID = "PreloadedFolderId";
    private static final String PREFS_PRELOADED_FOLDER_NAME = "PreloadedFolderName";
    public static final int REMOVED = 99999;
    private String container;
    private final SharedPreferences prefs;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public PostPositionSharedPref(Context context) {
        k.m(context, "context");
        this.tag = "PostPositionSharedPref";
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs.PostPosition", 0);
        k.l(sharedPreferences, "context.getSharedPrefere…ontext.MODE_PRIVATE\n    )");
        this.prefs = sharedPreferences;
        addScreenTypeToSharedPreference();
    }

    private final void addScreenTypeToSharedPreference() {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        Map<String, ?> all = this.prefs.getAll();
        for (String str : all.keySet()) {
            k.l(str, "key");
            if (n.j0(str, PREFS_FOLDER_READY_ID, false) || n.j0(str, PREFS_PRELOADED_FOLDER_ID, false) || n.j0(str, PREFS_FOLDER_ID, false)) {
                int intValue = getIntValue(all, str);
                editorEdit.remove(str);
                editorEdit.putInt(str.concat(PREFS_MAIN), intValue);
                LogTagBuildersKt.warn(this, "addScreenTypeToSharedPreference() key: " + str + " _0, value: " + intValue);
            }
            if (n.j0(str, PREFS_FOLDER_NAME, false)) {
                String string = this.prefs.getString(str, null);
                editorEdit.remove(str);
                editorEdit.putString(str.concat(PREFS_MAIN), string);
                LogTagBuildersKt.warn(this, "addScreenTypeToSharedPreference() key: " + str + " _0, value: " + string);
            }
        }
        editorEdit.apply();
    }

    private final String getContainerKey(String str, String str2, int i6) {
        String str3 = this.container;
        if (str3 == null) {
            k.Z("container");
            throw null;
        }
        String strJ = a.j(k.d(str3, HoneyType.WORKSPACE.getType()) ? PREFS_HOME : PREFS_APPS, str2);
        if (str == null || str.length() == 0) {
            return strJ + "_" + i6;
        }
        return str + "_" + strJ + "_" + i6;
    }

    private final String getFolderKey(String str, boolean z2, int i6) {
        return getContainerKey(str, z2 ? PREFS_FOLDER_READY_ID : PREFS_FOLDER_ID, i6);
    }

    private final int getIntValue(Map<String, ?> map, String str) {
        if (map.get(str) instanceof Long) {
            Long l10 = (Long) map.get(str);
            if (l10 != null) {
                return (int) l10.longValue();
            }
            return -1;
        }
        Integer num = (Integer) map.get(str);
        if (num != null) {
            return num.intValue();
        }
        return -1;
    }

    public final void clearAll() {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.clear();
        editorEdit.apply();
    }

    public final void clearRemovedFolderInfo() {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        Map<String, ?> all = this.prefs.getAll();
        k.l(all, "prefs.all");
        for (Map.Entry<String, ?> entry : all.entrySet()) {
            String key = entry.getKey();
            Object value = entry.getValue();
            k.l(key, "key");
            if (n.j0(key, "FolderId_0", false) || n.j0(key, "FolderId_1", false)) {
                if (k.d(value, Integer.valueOf(REMOVED))) {
                    editorEdit.remove(key);
                    editorEdit.apply();
                }
            }
        }
    }

    public final String getContainer() {
        String str = this.container;
        if (str != null) {
            return str;
        }
        k.Z("container");
        throw null;
    }

    public final int getFolderId(String str, boolean z2, int i6) {
        Map<String, ?> all = this.prefs.getAll();
        k.l(all, "prefs.all");
        return getIntValue(all, getFolderKey(str, z2, i6));
    }

    public final Map<Integer, String> getFolderIdList(int i6) {
        HashMap map = new HashMap();
        Map<String, ?> all = this.prefs.getAll();
        for (String str : all.keySet()) {
            k.l(str, "key");
            if (n.j0(str, getContainerKey(null, PREFS_FOLDER_ID, i6), false) || n.j0(str, getContainerKey(null, PREFS_PRELOADED_FOLDER_ID, i6), false) || n.j0(str, getContainerKey(null, PREFS_FOLDER_READY_ID, i6), false)) {
                map.put(Integer.valueOf(getIntValue(all, str)), str);
            }
        }
        return map;
    }

    public final String getFolderName(int i6, int i10) {
        return this.prefs.getString(getContainerKey(String.valueOf(i6), PREFS_FOLDER_NAME, i10), null);
    }

    public final String getFolderNameById(int i6, int i10) {
        Collection collectionS0;
        Map<String, ?> all = this.prefs.getAll();
        for (String str : all.keySet()) {
            k.l(str, "key");
            if (n.j0(str, getContainerKey(null, PREFS_FOLDER_ID, i10), false) || n.j0(str, getContainerKey(null, PREFS_PRELOADED_FOLDER_ID, i10), false)) {
                if (k.d(all.get(str), Integer.valueOf(i6))) {
                    List listA = new dn.f("_").a(str);
                    if (listA.isEmpty()) {
                        collectionS0 = o.f18313e;
                    } else {
                        ListIterator listIterator = listA.listIterator(listA.size());
                        while (listIterator.hasPrevious()) {
                            if (!(((String) listIterator.previous()).length() == 0)) {
                                collectionS0 = m.S0(listA, listIterator.nextIndex() + 1);
                            }
                        }
                        collectionS0 = o.f18313e;
                    }
                    return ((String[]) collectionS0.toArray(new String[0]))[0];
                }
            }
        }
        return null;
    }

    public final String getOMCPath() {
        String string = this.prefs.getString(PREFS_OMC_PATH, "");
        if (!TextUtils.isEmpty(string)) {
            return string;
        }
        String omcPath = getOmcPath();
        putOMCPath(omcPath);
        return omcPath;
    }

    public final String getOmcPath() {
        String str = SemSystemProperties.get("persist.sys.omc_support");
        k.l(str, "get(PERSIST_SYS_OMS_SUPPORT)");
        String str2 = SemSystemProperties.get("persist.sys.omc_path");
        k.l(str2, "get(PERSIST_SYS_OMC_PATH)");
        if (!k.d(ParserConstants.VALUE_TRUE, str)) {
            return str2;
        }
        if (str2.length() == 0) {
            LogTagBuildersKt.info(this, "path is null new omc path");
            String str3 = SemSystemProperties.get("persist.sys.omc_etcpath");
            k.l(str3, "get(PERSIST_SYS_OMC_ETC_PATH)");
            return str3;
        }
        if (new File(a.j(str2, "/default_application_order.xml")).exists()) {
            LogTagBuildersKt.info(this, "xml exist");
            return str2;
        }
        LogTagBuildersKt.info(this, "xml don't exist :  new omc path");
        String str4 = SemSystemProperties.get("persist.sys.omc_etcpath");
        k.l(str4, "get(PERSIST_SYS_OMC_ETC_PATH)");
        return str4;
    }

    public final int getPreloadedFolderId(String str, int i6) {
        Map<String, ?> all = this.prefs.getAll();
        k.l(all, "prefs.all");
        return getIntValue(all, getContainerKey(str, PREFS_PRELOADED_FOLDER_ID, i6));
    }

    public final String getPreloadedFolderName(int i6, int i10) {
        return this.prefs.getString(getContainerKey(String.valueOf(i6), PREFS_PRELOADED_FOLDER_NAME, i10), null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int isEnabled() {
        Map<String, ?> all = this.prefs.getAll();
        k.l(all, "prefs.all");
        return getIntValue(all, PREFS_POST_POSITION_ENABLED);
    }

    public final void putOMCPath(String str) {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.putString(PREFS_OMC_PATH, str);
        editorEdit.apply();
    }

    public final void removeFolderId(String str, boolean z2, int i6) {
        k.m(str, "folderName");
        String folderKey = getFolderKey(str, z2, i6);
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.remove(folderKey);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "removeFolderId : " + folderKey);
    }

    public final void removeItemsInfo(ArrayList<Integer> arrayList) {
        k.m(arrayList, "ids");
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        Map<String, ?> all = this.prefs.getAll();
        k.l(all, "prefs.all");
        for (Map.Entry<String, ?> entry : all.entrySet()) {
            String key = entry.getKey();
            Object value = entry.getValue();
            k.l(key, "key");
            if (n.j0(key, "FolderReadyId_0", false) || n.j0(key, "FolderReadyId_1", false) || n.j0(key, "PreloadedFolderId_0", false) || n.j0(key, "PreloadedFolderId_1", false) || n.j0(key, "FolderId_0", false) || n.j0(key, "FolderId_1", false)) {
                String str = this.container;
                if (str == null) {
                    k.Z("container");
                    throw null;
                }
                if (n.h0(key, k.d(str, HoneyType.WORKSPACE.getType()) ? PREFS_HOME : PREFS_APPS, false) && m.D0(arrayList, value)) {
                    editorEdit.remove(key);
                    editorEdit.apply();
                }
            }
        }
    }

    public final void removePreloadedFolderId(String str, int i6) {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        String containerKey = getContainerKey(str, PREFS_PRELOADED_FOLDER_ID, i6);
        editorEdit.remove(containerKey);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "removePreloadedFolderId : " + containerKey);
    }

    public final void removeValue(String str) {
        k.m(str, "value");
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.remove(str);
        editorEdit.apply();
        LogTagBuildersKt.info(this, "removeValue : ".concat(str));
    }

    public final void setContainer(String str) {
        k.m(str, "container");
        this.container = str;
    }

    public final void setEnabled(boolean z2) {
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.putInt(PREFS_POST_POSITION_ENABLED, z2 ? 1 : 0);
        editorEdit.apply();
    }

    public final void writeFolderId(String str, int i6, boolean z2, int i10) {
        k.m(str, "folderName");
        String folderKey = getFolderKey(str, z2, i10);
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.putInt(folderKey, i6);
        editorEdit.apply();
        if (!z2 && i6 != 99999) {
            editorEdit.putString(getContainerKey(String.valueOf(i6), PREFS_FOLDER_NAME, i10), str);
            editorEdit.apply();
        }
        StringBuilder sbU = e.u("writeFolderId : ", str, ", ", i6, ", ");
        sbU.append(i10);
        LogTagBuildersKt.info(this, sbU.toString());
    }

    public final void writePreloadedFolderId(String str, int i6, int i10) {
        k.m(str, "folderName");
        SharedPreferences.Editor editorEdit = this.prefs.edit();
        editorEdit.putInt(getContainerKey(str, PREFS_PRELOADED_FOLDER_ID, i10), i6);
        if (i6 != 99999) {
            editorEdit.putString(getContainerKey(String.valueOf(i6), PREFS_PRELOADED_FOLDER_NAME, i10), str);
        }
        editorEdit.apply();
        String str2 = this.container;
        if (str2 == null) {
            k.Z("container");
            throw null;
        }
        StringBuilder sbM = i4.e.m("writePreloadedFolderId : ", str2, ", ", str, ", ");
        sbM.append(i6);
        sbM.append(", ");
        sbM.append(i10);
        LogTagBuildersKt.info(this, sbM.toString());
    }
}
