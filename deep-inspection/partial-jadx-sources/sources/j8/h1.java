package j8;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.IconState;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class h1 extends e0 {
    public int A;
    public int B;
    public String C;
    public int D;
    public int E;
    public int F;
    public int G;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final DisplayType f14988p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HashMap f14989q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f14990r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final g1 f14991s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public SpaceDB f14992t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f14993u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f14994v;
    public final ArrayList w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f14995x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f14996y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f14997z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h1(Context context, DisplayType displayType, HashMap map) {
        super(context);
        gi.k.m(context, "context");
        this.f14988p = displayType;
        this.f14989q = map;
        this.f14990r = "WorkspaceItemRestoreParser";
        this.f14991s = new g1(context, displayType);
        this.f14993u = new ArrayList();
        this.w = new ArrayList();
        this.f14997z = -1;
        this.A = -1;
        this.B = -1;
        this.C = "";
        this.D = -1;
        this.E = -1;
        this.F = -1;
        this.G = -1;
    }

    public final ComponentName A(String str, String str2) {
        if (str.length() == 0) {
            return null;
        }
        if (str2.length() == 0) {
            return null;
        }
        ComponentName componentName = new ComponentName(str, str2);
        PackageManager packageManager = this.f14937e.getPackageManager();
        try {
            packageManager.getReceiverInfo(componentName, 0);
            return componentName;
        } catch (Exception unused) {
            ComponentName componentName2 = new ComponentName(packageManager.currentToCanonicalPackageNames(new String[]{str})[0], str2);
            try {
                packageManager.getReceiverInfo(componentName2, 0);
                return componentName2;
            } catch (Exception unused2) {
                return new ComponentName(str, str2);
            }
        }
    }

    public final void B(int i6, boolean z2) throws Throwable {
        int iD;
        DisplayType displayType = DisplayType.MAIN;
        DisplayType displayType2 = this.f14988p;
        if (displayType2 == displayType) {
            SpaceDB spaceDB = this.f14992t;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().m(new ItemGroupData(1, HoneyType.HOME_SCREEN.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32696, null));
            iD = 1;
        } else {
            SpaceDB spaceDB2 = this.f14992t;
            if (spaceDB2 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            iD = e0.d(spaceDB2);
        }
        int i10 = iD + 1;
        SpaceDB spaceDB3 = this.f14992t;
        if (spaceDB3 == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB3.r().m(new ItemGroupData(i10, HoneyType.WORKSPACE.getType(), 1, null, 0, 0, 0, this.f14988p, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
        ArrayList arrayList = this.f14993u;
        arrayList.clear();
        int i11 = 0;
        int i12 = i10;
        while (i11 < i6) {
            int i13 = i12 + 1;
            SpaceDB spaceDB4 = this.f14992t;
            if (spaceDB4 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB4.r().m(new ItemGroupData(i13, HoneyType.PAGE.getType(), i10, null, 0, 0, i11, this.f14988p, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
            arrayList.add(Integer.valueOf(i13));
            i11++;
            i12 = i13;
        }
        int i14 = i12 + 1;
        SpaceDB spaceDB5 = this.f14992t;
        if (spaceDB5 == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB5.r().m(new ItemGroupData(i14, HoneyType.HOTSEAT.getType(), 1, null, 0, 0, 0, this.f14988p, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
        if (z2) {
            if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || displayType2 == DisplayType.COVER) {
                SpaceDB spaceDB6 = this.f14992t;
                if (spaceDB6 != null) {
                    t(spaceDB6, i14 + 1);
                } else {
                    gi.k.Z("spaceDB");
                    throw null;
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0043  */
    public final MultiDisplayPosition C(ItemData itemData, int i6) {
        boolean z2;
        if (i6 == 0) {
            this.F = itemData.getContainerId();
            if (itemData.getContainerId() == -1 || itemData.getContainerType() != ContainerType.FOLDER) {
                z2 = true;
            } else {
                SpaceDB spaceDB = this.f14992t;
                if (spaceDB == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                if (gi.k.d(spaceDB.r().h(itemData.getContainerId()).getTitle(), this.C)) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            }
            if (z2) {
                int i10 = this.f14994v + 1;
                this.f14994v = i10;
                ItemData itemData2 = new ItemData(i10, ItemType.FOLDER, this.C, null, null, 0, null, null, null, this.E, this.D, 0, 0, null, 0, 0, 0, null, 0, 0, null, this.G, 0.0f, 0.0f, 0.0f, null, 0, 132119032, null);
                SpaceDB spaceDB2 = this.f14992t;
                if (spaceDB2 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                spaceDB2.r().l(itemData2);
                LogTagBuildersKt.info(this, "[addFolderForMainDisplay] " + itemData2);
                this.F = this.f14994v;
            }
            int i11 = this.f14996y + 1;
            this.f14996y = i11;
            MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(i11, this.F, this.f14988p, ContainerType.ITEM_GROUP, ((Number) this.f14993u.get(this.f14997z)).intValue(), this.A, this.B, 0, 128, null);
            SpaceDB spaceDB3 = this.f14992t;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB3.r().n(multiDisplayPosition);
            LogTagBuildersKt.info(this, "[addFolderMultiDisplayPosition] " + multiDisplayPosition);
        }
        itemData.setContainerId(this.F);
        ContainerType containerType = ContainerType.FOLDER;
        itemData.setContainerType(containerType);
        itemData.setRank(i6);
        itemData.setPositionX(-1);
        itemData.setPositionY(-1);
        SpaceDB spaceDB4 = this.f14992t;
        if (spaceDB4 == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB4.r().o(itemData);
        int i12 = this.f14996y + 1;
        this.f14996y = i12;
        return new MultiDisplayPosition(i12, itemData.getId(), this.f14988p, containerType, this.F, 0, 0, i6, 96, null);
    }

    public final MultiDisplayPosition D(ItemData itemData, XmlPullParser xmlPullParser) {
        int i6 = this.f14996y + 1;
        this.f14996y = i6;
        int id2 = itemData.getId();
        DisplayType displayType = this.f14988p;
        ContainerType containerType = ContainerType.ITEM_GROUP;
        MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(i6, id2, displayType, containerType, ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue(), e0.c(this, xmlPullParser, "x"), e0.c(this, xmlPullParser, ParserConstants.ATTR_Y), 0, 128, null);
        if (itemData.getContainerType() == ContainerType.FOLDER) {
            itemData.setContainerId(this.G);
            itemData.setContainerType(containerType);
            itemData.setRank(-1);
            SpaceDB spaceDB = this.f14992t;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().o(itemData);
        }
        return multiDisplayPosition;
    }

    /* JADX WARN: Code duplicated, block: B:115:0x0199 A[Catch: IOException -> 0x01e0, XmlPullParserException -> 0x01f1, TryCatch #2 {IOException -> 0x01e0, XmlPullParserException -> 0x01f1, blocks: (B:56:0x00d8, B:57:0x00dc, B:59:0x00e3, B:64:0x00ee, B:66:0x0108, B:67:0x0111, B:71:0x0121, B:72:0x0125, B:74:0x012a, B:77:0x0132, B:78:0x0137, B:92:0x015c, B:81:0x013f, B:84:0x0146, B:85:0x014a, B:88:0x0151, B:89:0x0155, B:117:0x019e, B:124:0x01b3, B:127:0x01bd, B:128:0x01c2, B:131:0x01cc, B:132:0x01d1, B:135:0x01db, B:94:0x0162, B:95:0x0166, B:97:0x016a, B:100:0x0171, B:101:0x0175, B:115:0x0199, B:104:0x017c, B:107:0x0183, B:108:0x0187, B:111:0x018e, B:112:0x0192), top: B:144:0x00d8 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x015c A[Catch: IOException -> 0x01e0, XmlPullParserException -> 0x01f1, TryCatch #2 {IOException -> 0x01e0, XmlPullParserException -> 0x01f1, blocks: (B:56:0x00d8, B:57:0x00dc, B:59:0x00e3, B:64:0x00ee, B:66:0x0108, B:67:0x0111, B:71:0x0121, B:72:0x0125, B:74:0x012a, B:77:0x0132, B:78:0x0137, B:92:0x015c, B:81:0x013f, B:84:0x0146, B:85:0x014a, B:88:0x0151, B:89:0x0155, B:117:0x019e, B:124:0x01b3, B:127:0x01bd, B:128:0x01c2, B:131:0x01cc, B:132:0x01d1, B:135:0x01db, B:94:0x0162, B:95:0x0166, B:97:0x016a, B:100:0x0171, B:101:0x0175, B:115:0x0199, B:104:0x017c, B:107:0x0183, B:108:0x0187, B:111:0x018e, B:112:0x0192), top: B:144:0x00d8 }] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void E(XmlPullParser xmlPullParser, int i6, h0 h0Var, boolean z2) throws Throwable {
        int iE;
        ItemGroupData itemGroupData;
        if (!z2 && gi.k.d(this.f14989q.get(h0Var), Boolean.TRUE)) {
            return;
        }
        this.f14992t = g(h0Var);
        h0 h0Var2 = h0.HOME_ONLY;
        B(i6, h0Var == h0Var2);
        DisplayType displayType = DisplayType.MAIN;
        DisplayType displayType2 = this.f14988p;
        if (displayType2 == displayType) {
            iE = 0;
        } else {
            SpaceDB spaceDB = this.f14992t;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            iE = e0.e(spaceDB);
        }
        this.f14994v = iE;
        if (h0Var == h0Var2 && displayType2 == DisplayType.COVER) {
            this.f14995x = true;
            SpaceDB spaceDB2 = this.f14992t;
            if (spaceDB2 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            ArrayList arrayListD = spaceDB2.r().d();
            ArrayList arrayList = new ArrayList();
            for (Object obj : arrayListD) {
                ItemData itemData = (ItemData) obj;
                if ((itemData.getType() == ItemType.WIDGET || itemData.getType() == ItemType.STACKED_WIDGET) ? false : true) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.w.add((ItemData) it.next());
            }
            SpaceDB spaceDB3 = this.f14992t;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            ArrayList arrayListC = spaceDB3.r().c();
            ListIterator listIterator = arrayListC.listIterator(arrayListC.size());
            do {
                if (!listIterator.hasPrevious()) {
                    throw new NoSuchElementException("List contains no element matching the predicate.");
                }
                itemGroupData = (ItemGroupData) listIterator.previous();
            } while (!(itemGroupData.getContainerId() == 2));
            this.G = itemGroupData.getId();
        } else {
            this.f14995x = false;
        }
        try {
            int depth = xmlPullParser.getDepth();
            while (true) {
                int next = xmlPullParser.next();
                if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                    return;
                }
                if (next == 2) {
                    String name = xmlPullParser.getName();
                    LogTagBuildersKt.info(this, "tag " + name);
                    if (z2) {
                        gi.k.l(name, "tagName");
                        name = dn.n.x0(name);
                    }
                    if (!this.f14995x) {
                        if (name != null) {
                            switch (name.hashCode()) {
                                case -1627679547:
                                    if (name.equals("multiPairApps")) {
                                        L(xmlPullParser);
                                    }
                                    break;
                                case -367055566:
                                    if (name.equals(ParserConstants.TAG_DEEP_SHORTCUT)) {
                                        J(xmlPullParser, true);
                                    }
                                    break;
                                case -342500282:
                                    if (name.equals(ParserConstants.TAG_SHORTCUT)) {
                                        J(xmlPullParser, false);
                                    }
                                    break;
                                case 928162924:
                                    if (name.equals("pairApps")) {
                                        L(xmlPullParser);
                                    }
                                    break;
                                case 1050790300:
                                    if (name.equals(ParserConstants.TAG_FAVORITE)) {
                                        G(xmlPullParser);
                                    }
                                    break;
                            }
                        }
                    } else if (name != null) {
                        switch (name.hashCode()) {
                            case -1627679547:
                                if (name.equals("multiPairApps")) {
                                    M(xmlPullParser);
                                }
                                break;
                            case -367055566:
                                if (name.equals(ParserConstants.TAG_DEEP_SHORTCUT)) {
                                    K(xmlPullParser, true);
                                }
                                break;
                            case -342500282:
                                if (name.equals(ParserConstants.TAG_SHORTCUT)) {
                                    K(xmlPullParser, false);
                                }
                                break;
                            case 928162924:
                                if (name.equals("pairApps")) {
                                    M(xmlPullParser);
                                }
                                break;
                            case 1050790300:
                                if (name.equals(ParserConstants.TAG_FAVORITE)) {
                                    H(xmlPullParser);
                                }
                                break;
                        }
                    }
                    if (name != null) {
                        int iHashCode = name.hashCode();
                        if (iHashCode != -1775044699) {
                            if (iHashCode != -1268966290) {
                                if (iHashCode == -204411349 && name.equals("stackedwidget")) {
                                    N(xmlPullParser);
                                }
                            } else if (name.equals(ParserConstants.TAG_FOLDER)) {
                                I(xmlPullParser, z2);
                            }
                        } else if (name.equals(ParserConstants.TAG_APPWIDGET)) {
                            F(xmlPullParser);
                        }
                    }
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e3);
        } catch (XmlPullParserException e10) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e10);
        }
    }

    public final void F(XmlPullParser xmlPullParser) {
        ComponentName componentNameA = A(e0.h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME), e0.h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME));
        if (componentNameA == null) {
            LogTagBuildersKt.info(this, "Skip parseAppWidget because of invalid componentName");
            return;
        }
        int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SPAN_X);
        int iC2 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SPAN_Y);
        int iC3 = e0.c(this, xmlPullParser, "x");
        int iC4 = e0.c(this, xmlPullParser, ParserConstants.ATTR_Y);
        int iIntValue = ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue();
        boolean z2 = this.f14944n;
        IconState iconState = z2 ? IconState.SMARTSWITCH_RESTORED : IconState.NONE;
        int iC5 = e0.c(this, xmlPullParser, ParserConstants.ATTR_WIDGET_ID);
        g1 g1Var = this.f14991s;
        int iB = z2 ? iC5 : g1Var.b(iC5);
        if (z2 || g1Var.a(iC5, iB, componentNameA)) {
            int i6 = this.f14994v + 1;
            this.f14994v = i6;
            ItemData itemData = new ItemData(i6, ItemType.WIDGET, null, null, componentNameA.flattenToShortString(), iB, null, null, null, 0, 0, 0, iconState.getState(), null, iC, iC2, 0, null, iC3, iC4, ContainerType.ITEM_GROUP, iIntValue, 0.0f, 0.0f, 0.0f, null, 0, 130232268, null);
            SpaceDB spaceDB = this.f14992t;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().l(itemData);
            LogTagBuildersKt.info(this, "[parseAppWidget] " + itemData);
        }
    }

    public final void G(XmlPullParser xmlPullParser) {
        int i6 = this.f14994v + 1;
        this.f14994v = i6;
        ItemData itemDataJ = j(i6, ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue(), xmlPullParser, false);
        itemDataJ.setPositionX(e0.c(this, xmlPullParser, "x"));
        itemDataJ.setPositionY(e0.c(this, xmlPullParser, ParserConstants.ATTR_Y));
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataJ);
        LogTagBuildersKt.info(this, "[parseApplication] " + itemDataJ);
    }

    public final void H(XmlPullParser xmlPullParser) {
        ItemData itemDataY = y(xmlPullParser);
        if (itemDataY == null) {
            itemDataY = u(xmlPullParser, -1);
        }
        MultiDisplayPosition multiDisplayPositionD = D(itemDataY, xmlPullParser);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionD);
        LogTagBuildersKt.info(this, "[parseApplicationForHomeOnlyFront] " + multiDisplayPositionD);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:52:0x012f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0139  */
    /* JADX WARN: Code duplicated, block: B:56:0x0142  */
    /* JADX WARN: Code duplicated, block: B:85:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:86:0x01c0  */
    public final void I(XmlPullParser xmlPullParser, boolean z2) throws XmlPullParserException, IOException {
        int i6;
        MultiDisplayPosition multiDisplayPositionC;
        ItemData itemDataO;
        if (this.f14995x) {
            this.f14997z = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
            this.A = e0.c(this, xmlPullParser, "x");
            this.B = e0.c(this, xmlPullParser, ParserConstants.ATTR_Y);
            this.C = e0.h(this, xmlPullParser, "title");
            this.D = e0.c(this, xmlPullParser, ParserConstants.ATTR_COLOR);
            this.E = e0.c(this, xmlPullParser, ParserConstants.ATTR_OPTIONS);
            i6 = -1;
        } else {
            i6 = this.f14994v + 1;
            this.f14994v = i6;
            ItemData itemDataL = l(xmlPullParser, i6, ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue());
            itemDataL.setPositionX(e0.c(this, xmlPullParser, "x"));
            itemDataL.setPositionY(e0.c(this, xmlPullParser, ParserConstants.ATTR_Y));
            SpaceDB spaceDB = this.f14992t;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().l(itemDataL);
            LogTagBuildersKt.info(this, "[parseFolder] " + itemDataL);
        }
        int depth = xmlPullParser.getDepth();
        while (true) {
            int next = xmlPullParser.next();
            if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                return;
            }
            if (next == 2) {
                String name = xmlPullParser.getName();
                LogTagBuildersKt.info(this, "tag " + name);
                if (z2) {
                    gi.k.l(name, "tagName");
                    name = dn.n.x0(name);
                }
                if (this.f14995x) {
                    gi.k.l(name, "tagName");
                    switch (name) {
                        case "multiPairApps":
                            int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataZ = z(xmlPullParser);
                            if (itemDataZ == null) {
                                itemDataZ = w(xmlPullParser, iC);
                            }
                            multiDisplayPositionC = C(itemDataZ, iC);
                            break;
                        case "deepshortcut":
                            int iC2 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataZ2 = z(xmlPullParser);
                            if (itemDataZ2 == null) {
                                itemDataZ2 = x(xmlPullParser, true, iC2);
                            }
                            multiDisplayPositionC = C(itemDataZ2, iC2);
                            break;
                        case "shortcut":
                            int iC3 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataZ3 = z(xmlPullParser);
                            if (itemDataZ3 == null) {
                                itemDataZ3 = x(xmlPullParser, false, iC3);
                            }
                            multiDisplayPositionC = C(itemDataZ3, iC3);
                            break;
                        case "pairApps":
                            int iC4 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataZ4 = z(xmlPullParser);
                            if (itemDataZ4 == null) {
                                itemDataZ4 = w(xmlPullParser, iC4);
                            }
                            multiDisplayPositionC = C(itemDataZ4, iC4);
                            break;
                        case "favorite":
                            int iC5 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataY = y(xmlPullParser);
                            if (itemDataY == null) {
                                itemDataY = u(xmlPullParser, iC5);
                            }
                            multiDisplayPositionC = C(itemDataY, iC5);
                            break;
                        default:
                            multiDisplayPositionC = null;
                            break;
                    }
                    if (multiDisplayPositionC != null) {
                        SpaceDB spaceDB2 = this.f14992t;
                        if (spaceDB2 == null) {
                            gi.k.Z("spaceDB");
                            throw null;
                        }
                        spaceDB2.r().n(multiDisplayPositionC);
                        LogTagBuildersKt.info(this, "[parseFolderChildForHomeOnlyFront] " + multiDisplayPositionC);
                    } else {
                        continue;
                    }
                } else {
                    gi.k.l(name, "tagName");
                    switch (name) {
                        case "multiPairApps":
                            int i10 = this.f14994v + 1;
                            this.f14994v = i10;
                            itemDataO = m(xmlPullParser, i10, i6);
                            break;
                        case "deepshortcut":
                            int i11 = this.f14994v + 1;
                            this.f14994v = i11;
                            itemDataO = o(i11, i6, xmlPullParser, true);
                            break;
                        case "shortcut":
                            int i12 = this.f14994v + 1;
                            this.f14994v = i12;
                            itemDataO = o(i12, i6, xmlPullParser, false);
                            break;
                        case "pairApps":
                            int i13 = this.f14994v + 1;
                            this.f14994v = i13;
                            itemDataO = m(xmlPullParser, i13, i6);
                            break;
                        case "favorite":
                            int i14 = this.f14994v + 1;
                            this.f14994v = i14;
                            itemDataO = i(i14, i6, xmlPullParser, false);
                            break;
                        default:
                            itemDataO = null;
                            break;
                    }
                    if (itemDataO != null) {
                        SpaceDB spaceDB3 = this.f14992t;
                        if (spaceDB3 == null) {
                            gi.k.Z("spaceDB");
                            throw null;
                        }
                        spaceDB3.r().l(itemDataO);
                        LogTagBuildersKt.info(this, "[parseFolderChild] " + itemDataO);
                    } else {
                        continue;
                    }
                }
            }
        }
    }

    public final void J(XmlPullParser xmlPullParser, boolean z2) {
        int i6 = this.f14994v + 1;
        this.f14994v = i6;
        ItemData itemDataP = p(i6, ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue(), xmlPullParser, z2);
        itemDataP.setPositionX(e0.c(this, xmlPullParser, "x"));
        itemDataP.setPositionY(e0.c(this, xmlPullParser, ParserConstants.ATTR_Y));
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataP);
        LogTagBuildersKt.info(this, "[parserShortcut] " + itemDataP);
    }

    public final void K(XmlPullParser xmlPullParser, boolean z2) {
        ItemData itemDataZ = z(xmlPullParser);
        if (itemDataZ == null) {
            itemDataZ = x(xmlPullParser, z2, -1);
        }
        MultiDisplayPosition multiDisplayPositionD = D(itemDataZ, xmlPullParser);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionD);
        LogTagBuildersKt.info(this, "[parseShortcutForFront] " + multiDisplayPositionD);
    }

    public final void L(XmlPullParser xmlPullParser) {
        int i6 = this.f14994v + 1;
        this.f14994v = i6;
        ItemData itemDataN = n(xmlPullParser, i6, ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue());
        itemDataN.setPositionX(e0.c(this, xmlPullParser, "x"));
        itemDataN.setPositionY(e0.c(this, xmlPullParser, ParserConstants.ATTR_Y));
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataN);
        LogTagBuildersKt.info(this, "[parserPairApps] " + itemDataN);
    }

    public final void M(XmlPullParser xmlPullParser) {
        ItemData itemDataZ = z(xmlPullParser);
        if (itemDataZ == null) {
            itemDataZ = w(xmlPullParser, -1);
        }
        MultiDisplayPosition multiDisplayPositionD = D(itemDataZ, xmlPullParser);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionD);
        LogTagBuildersKt.info(this, "[parserPairAppsForFront] " + multiDisplayPositionD);
    }

    public final void N(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        String str;
        int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SPAN_X);
        int iC2 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SPAN_Y);
        int iC3 = e0.c(this, xmlPullParser, "x");
        int iC4 = e0.c(this, xmlPullParser, ParserConstants.ATTR_Y);
        int iIntValue = ((Number) this.f14993u.get(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN))).intValue();
        int iC5 = e0.c(this, xmlPullParser, ParserConstants.ATTR_OPTIONS);
        boolean z2 = this.f14944n;
        IconState iconState = z2 ? IconState.SMARTSWITCH_RESTORED : IconState.NONE;
        int i6 = this.f14994v + 1;
        this.f14994v = i6;
        ItemType itemType = ItemType.STACKED_WIDGET;
        int state = iconState.getState();
        ContainerType containerType = ContainerType.ITEM_GROUP;
        String str2 = ParserConstants.ATTR_SPAN_Y;
        ItemData itemData = new ItemData(i6, itemType, null, null, null, -1, null, null, null, iC5, 0, 0, state, null, iC, iC2, 0, null, iC3, iC4, containerType, iIntValue, 0.0f, 0.0f, 0.0f, null, 0, 130231772, null);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemData);
        LogTagBuildersKt.info(this, "[parserStackedWidget] " + itemData);
        int i10 = this.f14994v;
        int depth = xmlPullParser.getDepth();
        int i11 = 0;
        while (true) {
            int next = xmlPullParser.next();
            if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                return;
            }
            if (next == 2) {
                ComponentName componentNameA = A(e0.h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME), e0.h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME));
                IconState iconState2 = z2 ? IconState.SMARTSWITCH_RESTORED : IconState.NONE;
                int iC6 = e0.c(this, xmlPullParser, ParserConstants.ATTR_WIDGET_ID);
                g1 g1Var = this.f14991s;
                int iB = z2 ? iC6 : g1Var.b(iC6);
                if (componentNameA == null || !(z2 || g1Var.a(iC6, iB, componentNameA))) {
                    str = str2;
                } else {
                    int i12 = this.f14994v + 1;
                    this.f14994v = i12;
                    str = str2;
                    int i13 = i11 + 1;
                    ItemData itemData2 = new ItemData(i12, ItemType.WIDGET, null, null, componentNameA.flattenToShortString(), iB, null, null, null, 0, 0, 0, iconState2.getState(), null, e0.c(this, xmlPullParser, ParserConstants.ATTR_SPAN_X), e0.c(this, xmlPullParser, str), i11, null, 0, 0, ContainerType.STACK_WIDGET, i10, 0.0f, 0.0f, 0.0f, null, 0, 130953164, null);
                    SpaceDB spaceDB2 = this.f14992t;
                    if (spaceDB2 == null) {
                        gi.k.Z("spaceDB");
                        throw null;
                    }
                    spaceDB2.r().l(itemData2);
                    LogTagBuildersKt.info(this, "[parserInternalWidgets] " + itemData2);
                    i11 = i13;
                }
                str2 = str;
            }
        }
    }

    @Override // j8.e0, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14990r;
    }

    public final ItemData u(XmlPullParser xmlPullParser, int i6) {
        int i10 = this.f14994v + 1;
        this.f14994v = i10;
        ItemData itemDataJ = j(i10, this.G, xmlPullParser, true);
        itemDataJ.setRank(i6);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataJ);
        LogTagBuildersKt.info(this, "[addApplicationForMainDisplay] " + itemDataJ);
        return itemDataJ;
    }

    public final void v(h0 h0Var, int i6) throws Throwable {
        this.f14992t = g(h0Var);
        B(i6, false);
    }

    public final ItemData w(XmlPullParser xmlPullParser, int i6) {
        int i10 = this.f14994v + 1;
        this.f14994v = i10;
        ItemData itemDataN = n(xmlPullParser, i10, this.G);
        itemDataN.setRank(i6);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataN);
        LogTagBuildersKt.info(this, "[addPairAppsForMainDisplay] " + itemDataN);
        return itemDataN;
    }

    public final ItemData x(XmlPullParser xmlPullParser, boolean z2, int i6) {
        int i10 = this.f14994v + 1;
        this.f14994v = i10;
        ItemData itemDataP = p(i10, this.G, xmlPullParser, z2);
        itemDataP.setRank(i6);
        SpaceDB spaceDB = this.f14992t;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataP);
        LogTagBuildersKt.info(this, "[addShortcutForMainDisplay] " + itemDataP);
        return itemDataP;
    }

    public final ItemData y(XmlPullParser xmlPullParser) {
        Object next;
        ComponentName componentNameS = s(e0.h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME), e0.h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME));
        Iterator it = this.w.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (gi.k.d(((ItemData) next).getComponent(), componentNameS.flattenToShortString())) {
                return (ItemData) next;
            }
        }
        next = null;
        return (ItemData) next;
    }

    public final ItemData z(XmlPullParser xmlPullParser) {
        String strH = e0.h(this, xmlPullParser, "uri");
        Object obj = null;
        if (strH.length() == 0) {
            return null;
        }
        for (Object obj2 : this.w) {
            if (gi.k.d(((ItemData) obj2).getIntent(), strH)) {
                obj = obj2;
                break;
            }
        }
        return (ItemData) obj;
    }
}
