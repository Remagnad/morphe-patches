package j8;

import android.content.Context;
import android.graphics.Point;
import android.util.SparseBooleanArray;
import android.util.Xml;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.GridList;
import com.honeyspace.transition.data.AppTransitionParams;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.io.StringWriter;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import javax.inject.Provider;
import kotlinx.coroutines.flow.StateFlow;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes.dex */
public final class h implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14973e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14974h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f14975i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f14976j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public BnrUtils.BnrResult f14977k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List f14978l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f14979m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f14980n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public p0 f14981o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public c0 f14982p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f14983q;

    public h(Context context, String str, String str2) {
        gi.k.m(context, "context");
        gi.k.m(str, "path");
        gi.k.m(str2, SALoggingUtils.SA_SOURCE);
        this.f14973e = context;
        this.f14974h = str;
        this.f14975i = str2;
        this.f14976j = "BackupManager";
        f3.b0 b0VarR = k9.c.r(context, SpaceDB.class, "OneUI.db");
        b0VarR.b();
        SpaceDB spaceDB = (SpaceDB) b0VarR.a();
        f3.b0 b0VarR2 = k9.c.r(context, SpaceDB.class, "HomeOnly.db");
        b0VarR2.b();
        SpaceDB spaceDB2 = (SpaceDB) b0VarR2.a();
        f3.b0 b0VarR3 = k9.c.r(context, SpaceDB.class, "Easy.db");
        b0VarR3.b();
        this.f14978l = uh.a.P(new mm.f(HoneySpaceType.ONE_UI_HOME_SPACE, spaceDB), new mm.f(HoneySpaceType.HOME_ONLY_SPACE, spaceDB2), new mm.f(HoneySpaceType.EASY_SPACE, (SpaceDB) b0VarR3.a()));
        this.f14979m = gi.k.G(new g1.y(17, this));
        this.f14980n = new ArrayList();
    }

    public static j c(mm.f fVar, DisplayType displayType) throws Throwable {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        ArrayList arrayListC = ((SpaceDB) fVar.f17967h).r().c();
        ArrayList<ItemGroupData> arrayList = new ArrayList();
        for (Object obj : arrayListC) {
            ItemGroupData itemGroupData = (ItemGroupData) obj;
            if (itemGroupData.getContainerId() > 0 && itemGroupData.getDisplayType() == displayType) {
                arrayList.add(obj);
            }
        }
        int id2 = -1;
        int id3 = -1;
        int id4 = -1;
        for (ItemGroupData itemGroupData2 : arrayList) {
            String type = itemGroupData2.getType();
            if (gi.k.d(type, HoneyType.WORKSPACE.getType())) {
                id3 = itemGroupData2.getId();
            } else if (gi.k.d(type, HoneyType.HOTSEAT.getType())) {
                id2 = itemGroupData2.getId();
            } else if (gi.k.d(type, HoneyType.APPLIST.getType())) {
                id4 = itemGroupData2.getId();
            } else if (gi.k.d(type, HoneyType.PAGE.getType())) {
                int containerId = itemGroupData2.getContainerId();
                if (containerId == id3) {
                    linkedHashSet.add(itemGroupData2);
                } else if (containerId == id4) {
                    linkedHashSet2.add(itemGroupData2);
                }
            }
        }
        return new j(linkedHashSet, id2, linkedHashSet2);
    }

    /* JADX WARN: Code duplicated, block: B:305:0x096e  */
    /* JADX WARN: Code duplicated, block: B:311:0x0997  */
    /* JADX WARN: Code duplicated, block: B:314:0x099e  */
    /* JADX WARN: Code duplicated, block: B:316:0x09ad  */
    /* JADX WARN: Code duplicated, block: B:318:0x09ba  */
    /* JADX WARN: Code duplicated, block: B:320:0x09be  */
    /* JADX WARN: Code duplicated, block: B:322:0x09ce  */
    /* JADX WARN: Code duplicated, block: B:329:0x09e8  */
    /* JADX WARN: Code duplicated, block: B:330:0x09eb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:331:0x09ed  */
    /* JADX WARN: Code duplicated, block: B:333:0x09f1  */
    /* JADX WARN: Code duplicated, block: B:335:0x09f9  */
    /* JADX WARN: Code duplicated, block: B:337:0x0a08  */
    /* JADX WARN: Code duplicated, block: B:339:0x0a10  */
    /* JADX WARN: Code duplicated, block: B:348:0x0a30  */
    /* JADX WARN: Code duplicated, block: B:350:0x0a35  */
    /* JADX WARN: Code duplicated, block: B:352:0x0a3d  */
    /* JADX WARN: Code duplicated, block: B:452:0x0a5e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:453:0x0a59 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:454:0x09df A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:455:0x09da A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:456:0x0a2b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:457:0x0a26 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:458:0x0a21 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:459:0x0a1c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:460:0x0a54 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:461:0x0a4f A[SYNTHETIC] */
    public final void a(XmlSerializer xmlSerializer, DisplayType displayType) throws Throwable {
        ArrayList arrayList;
        PreferenceDataSource preferenceDataSource;
        List list;
        e1 e1Var;
        boolean z2;
        c0 c0Var;
        c0 c0Var2;
        p0 p0Var;
        c0 c0Var3;
        p0 p0Var2;
        c0 c0Var4;
        p0 p0Var3;
        c0 c0Var5;
        c0 c0Var6;
        c0 c0Var7;
        PreferenceDataSource preferenceDataSource2;
        List list2;
        ArrayList arrayList2;
        ArrayList arrayList3;
        ArrayList arrayList4;
        ArrayList arrayList5;
        ArrayList arrayList6;
        ArrayList arrayList7;
        Object next;
        Object next2;
        List list3 = this.f14978l;
        Iterator it = list3.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            arrayList = this.f14980n;
            if (!zHasNext) {
                break;
            }
            mm.f fVar = (mm.f) it.next();
            e1 e1Var2 = new e1((HoneySpaceType) fVar.f17966e);
            arrayList.add(new mm.f(fVar.f17966e, e1Var2));
            SpaceDB spaceDB = (SpaceDB) fVar.f17967h;
            ArrayList arrayListD = spaceDB.r().d();
            ArrayList arrayList8 = new ArrayList();
            for (Object obj : arrayListD) {
                if (((ItemData) obj).getProfileId() == UserHandleWrapper.INSTANCE.getMyUserId()) {
                    arrayList8.add(obj);
                }
            }
            if (arrayList8.isEmpty()) {
                e1Var2.f14946b = false;
            } else {
                if (displayType == DisplayType.COVER) {
                    ArrayList arrayListE = spaceDB.r().e();
                    if (!arrayListE.isEmpty()) {
                        ArrayList<MultiDisplayPosition> arrayList9 = new ArrayList();
                        for (Object obj2 : arrayListE) {
                            if (((MultiDisplayPosition) obj2).getContainerType() == ContainerType.ITEM_GROUP) {
                                arrayList9.add(obj2);
                            }
                        }
                        for (MultiDisplayPosition multiDisplayPosition : arrayList9) {
                            Iterator it2 = arrayList8.iterator();
                            do {
                                if (!it2.hasNext()) {
                                    next2 = null;
                                    break;
                                }
                                next2 = it2.next();
                            } while (!(((ItemData) next2).getId() == multiDisplayPosition.getItemId()));
                            ItemData itemData = (ItemData) next2;
                            if (itemData != null) {
                                itemData.setRank(multiDisplayPosition.getRank());
                                itemData.setContainerId(multiDisplayPosition.getContainerId());
                                itemData.setPositionX(multiDisplayPosition.getPositionX());
                                itemData.setPositionY(multiDisplayPosition.getPositionY());
                            }
                        }
                    }
                }
                j jVarC = c(fVar, displayType);
                Set set = jVarC.f15008a;
                e1Var2.f14947c = set.size();
                ArrayList arrayList10 = new ArrayList();
                for (Object obj3 : arrayList8) {
                    if (((ItemData) obj3).getContainerType() == ContainerType.ITEM_GROUP) {
                        arrayList10.add(obj3);
                    }
                }
                Iterator it3 = arrayList10.iterator();
                while (true) {
                    boolean zHasNext2 = it3.hasNext();
                    arrayList2 = e1Var2.f14949e;
                    arrayList3 = e1Var2.f14948d;
                    arrayList4 = e1Var2.f14950f;
                    if (!zHasNext2) {
                        break;
                    }
                    ItemData itemData2 = (ItemData) it3.next();
                    Iterator it4 = it;
                    Iterator it5 = it3;
                    ItemGroupData itemGroupDataI = spaceDB.r().i(itemData2.getContainerId());
                    if (set.contains(itemGroupDataI)) {
                        arrayList3.add(new z(itemData2, itemGroupDataI.getRank()));
                    } else if (jVarC.f15009b == itemData2.getContainerId()) {
                        arrayList2.add(itemData2);
                    } else if (jVarC.f15010c.contains(itemGroupDataI)) {
                        arrayList4.add(new z(itemData2, itemGroupDataI.getRank()));
                    } else if (itemData2.getHidden().compareTo(HiddenType.UNHIDDEN) > 0) {
                        arrayList4.add(new z(itemData2, -1));
                    }
                    it = it4;
                    it3 = it5;
                }
                Iterator it6 = it;
                nm.k.w0(arrayList3, gi.k.p(t.f.f22682p, t.f.f22683q, t.f.f22684r));
                if (arrayList2.size() > 1) {
                    nm.k.w0(arrayList2, new k0.i(6));
                }
                nm.k.w0(arrayList4, gi.k.p(t.f.f22685s, t.f.f22681o));
                if (displayType == DisplayType.MAIN && d()) {
                    ArrayList arrayListE2 = spaceDB.r().e();
                    if (!arrayListE2.isEmpty()) {
                        ArrayList<MultiDisplayPosition> arrayList11 = new ArrayList();
                        for (Object obj4 : arrayListE2) {
                            if (((MultiDisplayPosition) obj4).getContainerType() == ContainerType.ITEM_GROUP) {
                                arrayList11.add(obj4);
                            }
                        }
                        for (MultiDisplayPosition multiDisplayPosition2 : arrayList11) {
                            Iterator it7 = arrayList8.iterator();
                            do {
                                if (!it7.hasNext()) {
                                    next = null;
                                    break;
                                }
                                next = it7.next();
                            } while (!(((ItemData) next).getId() == multiDisplayPosition2.getItemId()));
                            ItemData itemData3 = (ItemData) next;
                            if (itemData3 != null) {
                                itemData3.setRank(multiDisplayPosition2.getRank());
                                itemData3.setContainerId(multiDisplayPosition2.getContainerId());
                                itemData3.setPositionX(multiDisplayPosition2.getPositionX());
                                itemData3.setPositionY(multiDisplayPosition2.getPositionY());
                            }
                        }
                    }
                    j jVarC2 = c(fVar, DisplayType.COVER);
                    Set set2 = jVarC2.f15008a;
                    e1Var2.f14951g = set2.size();
                    ArrayList arrayList12 = new ArrayList();
                    for (Object obj5 : arrayList8) {
                        if (((ItemData) obj5).getContainerType() == ContainerType.ITEM_GROUP) {
                            arrayList12.add(obj5);
                        }
                    }
                    Iterator it8 = arrayList12.iterator();
                    while (true) {
                        boolean zHasNext3 = it8.hasNext();
                        arrayList5 = e1Var2.f14953i;
                        arrayList6 = e1Var2.f14952h;
                        arrayList7 = e1Var2.f14954j;
                        if (!zHasNext3) {
                            break;
                        }
                        ItemData itemData4 = (ItemData) it8.next();
                        ItemGroupData itemGroupDataI2 = spaceDB.r().i(itemData4.getContainerId());
                        if (set2.contains(itemGroupDataI2)) {
                            arrayList6.add(new z(itemData4, itemGroupDataI2.getRank()));
                        } else if (jVarC2.f15009b == itemData4.getContainerId()) {
                            arrayList5.add(itemData4);
                        } else if (jVarC2.f15010c.contains(itemGroupDataI2)) {
                            arrayList7.add(new z(itemData4, itemGroupDataI2.getRank()));
                        } else if (itemData4.getHidden().compareTo(HiddenType.UNHIDDEN) > 0) {
                            arrayList7.add(new z(itemData4, -1));
                        }
                    }
                    nm.k.w0(arrayList6, gi.k.p(t.f.f22687u, t.f.f22688v, t.f.w));
                    if (arrayList5.size() > 1) {
                        nm.k.w0(arrayList5, new k0.i(7));
                    }
                    nm.k.w0(arrayList7, gi.k.p(t.f.f22689x, t.f.f22686t));
                }
                it = it6;
            }
        }
        int i6 = -1;
        StringBuilder sb2 = new StringBuilder();
        if (((e1) ((mm.f) arrayList.get(0)).f17967h).f14946b) {
            sb2.append("home,hotseat,appOrder");
        }
        if (((e1) ((mm.f) arrayList.get(1)).f17967h).f14946b) {
            if (sb2.length() > 0) {
                sb2.append(',');
            }
            sb2.append("homeOnly,");
            sb2.append("hotseat_homeOnly");
        }
        if (((e1) ((mm.f) arrayList.get(2)).f17967h).f14946b) {
            if (sb2.length() > 0) {
                sb2.append(',');
            }
            sb2.append("home_easy,");
            sb2.append("hotseat_easy,");
            sb2.append("appOrder_easy");
        }
        String string = sb2.toString();
        gi.k.l(string, "makeItemGroupList().toString()");
        String str = ParserConstants.NEW_LINE;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, "category");
        xmlSerializer.text(string);
        xmlSerializer.endTag(null, "category");
        xmlSerializer.text(ParserConstants.NEW_LINE);
        if (string.length() == 0) {
            BnrUtils.BnrResult bnrResult = this.f14977k;
            if (bnrResult == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult.setResult(1);
            BnrUtils.BnrResult bnrResult2 = this.f14977k;
            if (bnrResult2 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult2.setErrorCode(3);
            LogTagBuildersKt.info(this, "backupItemGroups category is empty");
        } else {
            LogTagBuildersKt.info(this, "backupItemGroups category : ".concat(string));
        }
        p0 p0Var4 = this.f14981o;
        if (p0Var4 == null) {
            gi.k.Z("settingBackup");
            throw null;
        }
        gi.k.m(displayType, "displayType");
        LogTagBuildersKt.info(p0Var4, "--backupCommonSettings--");
        boolean zBooleanValue = p0Var4.d().getShowNotificationPanel().getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupNotificationPanelExpansion : " + zBooleanValue);
        XmlSerializer xmlSerializer2 = p0Var4.f15063h;
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("notification_panel_setting", String.valueOf(zBooleanValue));
        boolean zBooleanValue2 = p0Var4.d().getWorkspaceLock().getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupLockScreenLayout : " + zBooleanValue2);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("lock_layout_setting", String.valueOf(zBooleanValue2));
        GlobalSettingsDataSource globalSettingsDataSource = p0Var4.globalSettingsDataSource;
        if (globalSettingsDataSource == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getBADGE_ENABLE()).getValue();
        boolean z3 = num != null && num.intValue() == 1;
        GlobalSettingsDataSource globalSettingsDataSource2 = p0Var4.globalSettingsDataSource;
        if (globalSettingsDataSource2 == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num2 = (Integer) globalSettingsDataSource2.get(globalSettingKeys.getBADGE_TYPE()).getValue();
        boolean z9 = num2 != null && num2.intValue() == 0;
        if (z3) {
            i6 = z9 ? 0 : 1;
        } else if (!z9) {
            i6 = -2;
        }
        LogTagBuildersKt.info(p0Var4, "backupBadgeSetting : " + i6);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("badge_on_off_setting", String.valueOf(i6));
        GlobalSettingsDataSource globalSettingsDataSource3 = p0Var4.globalSettingsDataSource;
        if (globalSettingsDataSource3 == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num3 = (Integer) globalSettingsDataSource3.get(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE()).getValue();
        boolean z10 = num3 != null && num3.intValue() == 1;
        LogTagBuildersKt.info(p0Var4, "backupPortraitOnlySetting : " + z10);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("only_portrait_mode_setting", String.valueOf(z10));
        boolean zBooleanValue3 = p0Var4.d().getAddNewAppAutomatic().getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupLockScreenLayout : " + zBooleanValue3);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("add_icon_to_home_setting", String.valueOf(zBooleanValue3));
        Context context = p0Var4.f15062e;
        boolean z11 = context.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0).getBoolean(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS, true);
        LogTagBuildersKt.info(p0Var4, "backupSuggestedApps : " + z11);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("suggested_apps", String.valueOf(z11));
        boolean zBooleanValue4 = p0Var4.d().getQuickAccessFinder().getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupQuickAccessFinder : " + zBooleanValue4);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("quick_access_finder", String.valueOf(zBooleanValue4));
        String value = p0Var4.d().getMediaPageContents().getValue();
        LogTagBuildersKt.info(p0Var4, "backupZeroPageContent : " + value);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("minusOnePageChangedApp", value);
        boolean zBooleanValue5 = p0Var4.d().getMediaPage().getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupZeroPage : " + zBooleanValue5);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("zeroPage", String.valueOf(zBooleanValue5));
        boolean zIsHomeOnlySpace = ((HoneySpaceInfo) p0Var4.f15066k.getValue()).isHomeOnlySpace();
        LogTagBuildersKt.info(p0Var4, "backupHomeMode : " + zIsHomeOnlySpace);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("screenContent", String.valueOf(zIsHomeOnlySpace));
        StateFlow<Boolean> coverMainSync = p0Var4.d().getCoverMainSync();
        boolean z12 = coverMainSync != null && coverMainSync.getValue().booleanValue();
        LogTagBuildersKt.info(p0Var4, "backupCoverMainSync : " + z12);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("cover_main_sync", String.valueOf(z12));
        Rune.Companion companion = Rune.Companion;
        boolean z13 = (companion.getSUPPORT_FOLDABLE_COVER_HOME() || companion.getSUPPORT_TABLET_TYPE()) ? false : true;
        LogTagBuildersKt.info(p0Var4, "backupRestoreMaxGridSize : " + z13);
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        p0Var4.e("restore_max_size_grid", String.valueOf(z13));
        List<Point> foldableCoverGridList = displayType == DisplayType.COVER ? GridList.INSTANCE.getFoldableCoverGridList() : l.b(context);
        StringBuilder sb3 = new StringBuilder();
        for (Point point : foldableCoverGridList) {
            sb3.append(point.x);
            sb3.append("x");
            sb3.append(point.y);
            sb3.append(",");
        }
        LogTagBuildersKt.info(p0Var4, "backupHomeSupportedGridList : " + ((Object) sb3));
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        String string2 = sb3.toString();
        gi.k.l(string2, "homeGridList.toString()");
        p0Var4.e("home_grid_list", string2);
        List<Point> foldableCoverGridList2 = displayType == DisplayType.COVER ? GridList.INSTANCE.getFoldableCoverGridList() : l.a(context);
        StringBuilder sb4 = new StringBuilder();
        for (Point point2 : foldableCoverGridList2) {
            sb4.append(point2.x);
            sb4.append("x");
            sb4.append(point2.y);
            sb4.append(",");
        }
        LogTagBuildersKt.info(p0Var4, "backupAppsSupportedGridList : " + ((Object) sb4));
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        String string3 = sb4.toString();
        gi.k.l(string3, "appsGridList.toString()");
        p0Var4.e("apps_grid_list", string3);
        List<Point> tabletFolderGridList = Rune.Companion.getSUPPORT_TABLET_TYPE() ? GridList.INSTANCE.getTabletFolderGridList() : GridList.INSTANCE.getPhoneFolderGridList();
        StringBuilder sb5 = new StringBuilder();
        for (Point point3 : tabletFolderGridList) {
            sb5.append(point3.x);
            sb5.append("x");
            sb5.append(point3.y);
            sb5.append(",");
        }
        LogTagBuildersKt.info(p0Var4, "backupFolderSupportedGridList : " + ((Object) sb5));
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        String string4 = sb5.toString();
        gi.k.l(string4, "folderGridList.toString()");
        p0Var4.e("folder_grid_list", string4);
        Iterator it9 = arrayList.iterator();
        int i10 = 0;
        while (it9.hasNext()) {
            Object next3 = it9.next();
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            mm.f fVar2 = (mm.f) next3;
            if (((e1) fVar2.f17967h).f14946b) {
                StringBuilder sb6 = new StringBuilder("[");
                Object obj6 = fVar2.f17966e;
                sb6.append(obj6);
                sb6.append("] backup start");
                LogTagBuildersKt.info(this, sb6.toString());
                p0 p0Var5 = this.f14981o;
                if (p0Var5 == null) {
                    gi.k.Z("settingBackup");
                    throw null;
                }
                HoneySpaceType honeySpaceType = (HoneySpaceType) obj6;
                e1 e1Var3 = (e1) fVar2.f17967h;
                gi.k.m(honeySpaceType, SALogging.Constants.Detail.KEY_TYPE);
                gi.k.m(e1Var3, "spaceItem");
                LogTagBuildersKt.info(p0Var5, "--backupHomeSettings [" + honeySpaceType + "]--");
                int i12 = n0.f15047a[honeySpaceType.ordinal()];
                SparseBooleanArray sparseBooleanArray = p0Var5.f15065j;
                if (i12 != 1) {
                    if (i12 != 2) {
                        if (i12 != 3) {
                            it9 = it9;
                            e1Var = e1Var3;
                        } else {
                            Map<String, Provider<PreferenceDataSource>> map = p0Var5.dataSources;
                            if (map == null) {
                                gi.k.Z("dataSources");
                                throw null;
                            }
                            Provider<PreferenceDataSource> provider = map.get(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
                            if (provider == null) {
                                throw new IllegalArgumentException("Required value was null.".toString());
                            }
                            PreferenceDataSource preferenceDataSource3 = provider.get();
                            gi.k.l(preferenceDataSource3, "requireNotNull(dataSourc…T_EASY_SPACE_NAME]).get()");
                            preferenceDataSource2 = preferenceDataSource3;
                            list2 = p0.f15061n;
                        }
                        if (d() || displayType != DisplayType.MAIN) {
                            z2 = false;
                        } else {
                            z2 = true;
                        }
                        c0Var = this.f14982p;
                        if (c0Var != null) {
                            gi.k.Z("itemBackup");
                            throw null;
                        }
                        c0Var.c((mm.f) list3.get(i10), e1Var.f14948d, z2);
                        c0Var2 = this.f14982p;
                        if (c0Var2 != null) {
                            gi.k.Z("itemBackup");
                            throw null;
                        }
                        c0Var2.b((mm.f) list3.get(i10), e1Var.f14949e, z2);
                        if (z2) {
                            c0Var6 = this.f14982p;
                            if (c0Var6 != null) {
                                gi.k.Z("itemBackup");
                                throw null;
                            }
                            c0Var6.c((mm.f) list3.get(i10), e1Var.f14952h, false);
                            c0Var7 = this.f14982p;
                            if (c0Var7 != null) {
                                gi.k.Z("itemBackup");
                                throw null;
                            }
                            c0Var7.b((mm.f) list3.get(i10), e1Var.f14953i, false);
                        }
                        if (obj6 != HoneySpaceType.HOME_ONLY_SPACE) {
                            if (z2) {
                                p0Var2 = this.f14981o;
                                if (p0Var2 != null) {
                                    gi.k.Z("settingBackup");
                                    throw null;
                                }
                                p0Var2.a(r27, displayType, true, true);
                                c0Var4 = this.f14982p;
                                if (c0Var4 != null) {
                                    gi.k.Z("itemBackup");
                                    throw null;
                                }
                                c0Var4.a((mm.f) list3.get(i10), e1Var.f14950f, true);
                                p0Var3 = this.f14981o;
                                if (p0Var3 != null) {
                                    gi.k.Z("settingBackup");
                                    throw null;
                                }
                                p0Var3.a(honeySpaceType, displayType, true, false);
                                c0Var5 = this.f14982p;
                                if (c0Var5 != null) {
                                    gi.k.Z("itemBackup");
                                    throw null;
                                }
                                c0Var5.a((mm.f) list3.get(i10), e1Var.f14954j, false);
                            } else {
                                p0Var = this.f14981o;
                                if (p0Var != null) {
                                    gi.k.Z("settingBackup");
                                    throw null;
                                }
                                p0Var.a(r27, displayType, false, false);
                                c0Var3 = this.f14982p;
                                if (c0Var3 != null) {
                                    gi.k.Z("itemBackup");
                                    throw null;
                                }
                                c0Var3.a((mm.f) list3.get(i10), e1Var.f14950f, false);
                            }
                        }
                    } else {
                        Map<String, Provider<PreferenceDataSource>> map2 = p0Var5.dataSources;
                        if (map2 == null) {
                            gi.k.Z("dataSources");
                            throw null;
                        }
                        Provider<PreferenceDataSource> provider2 = map2.get(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME);
                        if (provider2 == null) {
                            throw new IllegalArgumentException("Required value was null.".toString());
                        }
                        PreferenceDataSource preferenceDataSource4 = provider2.get();
                        gi.k.l(preferenceDataSource4, "requireNotNull(dataSourc…E_ONLY_SPACE_NAME]).get()");
                        preferenceDataSource2 = preferenceDataSource4;
                        if (!sparseBooleanArray.get(0)) {
                            p0Var5.b(preferenceDataSource2, displayType, "FolderGrid");
                        }
                        p0Var5.b(preferenceDataSource2, displayType, "FolderGrid_homeOnly");
                        list2 = p0.f15060m;
                    }
                    list = list2;
                    it9 = it9;
                    preferenceDataSource = preferenceDataSource2;
                } else {
                    Map<String, Provider<PreferenceDataSource>> map3 = p0Var5.dataSources;
                    if (map3 == null) {
                        gi.k.Z("dataSources");
                        throw null;
                    }
                    Provider<PreferenceDataSource> provider3 = map3.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
                    if (provider3 == null) {
                        throw new IllegalArgumentException("Required value was null.".toString());
                    }
                    PreferenceDataSource preferenceDataSource5 = provider3.get();
                    gi.k.l(preferenceDataSource5, "requireNotNull(dataSourc…I_HOME_SPACE_NAME]).get()");
                    PreferenceDataSource preferenceDataSource6 = preferenceDataSource5;
                    if (preferenceDataSource6.getHomeUp().getEnabled().getValue().getEnabled()) {
                        int iIntValue = preferenceDataSource6.getHotseatCount().getValue().intValue();
                        LogTagBuildersKt.info(p0Var5, "backupExpandHotseatCount : " + iIntValue);
                        p0Var5.f15063h.text(str);
                        p0Var5.e("expand_hotseat_size", String.valueOf(iIntValue));
                    }
                    sparseBooleanArray.put(0, true);
                    p0Var5.b(preferenceDataSource6, displayType, "FolderGrid");
                    preferenceDataSource = preferenceDataSource6;
                    list = p0.f15059l;
                }
                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    StateFlow<Boolean> coverMainSync2 = p0Var5.d().getCoverMainSync();
                    if ((coverMainSync2 != null && coverMainSync2.getValue().booleanValue()) && displayType == DisplayType.MAIN) {
                        PreferenceDataSource preferenceDataSource7 = preferenceDataSource;
                        List list4 = list;
                        p0Var5.c(preferenceDataSource7, list4, e1Var3.f14947c, displayType, true, true);
                        e1Var = e1Var3;
                        p0Var5.c(preferenceDataSource7, list4, e1Var3.f14951g, displayType, true, false);
                    } else {
                        e1Var = e1Var3;
                        p0Var5.c(preferenceDataSource, list, e1Var3.f14947c, displayType, false, false);
                    }
                } else {
                    e1Var = e1Var3;
                    p0Var5.c(preferenceDataSource, list, e1Var3.f14947c, displayType, false, false);
                }
                if (d()) {
                    z2 = false;
                } else {
                    z2 = false;
                }
                c0Var = this.f14982p;
                if (c0Var != null) {
                    gi.k.Z("itemBackup");
                    throw null;
                }
                c0Var.c((mm.f) list3.get(i10), e1Var.f14948d, z2);
                c0Var2 = this.f14982p;
                if (c0Var2 != null) {
                    gi.k.Z("itemBackup");
                    throw null;
                }
                c0Var2.b((mm.f) list3.get(i10), e1Var.f14949e, z2);
                if (z2) {
                    c0Var6 = this.f14982p;
                    if (c0Var6 != null) {
                        gi.k.Z("itemBackup");
                        throw null;
                    }
                    c0Var6.c((mm.f) list3.get(i10), e1Var.f14952h, false);
                    c0Var7 = this.f14982p;
                    if (c0Var7 != null) {
                        gi.k.Z("itemBackup");
                        throw null;
                    }
                    c0Var7.b((mm.f) list3.get(i10), e1Var.f14953i, false);
                }
                if (obj6 != HoneySpaceType.HOME_ONLY_SPACE) {
                    if (z2) {
                        p0Var2 = this.f14981o;
                        if (p0Var2 != null) {
                            gi.k.Z("settingBackup");
                            throw null;
                        }
                        p0Var2.a(r27, displayType, true, true);
                        c0Var4 = this.f14982p;
                        if (c0Var4 != null) {
                            gi.k.Z("itemBackup");
                            throw null;
                        }
                        c0Var4.a((mm.f) list3.get(i10), e1Var.f14950f, true);
                        p0Var3 = this.f14981o;
                        if (p0Var3 != null) {
                            gi.k.Z("settingBackup");
                            throw null;
                        }
                        p0Var3.a(honeySpaceType, displayType, true, false);
                        c0Var5 = this.f14982p;
                        if (c0Var5 != null) {
                            gi.k.Z("itemBackup");
                            throw null;
                        }
                        c0Var5.a((mm.f) list3.get(i10), e1Var.f14954j, false);
                    } else {
                        p0Var = this.f14981o;
                        if (p0Var != null) {
                            gi.k.Z("settingBackup");
                            throw null;
                        }
                        p0Var.a(r27, displayType, false, false);
                        c0Var3 = this.f14982p;
                        if (c0Var3 != null) {
                            gi.k.Z("itemBackup");
                            throw null;
                        }
                        c0Var3.a((mm.f) list3.get(i10), e1Var.f14950f, false);
                    }
                }
            } else {
                str = str;
                it9 = it9;
            }
            i10 = i11;
            it9 = it9;
            str = str;
        }
    }

    public final BnrUtils.BnrResult b(DisplayType displayType, um.c cVar) {
        File file;
        Context context = this.f14973e;
        gi.k.m(displayType, "displayType");
        this.f14977k = new BnrUtils.BnrResult(0, 0, 0L, false, 8, null);
        DisplayType displayType2 = DisplayType.MAIN;
        String str = this.f14975i;
        String str2 = this.f14974h;
        if (displayType == displayType2) {
            if (gi.k.d(BnrUtils.AUTO_BACKUP_SOURCE, str)) {
                file = new File(str2 + "/" + this.f14983q + BnrUtils.RESTORE_FILE_EXTENSION);
            } else {
                file = new File(com.honeyspace.ui.common.parser.a.j(str2, "/homescreen.exml"));
            }
        } else if (gi.k.d(BnrUtils.AUTO_BACKUP_SOURCE, str)) {
            file = new File(str2 + "/" + this.f14983q + "_front.exml");
        } else {
            file = new File(com.honeyspace.ui.common.parser.a.j(str2, "/homescreen_front.exml"));
        }
        LogTagBuildersKt.info(this, "backup file name : " + file);
        try {
            StringWriter stringWriter = new StringWriter();
            XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
            gi.k.l(xmlSerializerNewSerializer, "serializer");
            this.f14981o = new p0(context, xmlSerializerNewSerializer);
            this.f14982p = new c0(context, xmlSerializerNewSerializer);
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            try {
                Closeable closeable = (Closeable) cVar.invoke(fileOutputStream);
                try {
                    OutputStream outputStream = (OutputStream) closeable;
                    try {
                        xmlSerializerNewSerializer.setOutput(stringWriter);
                        xmlSerializerNewSerializer.startDocument("UTF-8", Boolean.TRUE);
                        a(xmlSerializerNewSerializer, displayType);
                        xmlSerializerNewSerializer.endDocument();
                        xmlSerializerNewSerializer.flush();
                    } catch (Exception e3) {
                        BnrUtils.BnrResult bnrResult = this.f14977k;
                        if (bnrResult == null) {
                            gi.k.Z("bnrResult");
                            throw null;
                        }
                        bnrResult.setResult(1);
                        BnrUtils.BnrResult bnrResult2 = this.f14977k;
                        if (bnrResult2 == null) {
                            gi.k.Z("bnrResult");
                            throw null;
                        }
                        bnrResult2.setErrorCode(1);
                        LogTagBuildersKt.warn(this, "Error occurred while generate XML : " + e3);
                    }
                    BnrUtils.BnrResult bnrResult3 = this.f14977k;
                    if (bnrResult3 == null) {
                        gi.k.Z("bnrResult");
                        throw null;
                    }
                    if (bnrResult3.getResult() == 0) {
                        String string = stringWriter.toString();
                        gi.k.l(string, "writer.toString()");
                        Charset charset = StandardCharsets.UTF_8;
                        gi.k.l(charset, "UTF_8");
                        byte[] bytes = string.getBytes(charset);
                        gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
                        BufferedInputStream bufferedInputStream = new BufferedInputStream(new ByteArrayInputStream(bytes));
                        byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_CROP];
                        while (true) {
                            int i6 = bufferedInputStream.read(bArr, 0, AppTransitionParams.TransitionParams.FLAG_CROP);
                            if (i6 == -1) {
                                break;
                            }
                            outputStream.write(bArr, 0, i6);
                        }
                    }
                    k9.c.l(closeable, null);
                    k9.c.l(fileOutputStream, null);
                    BnrUtils.BnrResult bnrResult4 = this.f14977k;
                    if (bnrResult4 == null) {
                        gi.k.Z("bnrResult");
                        throw null;
                    }
                    bnrResult4.setFileLength(bnrResult4.getFileLength() + ((long) ((int) file.length())));
                    Iterator it = this.f14978l.iterator();
                    while (it.hasNext()) {
                        ((SpaceDB) ((mm.f) it.next()).f17967h).d();
                    }
                    BnrUtils.BnrResult bnrResult5 = this.f14977k;
                    if (bnrResult5 != null) {
                        return bnrResult5;
                    }
                    gi.k.Z("bnrResult");
                    throw null;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(closeable, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    k9.c.l(fileOutputStream, th4);
                    throw th5;
                }
            }
        } catch (IOException e10) {
            BnrUtils.BnrResult bnrResult6 = this.f14977k;
            if (bnrResult6 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult6.setResult(1);
            BnrUtils.BnrResult bnrResult7 = this.f14977k;
            if (bnrResult7 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult7.setErrorCode(1);
            LogTagBuildersKt.warn(this, "Error occurred while generate XML " + e10);
        } catch (RuntimeException e11) {
            BnrUtils.BnrResult bnrResult8 = this.f14977k;
            if (bnrResult8 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult8.setResult(1);
            BnrUtils.BnrResult bnrResult9 = this.f14977k;
            if (bnrResult9 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult9.setErrorCode(1);
            LogTagBuildersKt.warn(this, "Error occurred while generate XML " + e11);
        } catch (GeneralSecurityException e12) {
            BnrUtils.BnrResult bnrResult10 = this.f14977k;
            if (bnrResult10 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult10.setResult(1);
            BnrUtils.BnrResult bnrResult11 = this.f14977k;
            if (bnrResult11 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult11.setErrorCode(1);
            LogTagBuildersKt.warn(this, "Error occurred while generate XML " + e12);
        } catch (Exception e13) {
            BnrUtils.BnrResult bnrResult12 = this.f14977k;
            if (bnrResult12 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult12.setResult(1);
            BnrUtils.BnrResult bnrResult13 = this.f14977k;
            if (bnrResult13 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult13.setErrorCode(2);
            LogTagBuildersKt.warn(this, "Error occurred while generate XML " + e13);
        } catch (OutOfMemoryError e14) {
            BnrUtils.BnrResult bnrResult14 = this.f14977k;
            if (bnrResult14 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult14.setResult(1);
            BnrUtils.BnrResult bnrResult15 = this.f14977k;
            if (bnrResult15 == null) {
                gi.k.Z("bnrResult");
                throw null;
            }
            bnrResult15.setErrorCode(1);
            LogTagBuildersKt.warn(this, "Error occurred while generate XML " + e14);
        }
    }

    public final boolean d() {
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            return false;
        }
        StateFlow<Boolean> coverMainSync = ((CommonSettingsDataSource) this.f14979m.getValue()).getCoverMainSync();
        return coverMainSync != null && coverMainSync.getValue().booleanValue();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14976j;
    }
}
