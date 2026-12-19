package j8;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.XmlResourceParser;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Bundle;
import android.os.Process;
import android.os.UserHandle;
import android.util.Base64;
import com.google.gson.reflect.TypeToken;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyPositionData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.database.entity.DenyIconData;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.PackageSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconState;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public class e0 implements LogTag {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static HashMap f14936o = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14937e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f14938h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f14939i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final List f14940j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final mm.j f14941k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f14942l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final mm.j f14943m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f14944n;

    public e0(Context context) {
        gi.k.m(context, "context");
        this.f14937e = context;
        this.f14938h = "ItemRestoreParser";
        this.f14939i = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
        f3.b0 b0VarR = k9.c.r(context, SpaceDB.class, "OneUI.db");
        b0VarR.b();
        SpaceDB spaceDB = (SpaceDB) b0VarR.a();
        f3.b0 b0VarR2 = k9.c.r(context, SpaceDB.class, "HomeOnly.db");
        b0VarR2.b();
        SpaceDB spaceDB2 = (SpaceDB) b0VarR2.a();
        f3.b0 b0VarR3 = k9.c.r(context, SpaceDB.class, "Easy.db");
        b0VarR3.b();
        this.f14940j = uh.a.P(spaceDB, spaceDB2, (SpaceDB) b0VarR3.a());
        this.f14941k = gi.k.G(new d0(this, 1));
        this.f14942l = gi.k.G(new d0(this, 0));
        this.f14943m = gi.k.G(new d0(this, 2));
        this.f14944n = BnrUtils.INSTANCE.isFirstRestore(context);
    }

    public static float b(XmlResourceParser xmlResourceParser, String str) {
        String attributeValue = xmlResourceParser.getAttributeValue("http://schemas.android.com/apk/res-auto/com.android.launcher3", str);
        if (attributeValue != null) {
            return Float.parseFloat(attributeValue);
        }
        return 0.0f;
    }

    public static int c(e0 e0Var, XmlPullParser xmlPullParser, String str) {
        e0Var.getClass();
        gi.k.m(xmlPullParser, "<this>");
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (attributeValue != null) {
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException unused) {
            }
        }
        return 0;
    }

    public static int d(SpaceDB spaceDB) {
        w8.d dVarR = spaceDB.r();
        dVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT max(id) FROM item_group");
        ((f3.d0) dVarR.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVarR.f24826a, l0VarY);
        try {
            return cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public static int e(SpaceDB spaceDB) {
        w8.d dVarR = spaceDB.r();
        dVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT max(id) FROM item");
        ((f3.d0) dVarR.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVarR.f24826a, l0VarY);
        try {
            return cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public static int f(SpaceDB spaceDB) {
        w8.d dVarR = spaceDB.r();
        dVarR.getClass();
        f3.l0 l0VarY = f3.l0.Y(0, "SELECT max(id) FROM multi_display_position");
        ((f3.d0) dVarR.f24826a).b();
        Cursor cursorT = zn.a.T((f3.d0) dVarR.f24826a, l0VarY);
        try {
            return cursorT.moveToFirst() ? cursorT.getInt(0) : 0;
        } finally {
            cursorT.close();
            l0VarY.Z();
        }
    }

    public static String h(e0 e0Var, XmlPullParser xmlPullParser, String str) {
        e0Var.getClass();
        gi.k.m(xmlPullParser, "<this>");
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        return attributeValue != null ? attributeValue : "";
    }

    public static void r(ItemGroupData itemGroupData, XmlResourceParser xmlResourceParser) {
        itemGroupData.setPositionData(new HoneyPositionData(b(xmlResourceParser, ExternalMethodEvent.POSITION_X), b(xmlResourceParser, ExternalMethodEvent.POSITION_Y), b(xmlResourceParser, "width"), b(xmlResourceParser, "height"), b(xmlResourceParser, "marginLeft"), b(xmlResourceParser, "marginTop"), b(xmlResourceParser, "marginRight"), b(xmlResourceParser, "marginBottom"), 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 0.0f, 65280, (kotlin.jvm.internal.f) null));
    }

    public final void a() {
        for (SpaceDB spaceDB : this.f14940j) {
            if (!spaceDB.r().d().isEmpty()) {
                w8.d dVarR = spaceDB.r();
                ((f3.d0) dVarR.f24826a).b();
                k.d dVar = (k.d) dVarR.f24834i;
                k3.j jVarC = dVar.c();
                ((f3.d0) dVarR.f24826a).c();
                try {
                    jVarC.l();
                    ((f3.d0) dVarR.f24826a).p();
                    ((f3.d0) dVarR.f24826a).l();
                    dVar.h(jVarC);
                    w8.d dVarR2 = spaceDB.r();
                    ((f3.d0) dVarR2.f24826a).b();
                    k.d dVar2 = (k.d) dVarR2.f24835j;
                    k3.j jVarC2 = dVar2.c();
                    ((f3.d0) dVarR2.f24826a).c();
                    try {
                        jVarC2.l();
                        ((f3.d0) dVarR2.f24826a).p();
                        ((f3.d0) dVarR2.f24826a).l();
                        dVar2.h(jVarC2);
                        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                            w8.d dVarR3 = spaceDB.r();
                            ((f3.d0) dVarR3.f24826a).b();
                            k.d dVar3 = (k.d) dVarR3.f24836k;
                            k3.j jVarC3 = dVar3.c();
                            ((f3.d0) dVarR3.f24826a).c();
                            try {
                                jVarC3.l();
                                ((f3.d0) dVarR3.f24826a).p();
                                ((f3.d0) dVarR3.f24826a).l();
                                dVar3.h(jVarC3);
                            } catch (Throwable th2) {
                                ((f3.d0) dVarR3.f24826a).l();
                                dVar3.h(jVarC3);
                                throw th2;
                            }
                        } else {
                            continue;
                        }
                    } catch (Throwable th3) {
                        ((f3.d0) dVarR2.f24826a).l();
                        dVar2.h(jVarC2);
                        throw th3;
                    }
                } catch (Throwable th4) {
                    ((f3.d0) dVarR.f24826a).l();
                    dVar.h(jVarC);
                    throw th4;
                }
            }
        }
    }

    public final SpaceDB g(h0 h0Var) {
        int iOrdinal = h0Var.ordinal();
        List list = this.f14940j;
        if (iOrdinal == 0) {
            return (SpaceDB) list.get(0);
        }
        if (iOrdinal == 1) {
            return (SpaceDB) list.get(1);
        }
        if (iOrdinal == 2) {
            return (SpaceDB) list.get(2);
        }
        throw new androidx.fragment.app.y();
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f14938h;
    }

    public final ItemData i(int i6, int i10, XmlPullParser xmlPullParser, boolean z2) {
        ItemData itemDataJ = j(i6, i10, xmlPullParser, z2);
        itemDataJ.setRank(c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        itemDataJ.setContainerType(ContainerType.FOLDER);
        return itemDataJ;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x012a  */
    /* JADX WARN: Code duplicated, block: B:29:0x016a  */
    public final ItemData j(int i6, int i10, XmlPullParser xmlPullParser, boolean z2) {
        mm.f fVar;
        String label;
        Bitmap bitmap;
        int iIntValue;
        String strH = h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME);
        String strH2 = h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME);
        int state = IconState.NONE.getState();
        ComponentName componentName = new ComponentName(strH, strH2);
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        mm.j jVar = this.f14941k;
        boolean z3 = false;
        ComponentKey componentKey = null;
        for (ComponentKey componentKey2 : ((HoneySystemSource) jVar.getValue()).getPackageSource().getActivityList()) {
            gi.k.l(userHandleMyUserHandle, "user");
            if (componentKey2.equalsTo(componentName, userHandleMyUserHandle)) {
                z3 = true;
            }
            String packageName = componentName.getPackageName();
            gi.k.l(packageName, "componentName.packageName");
            if (componentKey2.equalsTo(packageName, userHandleMyUserHandle)) {
                componentKey = componentKey2;
            }
        }
        if (z3) {
            fVar = new mm.f(componentName, Integer.valueOf(state));
        } else {
            if (!z2) {
                PackageSource packageSource = ((HoneySystemSource) jVar.getValue()).getPackageSource();
                gi.k.l(userHandleMyUserHandle, "user");
                if (packageSource.isComponentExist(new ComponentKey(componentName, userHandleMyUserHandle))) {
                    fVar = new mm.f(componentName, Integer.valueOf(state));
                }
            }
            if (componentKey != null) {
                LogTagBuildersKt.infoToFile$default(this, this.f14937e, this.f14939i, "Only packageName matched - " + componentKey, null, 8, null);
                fVar = new mm.f(componentKey.getComponentName(), Integer.valueOf(state));
            } else {
                LogTagBuildersKt.warn(this, "Application not found: " + componentName + "}");
                HashMap map = f14936o;
                UserHandle userHandleMyUserHandle2 = Process.myUserHandle();
                gi.k.l(userHandleMyUserHandle2, "myUserHandle()");
                Integer num = (Integer) map.get(new ComponentKey(componentName, userHandleMyUserHandle2));
                if (num == null) {
                    iIntValue = IconState.SMARTSWITCH_RESTORED.getState();
                    LogTagBuildersKt.infoToFile$default(this, this.f14937e, this.f14939i, "set SmartSwitch restored flag. " + componentName, null, 8, null);
                } else {
                    iIntValue = num.intValue();
                    LogTagBuildersKt.infoToFile$default(this, this.f14937e, this.f14939i, "Set DenyList restored flag. " + componentName + ",appStoreFlag :" + num, null, 8, null);
                }
                fVar = new mm.f(componentName, Integer.valueOf(iIntValue));
            }
        }
        ComponentName componentName2 = (ComponentName) fVar.f17966e;
        int iIntValue2 = ((Number) fVar.f17967h).intValue();
        if (IconState.Companion.isDenyIconState(iIntValue2)) {
            DenyIconDataSource denyIconDataSource = (DenyIconDataSource) this.f14942l.getValue();
            String strFlattenToShortString = componentName2.flattenToShortString();
            gi.k.l(strFlattenToShortString, "componentName.flattenToShortString()");
            DenyIconData denyIconData = denyIconDataSource.getDenyIconData(strFlattenToShortString);
            if (denyIconData != null) {
                Bitmap icon = denyIconData.getIcon();
                label = denyIconData.getLabel();
                bitmap = icon;
            } else {
                label = null;
                bitmap = null;
            }
        } else {
            label = null;
            bitmap = null;
        }
        return new ItemData(i6, ItemType.APP, label, null, componentName2.flattenToShortString(), 0, bitmap, null, null, 0, 0, 0, iIntValue2, null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, i10, 0.0f, 0.0f, 0.0f, null, 0, 131067816, null);
    }

    public final ItemData l(XmlPullParser xmlPullParser, int i6, int i10) {
        return new ItemData(i6, ItemType.FOLDER, h(this, xmlPullParser, "title"), null, null, 0, null, null, null, c(this, xmlPullParser, ParserConstants.ATTR_OPTIONS), c(this, xmlPullParser, ParserConstants.ATTR_COLOR), 0, 0, null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, i10, 0.0f, 0.0f, 0.0f, null, 0, 131070456, null);
    }

    public final ItemData m(XmlPullParser xmlPullParser, int i6, int i10) {
        ItemData itemDataN = n(xmlPullParser, i6, i10);
        itemDataN.setRank(c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        itemDataN.setContainerType(ContainerType.FOLDER);
        return itemDataN;
    }

    public final ItemData n(XmlPullParser xmlPullParser, int i6, int i10) {
        String strH = h(this, xmlPullParser, "uri");
        if (dn.n.D0(strH, new String[]{";"}).size() == 2) {
            strH = "2;3;0.5;0.5;".concat(strH);
            gi.k.l(strH, "StringBuilder().append(L…)\n            .toString()");
        }
        return new ItemData(i6, ItemType.PAIR_APPS, null, strH, null, 0, null, null, null, 0, 0, 0, (this.f14944n ? IconState.SMARTSWITCH_RESTORED : IconState.NONE).getState(), null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, i10, 0.0f, 0.0f, 0.0f, null, 0, 131067892, null);
    }

    public final ItemData o(int i6, int i10, XmlPullParser xmlPullParser, boolean z2) {
        ItemData itemDataP = p(i6, i10, xmlPullParser, z2);
        itemDataP.setRank(c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        itemDataP.setContainerType(ContainerType.FOLDER);
        return itemDataP;
    }

    /* JADX WARN: Code duplicated, block: B:42:0x008c  */
    /* JADX WARN: Code duplicated, block: B:59:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:62:0x00c4  */
    /* JADX WARN: Code duplicated, block: B:66:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:69:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:71:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:72:0x00de  */
    /* JADX WARN: Code duplicated, block: B:74:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:75:0x00eb  */
    public final ItemData p(int i6, int i10, XmlPullParser xmlPullParser, boolean z2) {
        String strH;
        byte[] bArrDecode;
        Bitmap bitmapDecodeByteArray;
        Bitmap bitmap;
        boolean z3;
        PackageManager packageManager;
        String strH2 = h(this, xmlPullParser, "uri");
        Intent uri = strH2.length() == 0 ? null : Intent.parseUri(strH2, 0);
        if (uri != null) {
            if (gi.k.d(uri.getAction(), "android.intent.action.MAIN") && uri.getComponent() != null && uri.getCategories() != null && uri.getCategories().size() == 1 && (uri.hasCategory("android.intent.category.LAUNCHER") || uri.hasCategory("android.intent.category.INFO"))) {
                String dataString = uri.getDataString();
                if (dataString == null || dataString.length() == 0) {
                    Bundle extras = uri.getExtras();
                    if (extras != null) {
                        Set<String> setKeySet = extras.keySet();
                        gi.k.l(setKeySet, "keys");
                        if (setKeySet.size() != 1 || (!setKeySet.contains("profile") && !setKeySet.contains("shortcut.ICON_WITHOUT_TRAY"))) {
                            z3 = false;
                        }
                    }
                    z3 = true;
                } else {
                    z3 = false;
                }
            } else {
                z3 = false;
            }
            if (z3 && (packageManager = this.f14937e.getPackageManager()) != null) {
                packageManager.resolveActivity(uri, 0);
            }
        }
        String strH3 = h(this, xmlPullParser, ParserConstants.ATTR_ICON_PACKAGE);
        String strH4 = h(this, xmlPullParser, ParserConstants.ATTR_ICON_RESOURCE);
        boolean z9 = strH3.length() == 0;
        boolean z10 = this.f14944n;
        if (!z9) {
            if (strH4.length() == 0) {
                if (z2) {
                }
                strH = h(this, xmlPullParser, ParserConstants.ATTR_ICON);
                if (uri == null) {
                    bArrDecode = null;
                } else {
                    uri.putExtra("shortcut.ICON_WITHOUT_TRAY", true);
                    if (strH.length() == 0) {
                        bArrDecode = null;
                    } else {
                        bArrDecode = Base64.decode(strH, 2);
                    }
                }
                if (bArrDecode != null) {
                    bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                } else {
                    bitmapDecodeByteArray = null;
                }
                bitmap = bitmapDecodeByteArray;
            } else {
                bitmap = null;
            }
        } else if (z2 || z10) {
            strH = h(this, xmlPullParser, ParserConstants.ATTR_ICON);
            if (uri == null) {
                bArrDecode = null;
            } else {
                uri.putExtra("shortcut.ICON_WITHOUT_TRAY", true);
                if (strH.length() == 0) {
                    bArrDecode = null;
                } else {
                    bArrDecode = Base64.decode(strH, 2);
                }
            }
            if (bArrDecode != null) {
                bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
            } else {
                bitmapDecodeByteArray = null;
            }
            bitmap = bitmapDecodeByteArray;
        } else {
            bitmap = null;
        }
        return new ItemData(i6, z2 ? ItemType.DEEP_SHORTCUT : ItemType.SHORTCUT, h(this, xmlPullParser, "title"), uri != null ? uri.toUri(0) : null, null, 0, bitmap, strH3, strH4, 0, 0, 0, (z10 ? IconState.SMARTSWITCH_RESTORED : IconState.NONE).getState(), null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, i10, 0.0f, 0.0f, 0.0f, null, 0, 131067440, null);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:33:0x00ee  */
    /* JADX WARN: Code duplicated, block: B:35:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:36:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:42:0x010c A[LOOP:1: B:40:0x0106->B:42:0x010c, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:46:0x0142  */
    /* JADX WARN: Code duplicated, block: B:48:0x014d  */
    /* JADX WARN: Code duplicated, block: B:49:0x014f  */
    /* JADX WARN: Code duplicated, block: B:55:0x0160 A[LOOP:3: B:53:0x015a->B:55:0x0160, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:59:0x018a A[LOOP:4: B:57:0x0184->B:59:0x018a, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:61:0x01a5  */
    /* JADX WARN: Code duplicated, block: B:69:0x00fe A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:71:0x00e8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:74:0x0152 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x013c A[SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:59:0x018a, please report this as an issue */
    public final void q(String str) {
        boolean z2;
        DenyIconDataSource denyIconDataSource;
        ArrayList<k8.a> arrayList;
        HashMap map;
        UserHandle userHandleMyUserHandle;
        ArrayList<k8.a> arrayList2;
        Iterator it;
        boolean z3;
        boolean z9;
        k8.b bVar = new k8.b(str, (HoneySystemSource) this.f14941k.getValue(), (DenyIconDataSource) this.f14942l.getValue());
        String strM = com.honeyspace.ui.common.parser.a.m(new StringBuilder(), bVar.f16189j, "DENYLIST.json");
        if (new File(strM).exists()) {
            try {
                BufferedReader bufferedReaderNewBufferedReader = Files.newBufferedReader(Paths.get(strM, new String[0]));
                try {
                    com.google.gson.p pVar = (com.google.gson.p) new com.google.gson.j().b(bufferedReaderNewBufferedReader, TypeToken.get(new TypeToken<com.google.gson.p>() { // from class: com.honeyspace.core.bnr.denylist.DenyListRestore$parseJsonArray$1$jsonObject$1
                    }.getType()));
                    if (pVar == null) {
                        k9.c.l(bufferedReaderNewBufferedReader, null);
                    } else {
                        com.google.gson.l<com.google.gson.m> lVar = (com.google.gson.l) pVar.f5798e.get("DENYLIST");
                        gi.k.l(lVar, "jsonObject.getAsJsonArray(JSON_OBJECT_NAME)");
                        for (com.google.gson.m mVar : lVar) {
                            mVar.getClass();
                            if (!(mVar instanceof com.google.gson.p)) {
                                throw new IllegalStateException("Not a JSON Object: " + mVar);
                            }
                            bVar.a((com.google.gson.p) mVar);
                            LogTagBuildersKt.warn(bVar, "Can't open DENYLIST.json file : " + e.getMessage());
                        }
                        k9.c.l(bufferedReaderNewBufferedReader, null);
                        z2 = true;
                    }
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(bufferedReaderNewBufferedReader, th2);
                        throw th3;
                    }
                }
            } catch (IOException e3) {
                LogTagBuildersKt.warn(bVar, "Can't open DENYLIST.json file : " + e3.getMessage());
            }
            if (z2) {
                LogTagBuildersKt.info(this, "No DenyList items");
                return;
            }
            LogTagBuildersKt.info(bVar, "clearAndAddDenyIconToDb");
            denyIconDataSource = bVar.f16187h;
            denyIconDataSource.clearDenyListIconDb();
            ArrayList arrayList3 = bVar.f16190k;
            arrayList = new ArrayList();
            for (Object obj : arrayList3) {
                if (((k8.a) obj).f16184k != null) {
                    z9 = true;
                } else {
                    z9 = false;
                }
                if (z9) {
                    arrayList.add(obj);
                }
            }
            for (k8.a aVar : arrayList) {
                String strFlattenToShortString = aVar.f16180e.flattenToShortString();
                gi.k.l(strFlattenToShortString, "info.componentName.flattenToShortString()");
                denyIconDataSource.addDenyListIconToDb(new DenyIconData(strFlattenToShortString, aVar.f16184k, aVar.f16181h));
            }
            map = new HashMap();
            userHandleMyUserHandle = Process.myUserHandle();
            arrayList2 = new ArrayList();
            for (Object obj2 : arrayList3) {
                if (((k8.a) obj2).f16184k != null) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                if (z3) {
                    arrayList2.add(obj2);
                }
            }
            for (k8.a aVar2 : arrayList2) {
                ComponentName componentName = aVar2.f16180e;
                gi.k.l(userHandleMyUserHandle, "userHandle");
                map.put(new ComponentKey(componentName, userHandleMyUserHandle), Integer.valueOf(aVar2.f16185l));
            }
            it = map.keySet().iterator();
            while (it.hasNext()) {
                LogTagBuildersKt.info(this, "parseAndGetDenyListItems : " + ((ComponentKey) it.next()));
            }
            f14936o = map;
        }
        LogTagBuildersKt.warn(bVar, strM + " file is not exist.");
        z2 = false;
        if (z2) {
            LogTagBuildersKt.info(this, "No DenyList items");
            return;
        }
        LogTagBuildersKt.info(bVar, "clearAndAddDenyIconToDb");
        denyIconDataSource = bVar.f16187h;
        denyIconDataSource.clearDenyListIconDb();
        ArrayList arrayList4 = bVar.f16190k;
        arrayList = new ArrayList();
        while (r4.hasNext()) {
            if (((k8.a) obj).f16184k != null) {
                z9 = true;
            } else {
                z9 = false;
            }
            if (z9) {
                arrayList.add(obj);
            }
        }
        while (r1.hasNext()) {
            String strFlattenToShortString2 = aVar.f16180e.flattenToShortString();
            gi.k.l(strFlattenToShortString2, "info.componentName.flattenToShortString()");
            denyIconDataSource.addDenyListIconToDb(new DenyIconData(strFlattenToShortString2, aVar.f16184k, aVar.f16181h));
        }
        map = new HashMap();
        userHandleMyUserHandle = Process.myUserHandle();
        arrayList2 = new ArrayList();
        while (r0.hasNext()) {
            if (((k8.a) obj2).f16184k != null) {
                z3 = true;
            } else {
                z3 = false;
            }
            if (z3) {
                arrayList2.add(obj2);
            }
        }
        while (r0.hasNext()) {
            ComponentName componentName2 = aVar2.f16180e;
            gi.k.l(userHandleMyUserHandle, "userHandle");
            map.put(new ComponentKey(componentName2, userHandleMyUserHandle), Integer.valueOf(aVar2.f16185l));
        }
        it = map.keySet().iterator();
        while (it.hasNext()) {
            LogTagBuildersKt.info(this, "parseAndGetDenyListItems : " + ((ComponentKey) it.next()));
        }
        f14936o = map;
    }

    public final ComponentName s(String str, String str2) {
        ComponentName componentName = new ComponentName(str, str2);
        UserHandle userHandleMyUserHandle = Process.myUserHandle();
        boolean z2 = false;
        ComponentKey componentKey = null;
        for (ComponentKey componentKey2 : ((HoneySystemSource) this.f14941k.getValue()).getPackageSource().getActivityList()) {
            gi.k.l(userHandleMyUserHandle, "user");
            if (componentKey2.equalsTo(componentName, userHandleMyUserHandle)) {
                z2 = true;
            }
            if (componentKey2.equalsTo(str, userHandleMyUserHandle)) {
                componentKey = componentKey2;
            }
        }
        return (z2 || componentKey == null) ? componentName : componentKey.getComponentName();
    }

    public final void t(SpaceDB spaceDB, int i6) throws Throwable {
        spaceDB.r().m(new ItemGroupData(i6, HoneyType.FINDER.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32696, null));
        ArrayList arrayListC = spaceDB.r().c();
        Context context = this.f14937e;
        XmlResourceParser xml = context.getResources().getXml(context.getResources().getIdentifier(ParserConstants.SPACE_LAYOUT, "xml", context.getPackageName()));
        try {
            int depth = xml.getDepth();
            while (true) {
                int next = xml.next();
                if ((next == 3 && xml.getDepth() <= depth) || next == 1) {
                    return;
                }
                if (next == 2) {
                    ArrayList<DisplayType> arrayListQ = uh.a.Q(DisplayType.MAIN);
                    if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                        arrayListQ.add(DisplayType.COVER);
                    }
                    for (DisplayType displayType : arrayListQ) {
                        ArrayList arrayList = new ArrayList();
                        for (Object obj : arrayListC) {
                            ItemGroupData itemGroupData = (ItemGroupData) obj;
                            if (gi.k.d(itemGroupData.getType(), xml.getName()) && itemGroupData.getDisplayType() == displayType) {
                                arrayList.add(obj);
                            }
                        }
                        List listW0 = nm.m.W0(arrayList);
                        if (!listW0.isEmpty()) {
                            r((ItemGroupData) listW0.get(0), xml);
                            spaceDB.r().p((ItemGroupData) listW0.get(0));
                        }
                    }
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during setup layout : " + e3);
        } catch (XmlPullParserException e10) {
            LogTagBuildersKt.warn(this, "Error occurred during setup layout : " + e10);
        }
    }
}
