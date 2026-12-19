package j8;

import android.content.ComponentName;
import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.android.EntryPointAccessors;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import javax.inject.Provider;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class y extends e0 {
    public int A;
    public int B;
    public int C;
    public int D;
    public final List E;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final DisplayType f15119p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HashMap f15120q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f15121r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public SpaceDB f15122s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f15123t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f15124u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f15125v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f15126x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f15127y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public String f15128z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y(Context context, DisplayType displayType, HashMap map) {
        PreferenceDataSource preferenceDataSource;
        super(context);
        gi.k.m(context, "context");
        this.f15119p = displayType;
        this.f15120q = map;
        this.f15121r = "HotseatItemRestoreParser";
        this.f15125v = new ArrayList();
        this.f15126x = -1;
        this.f15127y = -1;
        this.f15128z = "";
        this.A = -1;
        this.B = -1;
        this.C = -1;
        this.D = -1;
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context applicationContext = context.getApplicationContext();
        gi.k.l(applicationContext, "context.applicationContext");
        q7.i0 i0VarL0 = ((gl.t) ((v) EntryPointAccessors.fromApplication(applicationContext, v.class))).l0();
        Object obj = i0VarL0.get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        if (obj == null) {
            throw new IllegalArgumentException("Required value was null.".toString());
        }
        PreferenceDataSource preferenceDataSource2 = (PreferenceDataSource) ((Provider) obj).get();
        Provider provider = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME);
        PreferenceDataSource preferenceDataSource3 = (provider == null || (preferenceDataSource3 = (PreferenceDataSource) provider.get()) == null) ? preferenceDataSource2 : preferenceDataSource3;
        Provider provider2 = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME);
        PreferenceDataSource preferenceDataSource4 = (provider2 == null || (preferenceDataSource4 = (PreferenceDataSource) provider2.get()) == null) ? preferenceDataSource2 : preferenceDataSource4;
        Provider provider3 = (Provider) i0VarL0.get(HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME);
        this.E = uh.a.P(preferenceDataSource2, preferenceDataSource3, preferenceDataSource4, (provider3 == null || (preferenceDataSource = (PreferenceDataSource) provider3.get()) == null) ? preferenceDataSource2 : preferenceDataSource);
    }

    public final MultiDisplayPosition A(ItemData itemData, XmlPullParser xmlPullParser) {
        int i6 = this.f15126x + 1;
        this.f15126x = i6;
        int id2 = itemData.getId();
        DisplayType displayType = this.f15119p;
        ContainerType containerType = ContainerType.ITEM_GROUP;
        MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(i6, id2, displayType, containerType, this.f15123t, 0, 0, e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN), 96, null);
        if (itemData.getContainerType() == ContainerType.FOLDER) {
            itemData.setContainerId(this.D);
            itemData.setContainerType(containerType);
            itemData.setRank(-1);
            SpaceDB spaceDB = this.f15122s;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().o(itemData);
        }
        return multiDisplayPosition;
    }

    /* JADX WARN: Code duplicated, block: B:116:0x01d2 A[Catch: IOException -> 0x01ed, XmlPullParserException -> 0x01fe, TryCatch #2 {IOException -> 0x01ed, XmlPullParserException -> 0x01fe, blocks: (B:57:0x010f, B:58:0x0113, B:60:0x011a, B:65:0x0125, B:67:0x013f, B:68:0x0148, B:72:0x0158, B:73:0x015c, B:75:0x0161, B:78:0x0169, B:79:0x016e, B:93:0x0195, B:82:0x0176, B:85:0x017e, B:86:0x0183, B:89:0x018a, B:90:0x018e, B:120:0x01e0, B:122:0x01e8, B:95:0x019b, B:96:0x019f, B:98:0x01a3, B:101:0x01aa, B:102:0x01ae, B:116:0x01d2, B:105:0x01b5, B:108:0x01bc, B:109:0x01c0, B:112:0x01c7, B:113:0x01cb, B:117:0x01d5, B:119:0x01dd), top: B:133:0x010f }] */
    /* JADX WARN: Code duplicated, block: B:93:0x0195 A[Catch: IOException -> 0x01ed, XmlPullParserException -> 0x01fe, TryCatch #2 {IOException -> 0x01ed, XmlPullParserException -> 0x01fe, blocks: (B:57:0x010f, B:58:0x0113, B:60:0x011a, B:65:0x0125, B:67:0x013f, B:68:0x0148, B:72:0x0158, B:73:0x015c, B:75:0x0161, B:78:0x0169, B:79:0x016e, B:93:0x0195, B:82:0x0176, B:85:0x017e, B:86:0x0183, B:89:0x018a, B:90:0x018e, B:120:0x01e0, B:122:0x01e8, B:95:0x019b, B:96:0x019f, B:98:0x01a3, B:101:0x01aa, B:102:0x01ae, B:116:0x01d2, B:105:0x01b5, B:108:0x01bc, B:109:0x01c0, B:112:0x01c7, B:113:0x01cb, B:117:0x01d5, B:119:0x01dd), top: B:133:0x010f }] */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void B(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) throws Throwable {
        ItemGroupData itemGroupData;
        if (!z2 && gi.k.d(this.f15120q.get(h0Var), Boolean.TRUE)) {
            return;
        }
        SpaceDB spaceDBG = g(h0Var);
        this.f15122s = spaceDBG;
        if (spaceDBG == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        String type = HoneyType.HOTSEAT.getType();
        gi.k.m(type, SALogging.Constants.Detail.KEY_TYPE);
        DisplayType displayType = this.f15119p;
        gi.k.m(displayType, "displayType");
        this.f15123t = spaceDBG.r().f(type, displayType);
        if (h0Var == h0.HOME_ONLY && displayType == DisplayType.COVER) {
            this.w = true;
            SpaceDB spaceDB = this.f15122s;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            ArrayList arrayListD = spaceDB.r().d();
            ArrayList arrayList = new ArrayList();
            for (Object obj : arrayListD) {
                ItemData itemData = (ItemData) obj;
                if ((itemData.getType() == ItemType.WIDGET || itemData.getType() == ItemType.STACKED_WIDGET) ? false : true) {
                    arrayList.add(obj);
                }
            }
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                this.f15125v.add((ItemData) it.next());
            }
        } else {
            this.w = false;
        }
        SpaceDB spaceDB2 = this.f15122s;
        if (spaceDB2 == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        this.f15124u = e0.e(spaceDB2);
        if (this.w) {
            SpaceDB spaceDB3 = this.f15122s;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            this.f15126x = e0.f(spaceDB3);
            SpaceDB spaceDB4 = this.f15122s;
            if (spaceDB4 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            ArrayList arrayListC = spaceDB4.r().c();
            ListIterator listIterator = arrayListC.listIterator(arrayListC.size());
            do {
                if (!listIterator.hasPrevious()) {
                    throw new NoSuchElementException("List contains no element matching the predicate.");
                }
                itemGroupData = (ItemGroupData) listIterator.previous();
            } while (!(itemGroupData.getContainerId() == 2));
            this.D = itemGroupData.getId();
        }
        BuildersKt__Builders_commonKt.launch$default(this.f14939i, null, null, new w(this, h0Var, null), 3, null);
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
                    if (!this.w) {
                        if (name != null) {
                            switch (name.hashCode()) {
                                case -1627679547:
                                    if (name.equals("multiPairApps")) {
                                        G(xmlPullParser);
                                    }
                                    break;
                                case -367055566:
                                    if (name.equals(ParserConstants.TAG_DEEP_SHORTCUT)) {
                                        H(xmlPullParser, true);
                                    }
                                    break;
                                case -342500282:
                                    if (name.equals(ParserConstants.TAG_SHORTCUT)) {
                                        H(xmlPullParser, false);
                                    }
                                    break;
                                case 928162924:
                                    if (name.equals("pairApps")) {
                                        G(xmlPullParser);
                                    }
                                    break;
                                case 1050790300:
                                    if (name.equals(ParserConstants.TAG_FAVORITE)) {
                                        C(xmlPullParser);
                                    }
                                    break;
                            }
                        }
                        if (gi.k.d(name, "appsbutton")) {
                            E(h0Var);
                        }
                    } else if (name != null) {
                        switch (name.hashCode()) {
                            case -1627679547:
                                if (name.equals("multiPairApps")) {
                                    J(xmlPullParser);
                                }
                                break;
                            case -367055566:
                                if (name.equals(ParserConstants.TAG_DEEP_SHORTCUT)) {
                                    I(xmlPullParser, true);
                                }
                                break;
                            case -342500282:
                                if (name.equals(ParserConstants.TAG_SHORTCUT)) {
                                    I(xmlPullParser, false);
                                }
                                break;
                            case 928162924:
                                if (name.equals("pairApps")) {
                                    J(xmlPullParser);
                                }
                                break;
                            case 1050790300:
                                if (name.equals(ParserConstants.TAG_FAVORITE)) {
                                    D(xmlPullParser);
                                }
                                break;
                        }
                    }
                    if (gi.k.d(name, ParserConstants.TAG_FOLDER)) {
                        F(xmlPullParser, z2);
                    }
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e3);
        } catch (XmlPullParserException e10) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e10);
        }
    }

    public final void C(XmlPullParser xmlPullParser) {
        int i6 = this.f15124u + 1;
        this.f15124u = i6;
        ItemData itemDataJ = j(i6, this.f15123t, xmlPullParser, false);
        itemDataJ.setRank(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataJ);
        LogTagBuildersKt.info(this, "[parseApplication] " + itemDataJ);
    }

    public final void D(XmlPullParser xmlPullParser) {
        ItemData itemDataX = x(xmlPullParser);
        if (itemDataX == null) {
            itemDataX = u(xmlPullParser, -1);
        }
        MultiDisplayPosition multiDisplayPositionA = A(itemDataX, xmlPullParser);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionA);
        LogTagBuildersKt.info(this, "[parseApplicationForHomeOnlyFront] " + multiDisplayPositionA);
    }

    public final void E(h0 h0Var) {
        LogTagBuildersKt.info(this, "[parseAppsButton] " + h0Var);
        BuildersKt__Builders_commonKt.launch$default(this.f14939i, null, null, new x(this, h0Var, null), 3, null);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:52:0x010a  */
    /* JADX WARN: Code duplicated, block: B:54:0x0114  */
    /* JADX WARN: Code duplicated, block: B:56:0x011d  */
    /* JADX WARN: Code duplicated, block: B:85:0x0191  */
    /* JADX WARN: Code duplicated, block: B:86:0x019b  */
    public final void F(XmlPullParser xmlPullParser, boolean z2) throws XmlPullParserException, IOException {
        int i6;
        MultiDisplayPosition multiDisplayPositionZ;
        ItemData itemDataO;
        if (this.w) {
            this.f15127y = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
            this.f15128z = e0.h(this, xmlPullParser, "title");
            this.A = e0.c(this, xmlPullParser, ParserConstants.ATTR_COLOR);
            this.B = e0.c(this, xmlPullParser, ParserConstants.ATTR_OPTIONS);
            i6 = -1;
        } else {
            i6 = this.f15124u + 1;
            this.f15124u = i6;
            ItemData itemDataL = l(xmlPullParser, i6, this.f15123t);
            itemDataL.setRank(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
            SpaceDB spaceDB = this.f15122s;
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
                if (this.w) {
                    gi.k.l(name, "tagName");
                    switch (name) {
                        case "multiPairApps":
                            int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataY = y(xmlPullParser);
                            if (itemDataY == null) {
                                itemDataY = v(xmlPullParser, iC);
                            }
                            multiDisplayPositionZ = z(itemDataY, iC);
                            break;
                        case "deepshortcut":
                            int iC2 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataY2 = y(xmlPullParser);
                            if (itemDataY2 == null) {
                                itemDataY2 = w(xmlPullParser, true, iC2);
                            }
                            multiDisplayPositionZ = z(itemDataY2, iC2);
                            break;
                        case "shortcut":
                            int iC3 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataY3 = y(xmlPullParser);
                            if (itemDataY3 == null) {
                                itemDataY3 = w(xmlPullParser, false, iC3);
                            }
                            multiDisplayPositionZ = z(itemDataY3, iC3);
                            break;
                        case "pairApps":
                            int iC4 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataY4 = y(xmlPullParser);
                            if (itemDataY4 == null) {
                                itemDataY4 = v(xmlPullParser, iC4);
                            }
                            multiDisplayPositionZ = z(itemDataY4, iC4);
                            break;
                        case "favorite":
                            int iC5 = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
                            ItemData itemDataX = x(xmlPullParser);
                            if (itemDataX == null) {
                                itemDataX = u(xmlPullParser, iC5);
                            }
                            multiDisplayPositionZ = z(itemDataX, iC5);
                            break;
                        default:
                            multiDisplayPositionZ = null;
                            break;
                    }
                    if (multiDisplayPositionZ != null) {
                        SpaceDB spaceDB2 = this.f15122s;
                        if (spaceDB2 == null) {
                            gi.k.Z("spaceDB");
                            throw null;
                        }
                        spaceDB2.r().n(multiDisplayPositionZ);
                        LogTagBuildersKt.info(this, "[parseFolderChildForHomeOnlyFront] " + multiDisplayPositionZ);
                    } else {
                        continue;
                    }
                } else {
                    gi.k.l(name, "tagName");
                    switch (name) {
                        case "multiPairApps":
                            int i10 = this.f15124u + 1;
                            this.f15124u = i10;
                            itemDataO = m(xmlPullParser, i10, i6);
                            break;
                        case "deepshortcut":
                            int i11 = this.f15124u + 1;
                            this.f15124u = i11;
                            itemDataO = o(i11, i6, xmlPullParser, true);
                            break;
                        case "shortcut":
                            int i12 = this.f15124u + 1;
                            this.f15124u = i12;
                            itemDataO = o(i12, i6, xmlPullParser, false);
                            break;
                        case "pairApps":
                            int i13 = this.f15124u + 1;
                            this.f15124u = i13;
                            itemDataO = m(xmlPullParser, i13, i6);
                            break;
                        case "favorite":
                            int i14 = this.f15124u + 1;
                            this.f15124u = i14;
                            itemDataO = i(i14, i6, xmlPullParser, false);
                            break;
                        default:
                            itemDataO = null;
                            break;
                    }
                    if (itemDataO != null) {
                        SpaceDB spaceDB3 = this.f15122s;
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

    public final void G(XmlPullParser xmlPullParser) {
        int i6 = this.f15124u + 1;
        this.f15124u = i6;
        ItemData itemDataN = n(xmlPullParser, i6, this.f15123t);
        itemDataN.setRank(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataN);
        LogTagBuildersKt.info(this, "[parserPairApps] " + itemDataN);
    }

    public final void H(XmlPullParser xmlPullParser, boolean z2) {
        int i6 = this.f15124u + 1;
        this.f15124u = i6;
        ItemData itemDataP = p(i6, this.f15123t, xmlPullParser, z2);
        itemDataP.setRank(e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN));
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataP);
        LogTagBuildersKt.info(this, "[parserShortcut] " + itemDataP);
    }

    public final void I(XmlPullParser xmlPullParser, boolean z2) {
        ItemData itemDataY = y(xmlPullParser);
        if (itemDataY == null) {
            itemDataY = w(xmlPullParser, z2, -1);
        }
        MultiDisplayPosition multiDisplayPositionA = A(itemDataY, xmlPullParser);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionA);
        LogTagBuildersKt.info(this, "[parseShortcutForFront] " + multiDisplayPositionA);
    }

    public final void J(XmlPullParser xmlPullParser) {
        ItemData itemDataY = y(xmlPullParser);
        if (itemDataY == null) {
            itemDataY = v(xmlPullParser, -1);
        }
        MultiDisplayPosition multiDisplayPositionA = A(itemDataY, xmlPullParser);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionA);
        LogTagBuildersKt.info(this, "[parserPairAppsForFront] " + multiDisplayPositionA);
    }

    @Override // j8.e0, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f15121r;
    }

    public final ItemData u(XmlPullParser xmlPullParser, int i6) {
        int i10 = this.f15124u + 1;
        this.f15124u = i10;
        ItemData itemDataJ = j(i10, this.D, xmlPullParser, true);
        itemDataJ.setRank(i6);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataJ);
        LogTagBuildersKt.info(this, "[addApplicationForMainDisplay] " + itemDataJ);
        return itemDataJ;
    }

    public final ItemData v(XmlPullParser xmlPullParser, int i6) {
        int i10 = this.f15124u + 1;
        this.f15124u = i10;
        ItemData itemDataN = n(xmlPullParser, i10, this.D);
        itemDataN.setRank(i6);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataN);
        LogTagBuildersKt.info(this, "[addPairAppsForMainDisplay] " + itemDataN);
        return itemDataN;
    }

    public final ItemData w(XmlPullParser xmlPullParser, boolean z2, int i6) {
        int i10 = this.f15124u + 1;
        this.f15124u = i10;
        ItemData itemDataP = p(i10, this.D, xmlPullParser, z2);
        itemDataP.setRank(i6);
        SpaceDB spaceDB = this.f15122s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataP);
        LogTagBuildersKt.info(this, "[addShortcutForMainDisplay] " + itemDataP);
        return itemDataP;
    }

    public final ItemData x(XmlPullParser xmlPullParser) {
        Object next;
        ComponentName componentNameS = s(e0.h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME), e0.h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME));
        Iterator it = this.f15125v.iterator();
        while (it.hasNext()) {
            next = it.next();
            if (gi.k.d(((ItemData) next).getComponent(), componentNameS.flattenToShortString())) {
                return (ItemData) next;
            }
        }
        next = null;
        return (ItemData) next;
    }

    public final ItemData y(XmlPullParser xmlPullParser) {
        String strH = e0.h(this, xmlPullParser, "uri");
        Object obj = null;
        if (strH.length() == 0) {
            return null;
        }
        for (Object obj2 : this.f15125v) {
            if (gi.k.d(((ItemData) obj2).getIntent(), strH)) {
                obj = obj2;
                break;
            }
        }
        return (ItemData) obj;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0043  */
    public final MultiDisplayPosition z(ItemData itemData, int i6) {
        boolean z2;
        if (i6 == 0) {
            this.C = itemData.getContainerId();
            if (itemData.getContainerId() == -1 || itemData.getContainerType() != ContainerType.FOLDER) {
                z2 = true;
            } else {
                SpaceDB spaceDB = this.f15122s;
                if (spaceDB == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                if (gi.k.d(spaceDB.r().h(itemData.getContainerId()).getTitle(), this.f15128z)) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            }
            if (z2) {
                int i10 = this.f15124u + 1;
                this.f15124u = i10;
                ItemData itemData2 = new ItemData(i10, ItemType.FOLDER, this.f15128z, null, null, 0, null, null, null, this.B, this.A, 0, 0, null, 0, 0, 0, null, 0, 0, null, this.D, 0.0f, 0.0f, 0.0f, null, 0, 132119032, null);
                SpaceDB spaceDB2 = this.f15122s;
                if (spaceDB2 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                spaceDB2.r().l(itemData2);
                LogTagBuildersKt.info(this, "[addFolderForMainDisplay] " + itemData2);
                this.C = this.f15124u;
            }
            int i11 = this.f15126x + 1;
            this.f15126x = i11;
            MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(i11, this.C, this.f15119p, ContainerType.ITEM_GROUP, this.f15123t, 0, 0, this.f15127y, 96, null);
            SpaceDB spaceDB3 = this.f15122s;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB3.r().n(multiDisplayPosition);
            LogTagBuildersKt.info(this, "[addFolderMultiDisplayPosition] " + multiDisplayPosition);
        }
        itemData.setContainerId(this.C);
        ContainerType containerType = ContainerType.FOLDER;
        itemData.setContainerType(containerType);
        itemData.setRank(i6);
        itemData.setPositionX(-1);
        itemData.setPositionY(-1);
        SpaceDB spaceDB4 = this.f15122s;
        if (spaceDB4 == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB4.r().o(itemData);
        int i12 = this.f15126x + 1;
        this.f15126x = i12;
        return new MultiDisplayPosition(i12, itemData.getId(), this.f15119p, containerType, this.C, 0, 0, i6, 96, null);
    }
}
