package j8;

import android.content.ComponentName;
import android.content.Context;
import android.os.SemSystemProperties;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DefaultLayoutDataSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.NoSuchElementException;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class a extends e0 {
    public final ArrayList A;
    public int B;
    public String C;
    public int D;
    public int E;
    public int F;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final DisplayType f14885p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final HashMap f14886q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f14887r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public SpaceDB f14888s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f14889t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f14890u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f14891v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f14892x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f14893y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f14894z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, DisplayType displayType, HashMap map) {
        super(context);
        gi.k.m(context, "context");
        this.f14885p = displayType;
        this.f14886q = map;
        this.f14887r = "ApplistItemRestoreParser";
        this.f14889t = -1;
        this.f14890u = -1;
        this.f14891v = -1;
        this.w = -1;
        this.f14892x = -1;
        this.f14893y = -1;
        this.f14894z = -1;
        this.A = new ArrayList();
        this.B = -1;
        this.C = "";
        this.D = -1;
        this.E = -1;
        this.F = -1;
    }

    public final void A(XmlPullParser xmlPullParser, boolean z2) throws XmlPullParserException, IOException {
        int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
        int i6 = -1;
        if (iC == -1) {
            iC = 0;
        }
        if (this.f14894z != iC) {
            u(iC);
        }
        DisplayType displayType = DisplayType.MAIN;
        DisplayType displayType2 = this.f14885p;
        if (displayType2 == displayType) {
            i6 = this.f14891v + 1;
            this.f14891v = i6;
            ItemData itemDataL = l(xmlPullParser, i6, this.f14893y);
            int i10 = this.f14892x + 1;
            this.f14892x = i10;
            itemDataL.setRank(i10);
            SpaceDB spaceDB = this.f14888s;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().l(itemDataL);
            LogTagBuildersKt.info(this, "[parseFolder] " + itemDataL);
        } else {
            this.C = e0.h(this, xmlPullParser, "title");
            this.D = e0.c(this, xmlPullParser, ParserConstants.ATTR_COLOR);
            this.E = e0.c(this, xmlPullParser, ParserConstants.ATTR_OPTIONS);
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
                if (displayType2 == DisplayType.MAIN) {
                    gi.k.l(name, "tagName");
                    if (gi.k.d(name, ParserConstants.TAG_FAVORITE)) {
                        int i11 = this.f14891v + 1;
                        this.f14891v = i11;
                        ItemData itemDataI = i(i11, i6, xmlPullParser, true);
                        SpaceDB spaceDB2 = this.f14888s;
                        if (spaceDB2 == null) {
                            gi.k.Z("spaceDB");
                            throw null;
                        }
                        spaceDB2.r().l(itemDataI);
                        LogTagBuildersKt.info(this, "[parseFolderChild] " + itemDataI);
                    } else {
                        continue;
                    }
                } else {
                    gi.k.l(name, "tagName");
                    MultiDisplayPosition multiDisplayPositionW = gi.k.d(name, ParserConstants.TAG_FAVORITE) ? w(xmlPullParser, true) : null;
                    if (multiDisplayPositionW != null) {
                        SpaceDB spaceDB3 = this.f14888s;
                        if (spaceDB3 == null) {
                            gi.k.Z("spaceDB");
                            throw null;
                        }
                        spaceDB3.r().n(multiDisplayPositionW);
                        LogTagBuildersKt.info(this, "[parseFolderChildForFront] " + multiDisplayPositionW);
                    } else {
                        continue;
                    }
                }
            }
        }
    }

    @Override // j8.e0, com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14887r;
    }

    public final void u(int i6) {
        int i10 = this.f14893y + 1;
        this.f14893y = i10;
        this.f14894z = i6;
        ItemGroupData itemGroupData = new ItemGroupData(i10, HoneyType.PAGE.getType(), this.f14890u, null, 0, 0, this.f14894z, this.f14885p, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null);
        SpaceDB spaceDB = this.f14888s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().m(itemGroupData);
        this.f14892x = -1;
        LogTagBuildersKt.info(this, "[addNewApplistPage] " + itemGroupData);
    }

    public final void v() throws Throwable {
        Map hiddenApps;
        mm.j jVar = this.f14943m;
        DefaultLayoutDataSource dataParser = ((HoneySpaceInfo) jVar.getValue()).getDataParser();
        if (dataParser == null || (hiddenApps = dataParser.getHiddenApps()) == null) {
            hiddenApps = nm.p.f18314e;
        }
        if (((HoneySpaceInfo) jVar.getValue()).getDataParser() == null) {
            BnrUtils.INSTANCE.setRestoreHidden(this.f14937e);
            return;
        }
        LogTagBuildersKt.info(this, "[deleteAndAddHiddenApps] size : " + hiddenApps.size());
        if (hiddenApps.isEmpty()) {
            return;
        }
        for (Map.Entry entry : hiddenApps.entrySet()) {
            String strFlattenToShortString = ((ComponentName) entry.getKey()).flattenToShortString();
            HiddenType hiddenType = (HiddenType) entry.getValue();
            LogTagBuildersKt.info(this, "[deleteAndAddHiddenApps] : " + strFlattenToShortString + ", " + hiddenType);
            SpaceDB spaceDB = this.f14888s;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            ArrayList arrayListD = spaceDB.r().d();
            ArrayList<ItemData> arrayList = new ArrayList();
            Iterator it = arrayListD.iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Object next = it.next();
                ItemData itemData = (ItemData) next;
                if (gi.k.d(itemData.getComponent(), strFlattenToShortString) && itemData.getType() == ItemType.APP) {
                    arrayList.add(next);
                }
            }
            for (ItemData itemData2 : arrayList) {
                SpaceDB spaceDB2 = this.f14888s;
                if (spaceDB2 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                w8.d dVarR = spaceDB2.r();
                int id2 = itemData2.getId();
                ((f3.d0) dVarR.f24826a).b();
                k.d dVar = (k.d) dVarR.f24837l;
                k3.j jVarC = dVar.c();
                jVarC.x(1, id2);
                ((f3.d0) dVarR.f24826a).c();
                try {
                    jVarC.l();
                    ((f3.d0) dVarR.f24826a).p();
                    ((f3.d0) dVarR.f24826a).l();
                    dVar.h(jVarC);
                    LogTagBuildersKt.info(this, "[deleteHiddenApp] " + itemData2);
                } catch (Throwable th2) {
                    ((f3.d0) dVarR.f24826a).l();
                    dVar.h(jVarC);
                    throw th2;
                }
            }
            gi.k.l(strFlattenToShortString, ExternalMethodEvent.COMPONENT_NAME);
            int i6 = 1 + this.f14891v;
            this.f14891v = i6;
            ItemData itemData3 = new ItemData(i6, ItemType.APP, null, null, strFlattenToShortString, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, 0, 0, ContainerType.ITEM_GROUP, -1, 0.0f, 0.0f, 0.0f, null, 0, 131071980, null);
            itemData3.setHidden(hiddenType);
            itemData3.setRank(-1);
            SpaceDB spaceDB3 = this.f14888s;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB3.r().l(itemData3);
            LogTagBuildersKt.info(this, "[addHiddenApp] " + itemData3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00b0  */
    public final MultiDisplayPosition w(XmlPullParser xmlPullParser, boolean z2) {
        Object next;
        boolean z3;
        int iC = z2 ? e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN) : Integer.MAX_VALUE;
        ComponentName componentNameS = s(e0.h(this, xmlPullParser, ParserConstants.ATTR_PACKAGE_NAME), e0.h(this, xmlPullParser, ParserConstants.ATTR_CLASS_NAME));
        Iterator it = this.A.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!gi.k.d(((ItemData) next).getComponent(), componentNameS.flattenToShortString()));
        ItemData itemDataJ = (ItemData) next;
        if (itemDataJ == null) {
            int i6 = this.f14891v + 1;
            this.f14891v = i6;
            itemDataJ = j(i6, -1, xmlPullParser, true);
            itemDataJ.setRank(iC);
            SpaceDB spaceDB = this.f14888s;
            if (spaceDB == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB.r().l(itemDataJ);
            LogTagBuildersKt.info(this, "[addItemForMainDisplay] " + itemDataJ);
        }
        if (z2 && iC == 0) {
            if (itemDataJ.getContainerId() == -1 || itemDataJ.getContainerType() != ContainerType.FOLDER) {
                z3 = true;
            } else {
                SpaceDB spaceDB2 = this.f14888s;
                if (spaceDB2 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                if (gi.k.d(spaceDB2.r().h(itemDataJ.getContainerId()).getTitle(), this.C)) {
                    z3 = false;
                } else {
                    z3 = true;
                }
            }
            if (z3) {
                int i10 = this.f14891v + 1;
                this.f14891v = i10;
                ItemData itemData = new ItemData(i10, ItemType.FOLDER, this.C, null, null, 0, null, null, null, this.E, this.D, 0, 0, null, 0, 0, Integer.MAX_VALUE, null, 0, 0, null, this.B, 0.0f, 0.0f, 0.0f, null, 0, 132053496, null);
                SpaceDB spaceDB3 = this.f14888s;
                if (spaceDB3 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                spaceDB3.r().l(itemData);
                LogTagBuildersKt.info(this, "[addFolderForMainDisplay] " + itemData);
                itemDataJ.setContainerId(itemData.getId());
                itemDataJ.setContainerType(ContainerType.FOLDER);
                itemDataJ.setRank(0);
                SpaceDB spaceDB4 = this.f14888s;
                if (spaceDB4 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                spaceDB4.r().o(itemDataJ);
            }
            int i11 = this.w + 1;
            this.w = i11;
            int containerId = itemDataJ.getContainerId();
            DisplayType displayType = this.f14885p;
            ContainerType containerType = ContainerType.ITEM_GROUP;
            int i12 = this.f14893y;
            int i13 = this.f14892x + 1;
            this.f14892x = i13;
            MultiDisplayPosition multiDisplayPosition = new MultiDisplayPosition(i11, containerId, displayType, containerType, i12, 0, 0, i13, 96, null);
            SpaceDB spaceDB5 = this.f14888s;
            if (spaceDB5 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB5.r().n(multiDisplayPosition);
            LogTagBuildersKt.info(this, "[addFolderMultiDisplayPosition] " + multiDisplayPosition);
            this.F = itemDataJ.getContainerId();
        }
        if (!z2 && itemDataJ.getContainerType() == ContainerType.FOLDER) {
            itemDataJ.setContainerId(this.B);
            itemDataJ.setContainerType(ContainerType.ITEM_GROUP);
            itemDataJ.setRank(iC);
            SpaceDB spaceDB6 = this.f14888s;
            if (spaceDB6 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB6.r().o(itemDataJ);
        } else if (z2) {
            itemDataJ.setContainerId(this.F);
            itemDataJ.setContainerType(ContainerType.FOLDER);
            itemDataJ.setRank(iC);
            SpaceDB spaceDB7 = this.f14888s;
            if (spaceDB7 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB7.r().o(itemDataJ);
        }
        int i14 = this.w + 1;
        this.w = i14;
        int id2 = itemDataJ.getId();
        DisplayType displayType2 = this.f14885p;
        ContainerType containerType2 = z2 ? ContainerType.FOLDER : ContainerType.ITEM_GROUP;
        int i15 = z2 ? this.F : this.f14893y;
        if (!z2) {
            iC = this.f14892x + 1;
            this.f14892x = iC;
        }
        return new MultiDisplayPosition(i14, id2, displayType2, containerType2, i15, 0, 0, iC, 96, null);
    }

    public final void x(XmlPullParser xmlPullParser, h0 h0Var, boolean z2) throws Throwable {
        int i6;
        int i10;
        ItemGroupData itemGroupData;
        if (z2 || !gi.k.d(this.f14886q.get(h0Var), Boolean.TRUE)) {
            SpaceDB spaceDBG = g(h0Var);
            this.f14888s = spaceDBG;
            if (spaceDBG == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            int iD = e0.d(spaceDBG);
            DisplayType displayType = DisplayType.MAIN;
            DisplayType displayType2 = this.f14885p;
            if (displayType2 == displayType) {
                i10 = iD + 1;
                SpaceDB spaceDB = this.f14888s;
                if (spaceDB == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                spaceDB.r().m(new ItemGroupData(i10, HoneyType.APP_SCREEN.getType(), -10, null, 0, 0, 0, null, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32696, null));
                i6 = i10;
            } else {
                SpaceDB spaceDB2 = this.f14888s;
                if (spaceDB2 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                String type = HoneyType.APP_SCREEN.getType();
                gi.k.m(type, SALogging.Constants.Detail.KEY_TYPE);
                gi.k.m(displayType, "displayType");
                int iF = spaceDB2.r().f(type, displayType);
                i6 = iD;
                i10 = iF;
            }
            this.f14889t = i10;
            int i11 = i6 + 1;
            this.f14890u = i11;
            SpaceDB spaceDB3 = this.f14888s;
            if (spaceDB3 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            spaceDB3.r().m(new ItemGroupData(this.f14890u, HoneyType.APPLIST.getType(), this.f14889t, null, 0, 0, 0, this.f14885p, null, 0, 0.0f, 0.0f, 0.0f, null, 0, 32568, null));
            if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() || displayType2 == DisplayType.COVER) {
                SpaceDB spaceDB4 = this.f14888s;
                if (spaceDB4 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                i11++;
                t(spaceDB4, i11);
            }
            this.f14893y = i11;
            this.f14894z = -1;
            SpaceDB spaceDB5 = this.f14888s;
            if (spaceDB5 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            this.f14891v = e0.e(spaceDB5);
            SpaceDB spaceDB6 = this.f14888s;
            if (spaceDB6 == null) {
                gi.k.Z("spaceDB");
                throw null;
            }
            this.w = e0.f(spaceDB6);
            if (displayType2 == DisplayType.COVER) {
                ArrayList arrayList = this.A;
                arrayList.clear();
                SpaceDB spaceDB7 = this.f14888s;
                if (spaceDB7 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                ArrayList arrayListC = spaceDB7.r().c();
                Iterator it = arrayListC.iterator();
                do {
                    if (!it.hasNext()) {
                        throw new NoSuchElementException("Collection contains no element matching the predicate.");
                    }
                    itemGroupData = (ItemGroupData) it.next();
                } while (!(itemGroupData.getContainerId() == this.f14889t));
                int id2 = itemGroupData.getId();
                ArrayList arrayList2 = new ArrayList();
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayListC) {
                    if (((ItemGroupData) obj).getContainerId() == id2) {
                        arrayList3.add(obj);
                    }
                }
                Iterator it2 = arrayList3.iterator();
                while (it2.hasNext()) {
                    arrayList2.add(Integer.valueOf(((ItemGroupData) it2.next()).getId()));
                }
                this.B = ((Number) nm.m.N0(arrayList2)).intValue();
                ArrayList arrayList4 = new ArrayList();
                SpaceDB spaceDB8 = this.f14888s;
                if (spaceDB8 == null) {
                    gi.k.Z("spaceDB");
                    throw null;
                }
                ArrayList arrayListD = spaceDB8.r().d();
                ArrayList<ItemData> arrayList5 = new ArrayList();
                for (Object obj2 : arrayListD) {
                    ItemData itemData = (ItemData) obj2;
                    if (itemData.getContainerType() == ContainerType.ITEM_GROUP && arrayList2.contains(Integer.valueOf(itemData.getContainerId()))) {
                        arrayList5.add(obj2);
                    }
                }
                for (ItemData itemData2 : arrayList5) {
                    if (itemData2.getType() == ItemType.FOLDER) {
                        arrayList4.add(Integer.valueOf(itemData2.getId()));
                    }
                    arrayList.add(itemData2);
                }
                Iterator it3 = arrayList4.iterator();
                while (it3.hasNext()) {
                    int iIntValue = ((Number) it3.next()).intValue();
                    SpaceDB spaceDB9 = this.f14888s;
                    if (spaceDB9 == null) {
                        gi.k.Z("spaceDB");
                        throw null;
                    }
                    arrayList.addAll(spaceDB9.r().g(iIntValue));
                }
            }
            try {
                int depth = xmlPullParser.getDepth();
                while (true) {
                    int next = xmlPullParser.next();
                    if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                        break;
                    }
                    if (next == 2) {
                        String name = xmlPullParser.getName();
                        LogTagBuildersKt.info(this, "tag " + name);
                        if (z2) {
                            gi.k.l(name, "tagName");
                            name = dn.n.x0(name);
                        }
                        if (gi.k.d(name, ParserConstants.TAG_FAVORITE)) {
                            if (displayType2 == DisplayType.MAIN) {
                                y(xmlPullParser);
                            } else {
                                z(xmlPullParser);
                            }
                        } else if (gi.k.d(name, ParserConstants.TAG_FOLDER)) {
                            A(xmlPullParser, z2);
                        }
                    }
                }
                v();
            } catch (IOException e3) {
                LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e3);
            } catch (XmlPullParserException e10) {
                LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e10);
            }
        }
    }

    public final void y(XmlPullParser xmlPullParser) {
        int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
        int i6 = -1;
        if (iC != -1 && this.f14894z != iC) {
            u(iC);
        }
        int i10 = iC == -1 ? -1 : this.f14893y;
        int i11 = this.f14891v + 1;
        this.f14891v = i11;
        ItemData itemDataJ = j(i11, i10, xmlPullParser, true);
        HiddenType type = HiddenType.Companion.getType(e0.c(this, xmlPullParser, ParserConstants.ATTR_HIDDEN));
        if (type == HiddenType.TSS) {
            boolean z2 = false;
            if (SemSystemProperties.getBoolean("mdc.singlesku", false) && !SemSystemProperties.getBoolean("mdc.singlesku.activated", false)) {
                z2 = true;
            }
            if (z2) {
                LogTagBuildersKt.info(this, "[parseApplication] HiddenFlagEnabled");
            } else {
                LogTagBuildersKt.info(this, "[parseApplication] change TSSHidden to Unhidden : " + itemDataJ);
                type = HiddenType.UNHIDDEN;
            }
        }
        itemDataJ.setHidden(type);
        if (iC != -1) {
            i6 = this.f14892x + 1;
            this.f14892x = i6;
        }
        itemDataJ.setRank(i6);
        SpaceDB spaceDB = this.f14888s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().l(itemDataJ);
        LogTagBuildersKt.info(this, "[parseApplication] " + itemDataJ);
    }

    public final void z(XmlPullParser xmlPullParser) {
        int iC = e0.c(this, xmlPullParser, ParserConstants.ATTR_SCREEN);
        if (iC != -1 && this.f14894z != iC) {
            u(iC);
        }
        MultiDisplayPosition multiDisplayPositionW = w(xmlPullParser, false);
        SpaceDB spaceDB = this.f14888s;
        if (spaceDB == null) {
            gi.k.Z("spaceDB");
            throw null;
        }
        spaceDB.r().n(multiDisplayPositionW);
        LogTagBuildersKt.info(this, "[parseApplicationForFront] " + multiDisplayPositionW);
    }
}
