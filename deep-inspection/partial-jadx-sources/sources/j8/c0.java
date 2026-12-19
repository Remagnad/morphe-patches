package j8;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.util.Base64;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceType;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.source.entity.ShortcutKey;
import com.samsung.android.gtscell.data.FieldName;
import dagger.hilt.android.EntryPointAccessors;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;
import javax.inject.Inject;
import javax.inject.Provider;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements LogTag {

    @Inject
    public Map<String, Provider<PreferenceDataSource>> dataSources;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final XmlSerializer f14901e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14902h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PreferenceDataSource f14903i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f14904j;

    public c0(Context context, XmlSerializer xmlSerializer) {
        gi.k.m(context, "context");
        this.f14901e = xmlSerializer;
        this.f14902h = "ItemBackup";
        this.f14904j = i4.e.n(context, 1);
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        this.dataSources = ((gl.t) ((a0) EntryPointAccessors.fromApplication(applicationContext, a0.class))).l0();
    }

    public static mm.f d(String str) {
        ComponentName componentNameUnflattenFromString;
        if (str != null && (componentNameUnflattenFromString = ComponentName.unflattenFromString(str)) != null) {
            return new mm.f(componentNameUnflattenFromString.getPackageName(), componentNameUnflattenFromString.getClassName());
        }
        return new mm.f("", "");
    }

    public final void a(mm.f fVar, ArrayList arrayList, boolean z2) {
        gi.k.m(fVar, "dbPair");
        gi.k.m(arrayList, FieldName.ITEMS);
        int i6 = b0.f14895a[((HoneySpaceType) fVar.f17966e).ordinal()];
        String strConcat = i6 != 1 ? i6 != 3 ? "" : "appOrder_easy" : ParserConstants.APPS_PARSER_ROOT_TAG;
        if (z2) {
            strConcat = strConcat.concat("_full_sync_backup");
        }
        String str = strConcat;
        XmlSerializer xmlSerializer = this.f14901e;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        ArrayList<z> arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            z zVar = (z) obj;
            if ((zVar.f15132a.getHidden() == HiddenType.XML && zVar.f15132a.getHidden() == HiddenType.TSS) ? false : true) {
                arrayList2.add(obj);
            }
        }
        for (z zVar2 : arrayList2) {
            ItemData itemData = zVar2.f15132a;
            int i10 = b0.f14896b[itemData.getType().ordinal()];
            if (i10 == 1) {
                e(itemData, zVar2.f15133b, 3, z2);
            } else if (i10 == 7) {
                g((SpaceDB) fVar.f17967h, itemData, zVar2.f15133b, 3, z2);
            }
        }
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.endTag(null, str);
        xmlSerializer.text(ParserConstants.NEW_LINE);
        LogTagBuildersKt.info(this, "backupApplistItems:" + arrayList.size() + ", fullSyncPostFix:" + z2);
    }

    public final void b(mm.f fVar, ArrayList arrayList, boolean z2) {
        String strConcat;
        gi.k.m(fVar, "dbPair");
        gi.k.m(arrayList, FieldName.ITEMS);
        int i6 = b0.f14895a[((HoneySpaceType) fVar.f17966e).ordinal()];
        int i10 = 3;
        int i11 = 1;
        if (i6 == 1) {
            Map<String, Provider<PreferenceDataSource>> map = this.dataSources;
            if (map == null) {
                gi.k.Z("dataSources");
                throw null;
            }
            Provider<PreferenceDataSource> provider = map.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
            if (provider == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            PreferenceDataSource preferenceDataSource = provider.get();
            gi.k.l(preferenceDataSource, "requireNotNull(\n        …]\n                ).get()");
            this.f14903i = preferenceDataSource;
            strConcat = ParserConstants.TAG_HOTSEAT;
        } else if (i6 == 2) {
            Map<String, Provider<PreferenceDataSource>> map2 = this.dataSources;
            if (map2 == null) {
                gi.k.Z("dataSources");
                throw null;
            }
            Provider<PreferenceDataSource> provider2 = map2.get(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME);
            if (provider2 == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            PreferenceDataSource preferenceDataSource2 = provider2.get();
            gi.k.l(preferenceDataSource2, "requireNotNull(\n        …]\n                ).get()");
            this.f14903i = preferenceDataSource2;
            strConcat = "hotseat_homeOnly";
        } else if (i6 != 3) {
            strConcat = "";
        } else {
            Map<String, Provider<PreferenceDataSource>> map3 = this.dataSources;
            if (map3 == null) {
                gi.k.Z("dataSources");
                throw null;
            }
            Provider<PreferenceDataSource> provider3 = map3.get(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
            if (provider3 == null) {
                throw new IllegalArgumentException("Required value was null.".toString());
            }
            PreferenceDataSource preferenceDataSource3 = provider3.get();
            gi.k.l(preferenceDataSource3, "requireNotNull(\n        …]\n                ).get()");
            this.f14903i = preferenceDataSource3;
            strConcat = "hotseat_easy";
        }
        if (z2) {
            strConcat = strConcat.concat("_full_sync_backup");
        }
        String str = strConcat;
        XmlSerializer xmlSerializer = this.f14901e;
        String str2 = ParserConstants.NEW_LINE;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        ArrayList<ItemData> arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemData) next).getHidden() != HiddenType.XML) {
                arrayList2.add(next);
            }
        }
        for (ItemData itemData : arrayList2) {
            int i12 = b0.f14896b[itemData.getType().ordinal()];
            if (i12 == i11) {
                str2 = str2;
                e(itemData, itemData.getRank(), 2, z2);
            } else if (i12 == 2) {
                str2 = str2;
                i(ParserConstants.TAG_SHORTCUT, itemData, itemData.getRank(), 2, false, z2);
            } else if (i12 == i10) {
                str2 = str2;
                i(ParserConstants.TAG_DEEP_SHORTCUT, itemData, itemData.getRank(), 2, false, z2);
            } else if (i12 == 4) {
                str2 = str2;
                i("multiPairApps", itemData, itemData.getRank(), 2, true, z2);
            } else if (i12 == 7) {
                g((SpaceDB) fVar.f17967h, itemData, itemData.getRank(), 2, z2);
            }
            str2 = str2;
            xmlSerializer = xmlSerializer;
            i10 = 3;
            i11 = 1;
        }
        String str3 = str2;
        XmlSerializer xmlSerializer2 = xmlSerializer;
        PreferenceDataSource preferenceDataSource4 = this.f14903i;
        if (preferenceDataSource4 == null) {
            gi.k.Z("preference");
            throw null;
        }
        boolean zBooleanValue = preferenceDataSource4.getAppsButton().getValue().booleanValue();
        String str4 = z2 ? "appsbutton_full_sync_backup" : "appsbutton";
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList) {
            if (((ItemData) obj).getHidden() != HiddenType.XML) {
                arrayList3.add(obj);
            }
        }
        int size = arrayList3.size();
        if (zBooleanValue) {
            LogTagBuildersKt.info(this, "backupAppsButton : " + size);
            xmlSerializer2.text(str3);
            xmlSerializer2.startTag(null, str4);
            xmlSerializer2.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(size));
            xmlSerializer2.endTag(null, str4);
        }
        xmlSerializer2.text(str3);
        xmlSerializer2.endTag(null, str);
        xmlSerializer2.text(str3);
        LogTagBuildersKt.info(this, "backupHotseatItems:" + arrayList.size() + ", fullSyncPostFix:" + z2);
    }

    public final void c(mm.f fVar, ArrayList arrayList, boolean z2) {
        String strConcat;
        gi.k.m(fVar, "dbPair");
        gi.k.m(arrayList, FieldName.ITEMS);
        int i6 = b0.f14895a[((HoneySpaceType) fVar.f17966e).ordinal()];
        if (i6 == 1) {
            strConcat = "home";
        } else if (i6 != 2) {
            strConcat = i6 != 3 ? "" : "home_easy";
        } else {
            strConcat = "homeOnly";
        }
        if (z2) {
            strConcat = strConcat.concat("_full_sync_backup");
        }
        String str = strConcat;
        XmlSerializer xmlSerializer = this.f14901e;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        ArrayList<z> arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((z) obj).f15132a.getHidden() != HiddenType.XML) {
                arrayList2.add(obj);
            }
        }
        for (z zVar : arrayList2) {
            ItemData itemData = zVar.f15132a;
            int i10 = b0.f14896b[itemData.getType().ordinal()];
            Object obj2 = fVar.f17967h;
            switch (i10) {
                case 1:
                    e(itemData, zVar.f15133b, 1, z2);
                    break;
                case 2:
                    i(ParserConstants.TAG_SHORTCUT, itemData, zVar.f15133b, 1, false, z2);
                    break;
                case 3:
                    i(ParserConstants.TAG_DEEP_SHORTCUT, itemData, zVar.f15133b, 1, false, z2);
                    break;
                case 4:
                    i("multiPairApps", itemData, zVar.f15133b, 1, true, z2);
                    break;
                case 5:
                    j((SpaceDB) obj2, ParserConstants.TAG_APPWIDGET, itemData, zVar.f15133b, false, z2);
                    break;
                case 6:
                    j((SpaceDB) obj2, "stackedwidget", itemData, zVar.f15133b, true, z2);
                    break;
                case 7:
                    g((SpaceDB) obj2, itemData, zVar.f15133b, 1, z2);
                    break;
            }
        }
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.endTag(null, str);
        xmlSerializer.text(ParserConstants.NEW_LINE);
        LogTagBuildersKt.info(this, "backupWorkspaceItems:" + arrayList.size() + ", fullSyncPostFix:" + z2);
    }

    public final void e(ItemData itemData, int i6, int i10, boolean z2) throws IOException {
        String str = z2 ? "favorite_full_sync_backup" : ParserConstants.TAG_FAVORITE;
        XmlSerializer xmlSerializer = this.f14901e;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        xmlSerializer.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(i6));
        if (i10 == 1) {
            f("x", String.valueOf(itemData.getPositionX()));
            f(ParserConstants.ATTR_Y, String.valueOf(itemData.getPositionY()));
        }
        mm.f fVarD = d(itemData.getComponent());
        f(ParserConstants.ATTR_PACKAGE_NAME, (String) fVarD.f17966e);
        f(ParserConstants.ATTR_CLASS_NAME, (String) fVarD.f17967h);
        if (i10 == 3) {
            xmlSerializer.attribute(null, ParserConstants.ATTR_HIDDEN, String.valueOf(itemData.getHidden().getValue()));
        }
        xmlSerializer.endTag(null, str);
    }

    public final void f(String str, String str2) throws IOException {
        if (str2 == null || str2.length() == 0) {
            return;
        }
        this.f14901e.attribute(null, str, str2);
    }

    public final void g(SpaceDB spaceDB, ItemData itemData, int i6, int i10, boolean z2) throws IOException {
        String str = z2 ? "folder_full_sync_backup" : ParserConstants.TAG_FOLDER;
        XmlSerializer xmlSerializer = this.f14901e;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        xmlSerializer.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(i6));
        if (i10 == 1) {
            xmlSerializer.attribute(null, "x", String.valueOf(itemData.getPositionX()));
            xmlSerializer.attribute(null, ParserConstants.ATTR_Y, String.valueOf(itemData.getPositionY()));
        }
        f("title", itemData.getTitle());
        xmlSerializer.attribute(null, ParserConstants.ATTR_OPTIONS, String.valueOf(itemData.getOptions()));
        xmlSerializer.attribute(null, ParserConstants.ATTR_COLOR, String.valueOf(itemData.getColor()));
        for (ItemData itemData2 : spaceDB.r().g(itemData.getId())) {
            int i11 = b0.f14896b[itemData2.getType().ordinal()];
            if (i11 == 1) {
                e(itemData2, itemData2.getRank(), 4, z2);
            } else if (i11 == 2) {
                i(ParserConstants.TAG_SHORTCUT, itemData2, itemData2.getRank(), 4, false, z2);
            } else if (i11 == 3) {
                i(ParserConstants.TAG_DEEP_SHORTCUT, itemData2, itemData2.getRank(), 4, false, z2);
            } else if (i11 == 4) {
                i("multiPairApps", itemData2, itemData2.getRank(), 4, true, z2);
            }
        }
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.endTag(null, str);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14902h;
    }

    public final void i(String str, ItemData itemData, int i6, int i10, boolean z2, boolean z3) throws IOException {
        boolean z9;
        ShortcutInfo shortcutInfo;
        if (gi.k.d(str, ParserConstants.TAG_DEEP_SHORTCUT)) {
            try {
                Intent uri = Intent.parseUri(itemData.getIntent(), 0);
                ShortcutKey.Companion companion = ShortcutKey.Companion;
                gi.k.l(uri, "shortcutIntent");
                ShortcutKey shortcutKey = companion.getShortcutKey(uri, UserHandleWrapper.INSTANCE.getUserHandle(itemData.getProfileId()));
                if (shortcutKey == null || (shortcutInfo = ((ShortcutDataSource) this.f14904j.getValue()).getShortcutInfo(shortcutKey)) == null) {
                    z9 = true;
                } else if (shortcutInfo.isEnabled()) {
                    z9 = false;
                } else {
                    LogTagBuildersKt.info(this, "shortcutInfo is disabled");
                    z9 = true;
                }
            } catch (URISyntaxException unused) {
                LogTagBuildersKt.info(this, "invalid shortcut intent");
            }
            if (z9) {
                return;
            }
        }
        if (z3) {
            str = str.concat("_full_sync_backup");
        }
        XmlSerializer xmlSerializer = this.f14901e;
        xmlSerializer.text(ParserConstants.NEW_LINE);
        xmlSerializer.startTag(null, str);
        xmlSerializer.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(i6));
        if (i10 == 1) {
            f("x", String.valueOf(itemData.getPositionX()));
            f(ParserConstants.ATTR_Y, String.valueOf(itemData.getPositionY()));
        }
        if (!z2) {
            f("title", itemData.getTitle());
            Bitmap icon = itemData.getIcon();
            if (icon != null) {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                icon.compress(Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                gi.k.l(byteArray, "outputStream.toByteArray()");
                f(ParserConstants.ATTR_ICON, Base64.encodeToString(byteArray, 2));
            }
        }
        String intent = itemData.getIntent();
        if (intent == null) {
            intent = null;
        } else if (z2) {
            if (dn.n.D0(intent, new String[]{";"}).size() == 2) {
                intent = "2;3;0.5;0.5;".concat(intent);
                gi.k.l(intent, "StringBuilder().append(L…)\n            .toString()");
            }
        }
        f("uri", intent);
        f(ParserConstants.ATTR_ICON_PACKAGE, itemData.getIconPackage());
        f(ParserConstants.ATTR_ICON_RESOURCE, itemData.getIconResource());
        xmlSerializer.endTag(null, str);
    }

    public final void j(SpaceDB spaceDB, String str, ItemData itemData, int i6, boolean z2, boolean z3) throws Throwable {
        XmlSerializer xmlSerializer;
        String str2;
        String str3;
        f3.l0 l0Var;
        String strConcat = z3 ? str.concat("_full_sync_backup") : str;
        XmlSerializer xmlSerializer2 = this.f14901e;
        xmlSerializer2.text(ParserConstants.NEW_LINE);
        xmlSerializer2.startTag(null, strConcat);
        xmlSerializer2.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(i6));
        xmlSerializer2.attribute(null, "x", String.valueOf(itemData.getPositionX()));
        xmlSerializer2.attribute(null, ParserConstants.ATTR_Y, String.valueOf(itemData.getPositionY()));
        xmlSerializer2.attribute(null, ParserConstants.ATTR_SPAN_X, String.valueOf(itemData.getSpanX()));
        xmlSerializer2.attribute(null, ParserConstants.ATTR_SPAN_Y, String.valueOf(itemData.getSpanY()));
        if (z2) {
            xmlSerializer2.attribute(null, ParserConstants.ATTR_OPTIONS, String.valueOf(itemData.getOptions()));
            w8.d dVarR = spaceDB.r();
            int id2 = itemData.getId();
            dVarR.getClass();
            f3.l0 l0VarY = f3.l0.Y(1, "SELECT * FROM item WHERE container_type = 2 and container_id = ? ORDER BY rank");
            l0VarY.x(1, id2);
            ((f3.d0) dVarR.f24826a).b();
            Cursor cursorT = zn.a.T((f3.d0) dVarR.f24826a, l0VarY);
            try {
                int iU = xn.s.u(cursorT, "id");
                int iU2 = xn.s.u(cursorT, SALogging.Constants.Detail.KEY_TYPE);
                int iU3 = xn.s.u(cursorT, "title");
                int iU4 = xn.s.u(cursorT, "intent");
                String str4 = strConcat;
                int iU5 = xn.s.u(cursorT, "component");
                int iU6 = xn.s.u(cursorT, "app_widget_id");
                int iU7 = xn.s.u(cursorT, ParserConstants.ATTR_ICON);
                int iU8 = xn.s.u(cursorT, "icon_package");
                int iU9 = xn.s.u(cursorT, "icon_resource");
                int iU10 = xn.s.u(cursorT, ParserConstants.ATTR_OPTIONS);
                int iU11 = xn.s.u(cursorT, ParserConstants.ATTR_COLOR);
                l0Var = l0VarY;
                try {
                    int iU12 = xn.s.u(cursorT, "profile_id");
                    int iU13 = xn.s.u(cursorT, "restored");
                    int iU14 = xn.s.u(cursorT, ParserConstants.ATTR_HIDDEN);
                    int iU15 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_X);
                    int iU16 = xn.s.u(cursorT, ParserConstants.ATTR_SPAN_Y);
                    int iU17 = xn.s.u(cursorT, ExternalMethodEvent.RANK);
                    int iU18 = xn.s.u(cursorT, "item_position");
                    int iU19 = xn.s.u(cursorT, "position_x");
                    int iU20 = xn.s.u(cursorT, "position_y");
                    int iU21 = xn.s.u(cursorT, "container_type");
                    int iU22 = xn.s.u(cursorT, "container_id");
                    int iU23 = xn.s.u(cursorT, "alpha");
                    int iU24 = xn.s.u(cursorT, "scale");
                    int iU25 = xn.s.u(cursorT, "angle");
                    int iU26 = xn.s.u(cursorT, "reference_package_name");
                    int iU27 = xn.s.u(cursorT, "extend_style");
                    int i10 = iU16;
                    ArrayList<ItemData> arrayList = new ArrayList(cursorT.getCount());
                    while (cursorT.moveToNext()) {
                        int i11 = cursorT.getInt(iU);
                        String string = cursorT.isNull(iU2) ? null : cursorT.getString(iU2);
                        ((w8.y) dVarR.f24830e).getClass();
                        ItemType itemTypeH = w8.y.h(string);
                        String string2 = cursorT.isNull(iU3) ? null : cursorT.getString(iU3);
                        String string3 = cursorT.isNull(iU4) ? null : cursorT.getString(iU4);
                        String string4 = cursorT.isNull(iU5) ? null : cursorT.getString(iU5);
                        int i12 = cursorT.getInt(iU6);
                        byte[] blob = cursorT.isNull(iU7) ? null : cursorT.getBlob(iU7);
                        ((oc.a) dVarR.f24831f).getClass();
                        Bitmap bitmapA = oc.a.A(blob);
                        String string5 = cursorT.isNull(iU8) ? null : cursorT.getString(iU8);
                        String string6 = cursorT.isNull(iU9) ? null : cursorT.getString(iU9);
                        int i13 = cursorT.getInt(iU10);
                        int i14 = cursorT.getInt(iU11);
                        int i15 = iU12;
                        int i16 = cursorT.getInt(i15);
                        int i17 = iU13;
                        int i18 = cursorT.getInt(i17);
                        int i19 = iU5;
                        int i20 = iU14;
                        int i21 = cursorT.getInt(i20);
                        ((w8.y) dVarR.f24830e).getClass();
                        HiddenType hiddenTypeG = w8.y.g(i21);
                        int i22 = cursorT.getInt(iU15);
                        int i23 = i10;
                        int i24 = cursorT.getInt(i23);
                        i10 = i23;
                        int i25 = iU17;
                        int i26 = cursorT.getInt(i25);
                        iU17 = i25;
                        iU18 = iU18;
                        String string7 = cursorT.isNull(iU18) ? null : cursorT.getString(iU18);
                        ((w8.y) dVarR.f24830e).getClass();
                        HoneyPositionData honeyPositionDataD = w8.y.d(string7);
                        int i27 = iU19;
                        int i28 = cursorT.getInt(i27);
                        iU19 = i27;
                        int i29 = iU20;
                        int i30 = cursorT.getInt(i29);
                        iU20 = i29;
                        int i31 = iU21;
                        int i32 = cursorT.getInt(i31);
                        iU21 = i31;
                        ((w8.y) dVarR.f24830e).getClass();
                        ContainerType containerTypeE = w8.y.e(i32);
                        int i33 = iU22;
                        int i34 = cursorT.getInt(i33);
                        iU22 = i33;
                        int i35 = iU23;
                        float f10 = cursorT.getFloat(i35);
                        iU23 = i35;
                        int i36 = iU24;
                        float f11 = cursorT.getFloat(i36);
                        iU24 = i36;
                        int i37 = iU25;
                        float f12 = cursorT.getFloat(i37);
                        iU25 = i37;
                        iU26 = iU26;
                        String string8 = cursorT.isNull(iU26) ? null : cursorT.getString(iU26);
                        int i38 = cursorT.getInt(iU27);
                        iU27 = iU27;
                        arrayList.add(new ItemData(i11, itemTypeH, string2, string3, string4, i12, bitmapA, string5, string6, i13, i14, i16, i18, hiddenTypeG, i22, i24, i26, honeyPositionDataD, i28, i30, containerTypeE, i34, f10, f11, f12, string8, i38));
                        iU5 = i19;
                        iU14 = i20;
                        iU12 = i15;
                        iU13 = i17;
                        iU = iU;
                    }
                    cursorT.close();
                    l0Var.Z();
                    for (ItemData itemData2 : arrayList) {
                        mm.f fVarD = d(itemData2.getComponent());
                        xmlSerializer2.text(ParserConstants.NEW_LINE);
                        xmlSerializer2.startTag(null, "internalwidget");
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_SCREEN, String.valueOf(itemData2.getRank()));
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_PACKAGE_NAME, (String) fVarD.f17966e);
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_CLASS_NAME, (String) fVarD.f17967h);
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_SPAN_X, String.valueOf(itemData2.getSpanX()));
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_SPAN_Y, String.valueOf(itemData2.getSpanY()));
                        xmlSerializer2.attribute(null, ParserConstants.ATTR_WIDGET_ID, String.valueOf(itemData2.getAppWidgetId()));
                        xmlSerializer2.endTag(null, "internalwidget");
                    }
                    xmlSerializer = xmlSerializer2;
                    xmlSerializer.text(ParserConstants.NEW_LINE);
                    str3 = str4;
                    str2 = null;
                } catch (Throwable th2) {
                    th = th2;
                    cursorT.close();
                    l0Var.Z();
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                l0Var = l0VarY;
            }
        } else {
            String str5 = strConcat;
            xmlSerializer = xmlSerializer2;
            mm.f fVarD2 = d(itemData.getComponent());
            str2 = null;
            xmlSerializer.attribute(null, ParserConstants.ATTR_PACKAGE_NAME, (String) fVarD2.f17966e);
            xmlSerializer.attribute(null, ParserConstants.ATTR_CLASS_NAME, (String) fVarD2.f17967h);
            xmlSerializer.attribute(null, ParserConstants.ATTR_WIDGET_ID, String.valueOf(itemData.getAppWidgetId()));
            str3 = str5;
        }
        xmlSerializer.endTag(str2, str3);
    }
}
