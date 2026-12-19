package com.honeyspace.core.repository;

import android.appwidget.AppWidgetHost;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.ShortcutInfo;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.UserHandle;
import android.os.UserManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.data.db.SpaceListDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class j implements DataSanitizer, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f5974e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f5975h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineDispatcher f5976i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final s2 f5977j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyDataSource f5978k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final DeviceStatusSource f5979l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final HoneySpaceInfo f5980m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SpaceListDB f5981n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ShortcutDataSource f5982o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f5983p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final List f5984q;

    @Inject
    public j(@ApplicationContext Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, s2 s2Var, HoneyDataSource honeyDataSource, DeviceStatusSource deviceStatusSource, HoneySpaceInfo honeySpaceInfo, SpaceListDB spaceListDB, ShortcutDataSource shortcutDataSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(coroutineDispatcher, "ioDisPatcher");
        gi.k.m(s2Var, "spaceDataValidator");
        gi.k.m(honeyDataSource, "honeyData");
        gi.k.m(deviceStatusSource, "deviceStatus");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        gi.k.m(spaceListDB, "spaceListDB");
        gi.k.m(shortcutDataSource, "shortcutDataSource");
        this.f5974e = context;
        this.f5975h = coroutineScope;
        this.f5976i = coroutineDispatcher;
        this.f5977j = s2Var;
        this.f5978k = honeyDataSource;
        this.f5979l = deviceStatusSource;
        this.f5980m = honeySpaceInfo;
        this.f5981n = spaceListDB;
        this.f5982o = shortcutDataSource;
        this.f5983p = "DataSanitizer";
        this.f5984q = uh.a.P("favorites", "favorites_homeApps", "favorites_homeOnly", "favorites_easy", "favorites_homeApps_full_sync_backup", "favorites_homeOnly_full_sync_backup", "favorites_easy_full_sync_backup");
    }

    public static final SpaceDB c(j jVar, String str) {
        return (SpaceDB) k9.c.r(jVar.f5974e, SpaceDB.class, com.honeyspace.ui.common.parser.a.j(str, ".db")).a();
    }

    /* JADX WARN: Bottom block not found for handler: all -> 0x0076 */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void g(j jVar, int i6, Map map) {
        SQLiteDatabase sQLiteDatabaseL = jVar.l("launcher.db");
        if (sQLiteDatabaseL != null) {
            for (String str : jVar.f5984q) {
                if (m(sQLiteDatabaseL, str)) {
                    Cursor cursorRawQuery = sQLiteDatabaseL.rawQuery("SELECT intent FROM " + str + " WHERE itemType = ? AND profileId = ?", new String[]{SALogging.Constants.Detail.ITEM_CLICK_APP_FOLDER, String.valueOf(i6)});
                    if (cursorRawQuery != null) {
                        while (cursorRawQuery.moveToNext()) {
                            try {
                                int columnIndex = cursorRawQuery.getColumnIndex("intent");
                                String string = cursorRawQuery.isNull(columnIndex) ? null : cursorRawQuery.getString(columnIndex);
                                if (string != null) {
                                    n(string, map);
                                }
                            } catch (Throwable th2) {
                                try {
                                    throw th2;
                                } catch (Throwable th3) {
                                    k9.c.l(cursorRawQuery, th2);
                                    throw th3;
                                }
                            }
                        }
                        k9.c.l(cursorRawQuery, null);
                    } else {
                        continue;
                    }
                }
            }
            k9.c.l(sQLiteDatabaseL, null);
        }
    }

    public static final void h(j jVar, List list) {
        Cursor cursorRawQuery;
        SQLiteDatabase sQLiteDatabaseL = jVar.l("launcher.db");
        if (sQLiteDatabaseL != null) {
            try {
                for (String str : jVar.f5984q) {
                    if (m(sQLiteDatabaseL, str)) {
                        Cursor cursorRawQuery2 = sQLiteDatabaseL.rawQuery("SELECT appWidgetId FROM " + str + " WHERE itemType = ?", new String[]{"4"});
                        if (cursorRawQuery2 != null) {
                            while (cursorRawQuery2.moveToNext()) {
                                try {
                                    int columnIndex = cursorRawQuery2.getColumnIndex("appWidgetId");
                                    Integer numValueOf = cursorRawQuery2.isNull(columnIndex) ? null : Integer.valueOf(cursorRawQuery2.getInt(columnIndex));
                                    if (numValueOf != null) {
                                        list.add(Integer.valueOf(numValueOf.intValue()));
                                    }
                                } catch (Throwable th2) {
                                    try {
                                        throw th2;
                                    } catch (Throwable th3) {
                                        k9.c.l(cursorRawQuery2, th2);
                                        throw th3;
                                    }
                                }
                            }
                            k9.c.l(cursorRawQuery2, null);
                        } else {
                            continue;
                        }
                    }
                }
                k9.c.l(sQLiteDatabaseL, null);
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    k9.c.l(sQLiteDatabaseL, th4);
                    throw th5;
                }
            }
        }
        SQLiteDatabase sQLiteDatabaseL2 = jVar.l("stacked_widget.db");
        if (sQLiteDatabaseL2 != null) {
            try {
                if (m(sQLiteDatabaseL2, "stackedwidgetlist") && (cursorRawQuery = sQLiteDatabaseL2.rawQuery("SELECT appWidgetId FROM stackedwidgetlist", null)) != null) {
                    while (cursorRawQuery.moveToNext()) {
                        try {
                            int columnIndex2 = cursorRawQuery.getColumnIndex("appWidgetId");
                            Integer numValueOf2 = cursorRawQuery.isNull(columnIndex2) ? null : Integer.valueOf(cursorRawQuery.getInt(columnIndex2));
                            if (numValueOf2 != null) {
                                list.add(Integer.valueOf(numValueOf2.intValue()));
                            }
                        } catch (Throwable th6) {
                            try {
                                throw th6;
                            } catch (Throwable th7) {
                                k9.c.l(cursorRawQuery, th6);
                                throw th7;
                            }
                        }
                    }
                    k9.c.l(cursorRawQuery, null);
                }
                k9.c.l(sQLiteDatabaseL2, null);
            } catch (Throwable th8) {
                try {
                    throw th8;
                } catch (Throwable th9) {
                    k9.c.l(sQLiteDatabaseL2, th8);
                    throw th9;
                }
            }
        }
    }

    public static boolean m(SQLiteDatabase sQLiteDatabase, String str) {
        Cursor cursorQuery = sQLiteDatabase.query(true, "sqlite_master", new String[]{"tbl_name"}, "tbl_name = ?", new String[]{str}, null, null, null, null, null);
        try {
            boolean z2 = cursorQuery.getCount() > 0;
            k9.c.l(cursorQuery, null);
            return z2;
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                k9.c.l(cursorQuery, th2);
                throw th3;
            }
        }
    }

    public static void n(String str, Map map) {
        String stringExtra;
        try {
            Intent uri = Intent.parseUri(str, 0);
            String str2 = uri.getPackage();
            if (str2 == null || (stringExtra = uri.getStringExtra("shortcut_id")) == null) {
                return;
            }
            List list = (List) map.get(str2);
            ArrayList arrayListX0 = list != null ? nm.m.X0(list) : new ArrayList();
            arrayListX0.add(stringExtra);
            map.put(str2, nm.m.E0(arrayListX0));
        } catch (URISyntaxException unused) {
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5983p;
    }

    public final void i(List list, ArrayList arrayList) {
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            ItemGroupData itemGroupData = (ItemGroupData) it.next();
            ArrayList arrayList2 = new ArrayList();
            for (Object obj : list) {
                if (((ItemGroupData) obj).getContainerId() == itemGroupData.getId()) {
                    arrayList2.add(obj);
                }
            }
            for (ItemGroupData itemGroupData2 : nm.m.E0(arrayList2)) {
                if (itemGroupData2.getDisplayType() != itemGroupData.getDisplayType()) {
                    this.f5978k.deleteItemGroup(itemGroupData2, "wrong display type");
                }
            }
        }
    }

    public final void j(int i6, ArrayList arrayList) {
        ContainerType containerType = ContainerType.ITEM_GROUP;
        HoneyDataSource honeyDataSource = this.f5978k;
        List<ItemData> honeyData = honeyDataSource.getHoneyData(containerType, i6);
        arrayList.removeAll(honeyData);
        ArrayList arrayList2 = new ArrayList();
        Iterator<T> it = honeyData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemData) next).getType() == ItemType.FOLDER) {
                arrayList2.add(next);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            arrayList.removeAll(honeyDataSource.getHoneyData(ContainerType.FOLDER, ((ItemData) it2.next()).getId()));
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : honeyData) {
            if (((ItemData) obj).getType() == ItemType.STACKED_WIDGET) {
                arrayList3.add(obj);
            }
        }
        Iterator it3 = arrayList3.iterator();
        while (it3.hasNext()) {
            arrayList.removeAll(honeyDataSource.getHoneyData(ContainerType.STACK_WIDGET, ((ItemData) it3.next()).getId()));
        }
    }

    public final int k(String str, DisplayType displayType) {
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(this.f5978k.getHoneyGroupData(str, displayType));
        if (itemGroupData != null) {
            return itemGroupData.getId();
        }
        return -1;
    }

    public final SQLiteDatabase l(String str) {
        Context context = this.f5974e;
        if (context.getDatabasePath(str).exists()) {
            return SQLiteDatabase.openDatabase(context.getDatabasePath(str).getPath(), null, 1);
        }
        return null;
    }

    public final void o(String str, List list) {
        String strM0 = nm.m.M0(list, ParserConstants.NEW_LINE, null, null, null, 62);
        Context context = this.f5974e;
        CoroutineScope coroutineScope = this.f5975h;
        String strConcat = str.concat(strM0);
        gi.k.l(strConcat, "stringBuilder.toString()");
        LogTagBuildersKt.infoToFile$default(this, context, coroutineScope, strConcat, null, 8, null);
    }

    public final void p(int i6, DisplayType displayType, List list) {
        Object next;
        ItemGroupData itemGroupData;
        Iterator it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            } else {
                next = it.next();
                itemGroupData = (ItemGroupData) next;
            }
        } while (!(gi.k.d(itemGroupData.getType(), HoneyType.WORKSPACE.getType()) && itemGroupData.getDisplayType() == displayType && itemGroupData.getContainerId() == i6));
        ItemGroupData itemGroupData2 = (ItemGroupData) next;
        if (itemGroupData2 == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            ItemGroupData itemGroupData3 = (ItemGroupData) obj;
            if (gi.k.d(itemGroupData3.getType(), HoneyType.PAGE.getType()) && itemGroupData3.getDisplayType() == displayType && itemGroupData3.getContainerId() == itemGroupData2.getId()) {
                arrayList.add(obj);
            }
        }
        List<ItemGroupData> listR0 = nm.m.R0(arrayList, new k0.i(8));
        Iterator it2 = listR0.iterator();
        boolean z2 = false;
        int i10 = 0;
        while (it2.hasNext()) {
            if (((ItemGroupData) it2.next()).getRank() != i10) {
                z2 = true;
            } else {
                i10++;
            }
        }
        if (z2) {
            o("workspace page need reorder\n", listR0);
            int i11 = 0;
            for (ItemGroupData itemGroupData4 : listR0) {
                if (itemGroupData4.getRank() >= 0) {
                    itemGroupData4.setRank(i11);
                    i11++;
                }
            }
            ArrayList arrayList2 = new ArrayList();
            for (Object obj2 : listR0) {
                if (((ItemGroupData) obj2).getRank() < 0) {
                    arrayList2.add(obj2);
                }
            }
            Iterator it3 = arrayList2.iterator();
            while (it3.hasNext()) {
                ((ItemGroupData) it3.next()).setRank(i11);
                i11++;
            }
            o("after reorder\n", listR0);
            Iterator it4 = listR0.iterator();
            while (it4.hasNext()) {
                this.f5978k.updateItemGroup((ItemGroupData) it4.next());
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:153:0x017e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:184:0x016a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:63:0x016c A[LOOP:13: B:38:0x00cb->B:63:0x016c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:70:0x018d A[LOOP:2: B:68:0x0187->B:70:0x018d, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:72:0x01ae A[LOOP:0: B:8:0x002b->B:72:0x01ae, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:85:0x0214  */
    @Override // com.honeyspace.sdk.database.DataSanitizer
    public final void sanitize() {
        boolean z2;
        Object next;
        Object next2;
        boolean z3;
        Object next3;
        Map map;
        boolean z9;
        Iterator it;
        Object next4;
        boolean z10;
        StringBuilder sb2;
        Iterator<T> it2;
        HoneySpaceInfo honeySpaceInfo = this.f5980m;
        if (honeySpaceInfo.isDexSpace()) {
            return;
        }
        HoneyDataSource honeyDataSource = this.f5978k;
        if (!honeyDataSource.getAllHoneyGroupData().isEmpty()) {
            s2 s2Var = this.f5977j;
            HoneyDataSource honeyDataSource2 = s2Var.f6126e;
            List<ItemGroupData> allHoneyGroupData = honeyDataSource2.getAllHoneyGroupData();
            Map map2 = s2Var.f6130k;
            Iterator it3 = map2.keySet().iterator();
            while (true) {
                if (!it3.hasNext()) {
                    Iterator<T> it4 = allHoneyGroupData.iterator();
                    do {
                        if (!it4.hasNext()) {
                            next2 = null;
                            break;
                        }
                        next2 = it4.next();
                    } while (!gi.k.d(((ItemGroupData) next2).getType(), HoneyType.FINDER.getType()));
                    if (next2 == null) {
                        s2Var.a("finder is not exist. add finer screen");
                        honeyDataSource2.insertItemGroup(new ItemGroupData(honeyDataSource2.getNewHoneyGroupId(), HoneyType.FINDER.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32760, null));
                    }
                    z3 = false;
                    break;
                }
                String str = (String) it3.next();
                Iterator<T> it5 = allHoneyGroupData.iterator();
                do {
                    if (!it5.hasNext()) {
                        next3 = null;
                        break;
                    }
                    next3 = it5.next();
                } while (!gi.k.d(((ItemGroupData) next3).getType(), str));
                ItemGroupData itemGroupData = (ItemGroupData) next3;
                if (itemGroupData == null) {
                    s2Var.a(str + " is not exist in DB");
                    map = map2;
                } else {
                    Iterator it6 = s2Var.f6131l.iterator();
                    while (true) {
                        if (!it6.hasNext()) {
                            map = map2;
                            z9 = false;
                            break;
                        }
                        DisplayType displayType = (DisplayType) it6.next();
                        Iterator it7 = honeyDataSource2.getHoneyGroupData(itemGroupData.getId(), displayType).iterator();
                        while (it7.hasNext()) {
                            ItemGroupData itemGroupData2 = (ItemGroupData) it7.next();
                            List list = (List) map2.get(str);
                            Iterator it8 = it7;
                            if ((list == null || list.contains(itemGroupData2.getType())) ? false : true) {
                                honeyDataSource2.deleteItemGroup(itemGroupData2, "incorrect container type");
                            }
                            it7 = it8;
                        }
                        List list2 = (List) map2.get(str);
                        if (list2 != null) {
                            Iterator it9 = list2.iterator();
                            while (true) {
                                if (it9.hasNext()) {
                                    String str2 = (String) it9.next();
                                    int id2 = itemGroupData.getId();
                                    Iterator<T> it10 = allHoneyGroupData.iterator();
                                    while (true) {
                                        if (!it10.hasNext()) {
                                            it = it9;
                                            next4 = null;
                                            break;
                                        }
                                        next4 = it10.next();
                                        ItemGroupData itemGroupData3 = (ItemGroupData) next4;
                                        it = it9;
                                        if (gi.k.d(itemGroupData3.getType(), str2) && itemGroupData3.getDisplayType() == displayType) {
                                            break;
                                        } else {
                                            it9 = it;
                                        }
                                    }
                                    ItemGroupData itemGroupData4 = (ItemGroupData) next4;
                                    map = map2;
                                    String str3 = str2 + "(" + displayType + ")";
                                    if (itemGroupData4 == null) {
                                        s2Var.a(str3 + " is not exist in DB");
                                    } else {
                                        if (id2 != itemGroupData4.getContainerId()) {
                                            s2Var.a(str3 + " is not connected to screen(" + id2 + ") : " + itemGroupData4);
                                        } else {
                                            z10 = false;
                                        }
                                        if (z10) {
                                            map2 = map;
                                            it9 = it;
                                        }
                                    }
                                    z10 = true;
                                    if (z10) {
                                        map2 = map;
                                        it9 = it;
                                    }
                                } else {
                                    continue;
                                }
                            }
                        }
                        map2 = map2;
                    }
                    if (z9) {
                        sb2 = new StringBuilder();
                        it2 = allHoneyGroupData.iterator();
                        while (it2.hasNext()) {
                            sb2.append(((ItemGroupData) it2.next()).toString());
                            sb2.append(ParserConstants.NEW_LINE);
                        }
                        String string = sb2.toString();
                        gi.k.l(string, "stringBuilder.toString()");
                        s2Var.a(string);
                        z3 = true;
                        break;
                    }
                    map2 = map;
                }
                z9 = true;
                if (z9) {
                    sb2 = new StringBuilder();
                    it2 = allHoneyGroupData.iterator();
                    while (it2.hasNext()) {
                        sb2.append(((ItemGroupData) it2.next()).toString());
                        sb2.append(ParserConstants.NEW_LINE);
                    }
                    String string2 = sb2.toString();
                    gi.k.l(string2, "stringBuilder.toString()");
                    s2Var.a(string2);
                    z3 = true;
                    break;
                }
                map2 = map;
            }
            if (z3) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (z2) {
            LogTagBuildersKt.warn(this, "[RESET DATA]");
            honeyDataSource.clearAll("resetIfItemGroupNotValid");
        }
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            List<ItemGroupData> allHoneyGroupData2 = honeyDataSource.getAllHoneyGroupData();
            if (!allHoneyGroupData2.isEmpty()) {
                ArrayList arrayList = new ArrayList();
                for (Object obj : allHoneyGroupData2) {
                    if (gi.k.d(((ItemGroupData) obj).getType(), HoneyType.APPLIST.getType())) {
                        arrayList.add(obj);
                    }
                }
                i(allHoneyGroupData2, arrayList);
                ArrayList arrayList2 = new ArrayList();
                for (Object obj2 : allHoneyGroupData2) {
                    if (gi.k.d(((ItemGroupData) obj2).getType(), HoneyType.WORKSPACE.getType())) {
                        arrayList2.add(obj2);
                    }
                }
                i(allHoneyGroupData2, arrayList2);
            }
        }
        List<ItemGroupData> allHoneyGroupData3 = honeyDataSource.getAllHoneyGroupData();
        if (!allHoneyGroupData3.isEmpty()) {
            Iterator<T> it11 = allHoneyGroupData3.iterator();
            do {
                if (!it11.hasNext()) {
                    next = null;
                    break;
                }
                next = it11.next();
            } while (!gi.k.d(((ItemGroupData) next).getType(), HoneyType.HOME_SCREEN.getType()));
            ItemGroupData itemGroupData5 = (ItemGroupData) next;
            if (itemGroupData5 != null) {
                p(itemGroupData5.getId(), DisplayType.MAIN, allHoneyGroupData3);
                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    p(itemGroupData5.getId(), DisplayType.COVER, allHoneyGroupData3);
                }
            }
        }
        List<ItemData> allHoneyData = honeyDataSource.getAllHoneyData();
        ArrayList arrayList3 = new ArrayList();
        for (Object obj3 : allHoneyData) {
            if (((ItemData) obj3).getHidden() == HiddenType.UNHIDDEN) {
                arrayList3.add(obj3);
            }
        }
        ArrayList<ItemData> arrayListX0 = nm.m.X0(arrayList3);
        for (DisplayType displayType2 : this.f5979l.getSupportDisplayList()) {
            Iterator<T> it12 = honeyDataSource.getHoneyGroupData(k(HoneyType.WORKSPACE.getType(), displayType2), displayType2).iterator();
            while (it12.hasNext()) {
                j(((ItemGroupData) it12.next()).getId(), arrayListX0);
            }
            j(k(HoneyType.HOTSEAT.getType(), displayType2), arrayListX0);
            if (!honeySpaceInfo.isHomeOnlySpace()) {
                Iterator<T> it13 = honeyDataSource.getHoneyGroupData(k(HoneyType.APPLIST.getType(), displayType2), displayType2).iterator();
                while (it13.hasNext()) {
                    j(((ItemGroupData) it13.next()).getId(), arrayListX0);
                }
            }
        }
        for (ItemData itemData : arrayListX0) {
            LogTagBuildersKt.info(this, "item remove - " + itemData);
            honeyDataSource.deleteItem(itemData, "deleteWrongContainerItems");
        }
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            DataSanitizer.DefaultImpls.updateWrongContainerItemsForFold$default(this, false, 1, null);
        }
    }

    @Override // com.honeyspace.sdk.database.DataSanitizer
    public final void sanitizeAppWidget(AppWidgetHost appWidgetHost) {
        gi.k.m(appWidgetHost, "host");
        BuildersKt__Builders_commonKt.launch$default(this.f5975h, null, null, new g(appWidgetHost, this, null), 3, null);
    }

    @Override // com.honeyspace.sdk.database.DataSanitizer
    public final void sanitizeDeepShortcut() {
        BuildersKt__Builders_commonKt.launch$default(this.f5975h, null, null, new h(this, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    @Override // com.honeyspace.sdk.database.DataSanitizer
    public final Object updateDeepShortcutPinnedState(UserHandle userHandle, Continuation continuation) {
        i iVar;
        LauncherApps launcherApps;
        LinkedHashMap linkedHashMapB0;
        Object objWithContext;
        List<String> list;
        j jVar = this;
        UserHandle userHandle2 = userHandle;
        if (continuation instanceof i) {
            iVar = (i) continuation;
            int i6 = iVar.f5968m;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                iVar.f5968m = i6 - Integer.MIN_VALUE;
            } else {
                iVar = new i(jVar, continuation);
            }
        } else {
            iVar = new i(jVar, continuation);
        }
        Object obj = iVar.f5966k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = iVar.f5968m;
        mm.n nVar = mm.n.f17980a;
        if (i10 == 0) {
            uh.a.l0(obj);
            Context context = jVar.f5974e;
            if (!((UserManager) context.getSystemService(UserManager.class)).isUserUnlocked(userHandle2)) {
                LogTagBuildersKt.info(jVar, "skip updateDeepShortcutPinnedState - user is locked " + userHandle2);
                return nVar;
            }
            launcherApps = (LauncherApps) context.getSystemService(LauncherApps.class);
            LauncherApps launcherApps2 = (LauncherApps) context.getSystemService(LauncherApps.class);
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            try {
                List<ShortcutInfo> shortcuts = launcherApps2.getShortcuts(new LauncherApps.ShortcutQuery().setQueryFlags(6), userHandle2);
                if (shortcuts != null) {
                    for (ShortcutInfo shortcutInfo : shortcuts) {
                        List list2 = (List) linkedHashMap.get(shortcutInfo.getPackage());
                        ArrayList arrayListX0 = list2 != null ? nm.m.X0(list2) : new ArrayList();
                        String id2 = shortcutInfo.getId();
                        gi.k.l(id2, "shortcutInfo.id");
                        arrayListX0.add(id2);
                        String str = shortcutInfo.getPackage();
                        gi.k.l(str, "shortcutInfo.`package`");
                        linkedHashMap.put(str, nm.m.E0(arrayListX0));
                    }
                }
            } catch (IllegalStateException unused) {
                LogTagBuildersKt.errorInfo(jVar, "Failed to query for shortcuts - IllegalStateException : " + userHandle2);
            } catch (SecurityException unused2) {
                LogTagBuildersKt.errorInfo(jVar, "Failed to query for shortcuts - SecurityException : " + userHandle2);
            }
            linkedHashMapB0 = nm.u.B0(linkedHashMap);
            iVar.f5962e = jVar;
            iVar.f5963h = userHandle2;
            iVar.f5964i = launcherApps;
            iVar.f5965j = linkedHashMapB0;
            iVar.f5968m = 1;
            objWithContext = BuildersKt.withContext(jVar.f5976i, new f(userHandle2, jVar, null), iVar);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            LinkedHashMap linkedHashMap2 = iVar.f5965j;
            LauncherApps launcherApps3 = iVar.f5964i;
            UserHandle userHandle3 = iVar.f5963h;
            j jVar2 = iVar.f5962e;
            uh.a.l0(obj);
            launcherApps = launcherApps3;
            userHandle2 = userHandle3;
            linkedHashMapB0 = linkedHashMap2;
            jVar = jVar2;
            objWithContext = obj;
        }
        Iterator it = ((Map) objWithContext).entrySet().iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            list = nm.o.f18313e;
            if (!zHasNext) {
                break;
            }
            Map.Entry entry = (Map.Entry) it.next();
            List<String> list3 = (List) entry.getValue();
            List<String> list4 = (List) linkedHashMapB0.remove(entry.getKey());
            if (list4 != null) {
                list = list4;
            }
            if (list3.size() != list.size() || !list.containsAll(list3)) {
                LogTagBuildersKt.infoToFile$default(jVar, jVar.f5974e, jVar.f5975h, "mismatch shortcuts " + entry.getKey() + " db shortcuts " + list3 + " system shortcuts " + list, null, 8, null);
                launcherApps.pinShortcuts((String) entry.getKey(), list3, userHandle2);
            }
        }
        for (Map.Entry entry2 : linkedHashMapB0.entrySet()) {
            LogTagBuildersKt.infoToFile$default(jVar, jVar.f5974e, jVar.f5975h, "clear unused shortcuts " + entry2.getKey() + " - " + entry2.getValue(), null, 8, null);
            launcherApps.pinShortcuts((String) entry2.getKey(), list, userHandle2);
        }
        return nVar;
    }

    @Override // com.honeyspace.sdk.database.DataSanitizer
    public final void updateWrongContainerItemsForFold(boolean z2) {
        HoneySpaceInfo honeySpaceInfo;
        int i6;
        Object next;
        Object next2;
        MultiDisplayPosition multiDisplayPosition;
        HoneyDataSource honeyDataSource = this.f5978k;
        List<ItemGroupData> allHoneyGroupData = honeyDataSource.getAllHoneyGroupData();
        ArrayList arrayList = new ArrayList();
        Iterator<T> it = allHoneyGroupData.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            honeySpaceInfo = this.f5980m;
            boolean z3 = false;
            i6 = 1;
            if (!zHasNext) {
                break;
            }
            Object next3 = it.next();
            ItemGroupData itemGroupData = (ItemGroupData) next3;
            if (gi.k.d(itemGroupData.getType(), HoneyType.PAGE.getType()) || (honeySpaceInfo.isHomeOnlySpace() && gi.k.d(itemGroupData.getType(), HoneyType.HOTSEAT.getType()))) {
                z3 = true;
            }
            if (z3) {
                arrayList.add(next3);
            }
        }
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((ItemGroupData) obj).getDisplayType() == DisplayType.MAIN) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = new ArrayList(cn.n.u0(arrayList2, 10));
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            arrayList3.add(Integer.valueOf(((ItemGroupData) it2.next()).getId()));
        }
        List listE0 = nm.m.E0(arrayList3);
        ArrayList arrayList4 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (((ItemGroupData) obj2).getDisplayType() == DisplayType.COVER) {
                arrayList4.add(obj2);
            }
        }
        ArrayList arrayList5 = new ArrayList(cn.n.u0(arrayList4, 10));
        Iterator it3 = arrayList4.iterator();
        while (it3.hasNext()) {
            arrayList5.add(Integer.valueOf(((ItemGroupData) it3.next()).getId()));
        }
        List listE1 = nm.m.E0(arrayList5);
        List<ItemData> allHoneyData = honeyDataSource.getAllHoneyData();
        ArrayList arrayList6 = new ArrayList();
        for (Object obj3 : allHoneyData) {
            ItemData itemData = (ItemData) obj3;
            if (itemData.getHidden() == HiddenType.UNHIDDEN && itemData.getContainerType() == ContainerType.ITEM_GROUP) {
                arrayList6.add(obj3);
            }
        }
        ArrayList<ItemData> arrayListX0 = nm.m.X0(arrayList6);
        arrayListX0.removeIf(new u4.o0(i6, new a2.c(13, listE1, listE0)));
        if (arrayListX0.isEmpty()) {
            return;
        }
        String type = (honeySpaceInfo.isHomeOnlySpace() ? HoneyType.WORKSPACE : HoneyType.APPLIST).getType();
        DisplayType displayType = DisplayType.MAIN;
        ItemGroupData itemGroupData2 = (ItemGroupData) nm.m.I0(honeyDataSource.getHoneyGroupData(type, displayType));
        Iterator<T> it4 = honeyDataSource.getHoneyGroupData(itemGroupData2 != null ? itemGroupData2.getId() : -1, displayType).iterator();
        if (it4.hasNext()) {
            next = it4.next();
            if (it4.hasNext()) {
                int rank = ((ItemGroupData) next).getRank();
                do {
                    Object next4 = it4.next();
                    int rank2 = ((ItemGroupData) next4).getRank();
                    if (rank < rank2) {
                        next = next4;
                        rank = rank2;
                    }
                } while (it4.hasNext());
            }
        } else {
            next = null;
        }
        ItemGroupData itemGroupData3 = (ItemGroupData) next;
        int id2 = itemGroupData3 != null ? itemGroupData3.getId() : -1;
        DisplayType displayType2 = DisplayType.COVER;
        ItemGroupData itemGroupData4 = (ItemGroupData) nm.m.I0(honeyDataSource.getHoneyGroupData(type, displayType2));
        Iterator<T> it5 = honeyDataSource.getHoneyGroupData(itemGroupData4 != null ? itemGroupData4.getId() : -1, displayType2).iterator();
        if (it5.hasNext()) {
            next2 = it5.next();
            if (it5.hasNext()) {
                int rank3 = ((ItemGroupData) next2).getRank();
                do {
                    Object next5 = it5.next();
                    int rank4 = ((ItemGroupData) next5).getRank();
                    if (rank3 < rank4) {
                        next2 = next5;
                        rank3 = rank4;
                    }
                } while (it5.hasNext());
            }
        } else {
            next2 = null;
        }
        ItemGroupData itemGroupData5 = (ItemGroupData) next2;
        int id3 = itemGroupData5 != null ? itemGroupData5.getId() : -1;
        LogTagBuildersKt.infoToFile$default(this, this.f5974e, this.f5975h, "deleteWrongContainerItems mainPages : " + listE0 + " " + id2, null, 8, null);
        LogTagBuildersKt.infoToFile$default(this, this.f5974e, this.f5975h, "deleteWrongContainerItems coverPages : " + listE1 + " " + id3, null, 8, null);
        for (ItemData itemData2 : arrayListX0) {
            if (listE0.contains(Integer.valueOf(itemData2.getContainerId())) || id2 == -1 || (multiDisplayPosition = itemData2.getMultiDisplayPosition()) == null || !listE1.contains(Integer.valueOf(multiDisplayPosition.getContainerId()))) {
                MultiDisplayPosition multiDisplayPosition2 = itemData2.getMultiDisplayPosition();
                if (multiDisplayPosition2 != null && !listE1.contains(Integer.valueOf(multiDisplayPosition2.getContainerId())) && id3 != -1 && listE0.contains(Integer.valueOf(itemData2.getContainerId()))) {
                    multiDisplayPosition2.setContainerId(id3);
                    honeyDataSource.updateMultiDisplayPosition(multiDisplayPosition2);
                    LogTagBuildersKt.infoToFile$default(this, this.f5974e, this.f5975h, "update invalid cover container id " + itemData2 + " " + multiDisplayPosition2.getContainerId(), null, 8, null);
                } else if (!z2) {
                    MultiDisplayPosition multiDisplayPosition3 = itemData2.getMultiDisplayPosition();
                    LogTagBuildersKt.info(this, "item(invalid container id) remove - " + itemData2 + " " + (multiDisplayPosition3 != null ? Integer.valueOf(multiDisplayPosition3.getContainerId()) : null));
                    honeyDataSource.deleteItem(itemData2, "deleteWrongContainerItems for fold");
                }
            } else {
                itemData2.setContainerId(id2);
                honeyDataSource.updateItem(itemData2);
                LogTagBuildersKt.infoToFile$default(this, this.f5974e, this.f5975h, "update invalid main container id " + itemData2 + " " + multiDisplayPosition.getContainerId(), null, 8, null);
            }
        }
    }
}
