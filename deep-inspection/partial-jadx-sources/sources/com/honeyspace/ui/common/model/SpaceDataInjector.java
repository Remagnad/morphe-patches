package com.honeyspace.ui.common.model;

import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import dagger.hilt.EntryPoints;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import mm.k;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes2.dex */
public final class SpaceDataInjector implements LogTag {

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;
    private List<k> hiddenComponents;
    private final HoneyDataSource honeyDataSource;
    private final String tag;

    @Inject
    public SpaceDataInjector(HoneyDataSource honeyDataSource) {
        gi.k.m(honeyDataSource, "honeyDataSource");
        this.honeyDataSource = honeyDataSource;
        this.tag = "SpaceDataInjector";
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0065  */
    private final void deleteOldHiddenItemsFromDB(List<? extends k> list) {
        Object next;
        boolean z2;
        Iterator<T> it = this.honeyDataSource.getHiddenAppList().iterator();
        while (it.hasNext()) {
            this.honeyDataSource.deleteItem((ItemData) it.next(), "delete hidden item before sync hidden item");
        }
        for (ItemData itemData : this.honeyDataSource.getHoneyData(ItemType.APP)) {
            Iterator<T> it2 = list.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
                k kVar = (k) next;
                if (gi.k.d(kVar.f17976e, itemData.getComponent())) {
                    if (gi.k.d(kVar.f17977h, String.valueOf(itemData.getProfileId()))) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
            } while (!z2);
            if (((k) next) != null) {
                this.honeyDataSource.deleteItem(itemData, "delete item before sync hidden item");
            }
        }
    }

    private final void insertNewHiddenItemsToDB(List<? extends k> list) {
        MultiDisplayPosition multiDisplayPosition;
        for (k kVar : list) {
            ItemData itemData = new ItemData(this.honeyDataSource.getNewHoneyId(), ItemType.APP, null, null, (String) kVar.f17976e, 0, null, null, null, 0, 0, Integer.parseInt((String) kVar.f17977h), 0, (HiddenType) kVar.f17978i, 0, 0, 0, null, 0, 0, null, -1, 0.0f, 0.0f, 0.0f, null, 0, 132110316, null);
            LogTagBuildersKt.info(this, "insert item for sync hidden - " + itemData);
            Rune.Companion companion = Rune.Companion;
            if (companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                itemData.setMultiDisplayPosition(new MultiDisplayPosition(this.honeyDataSource.getNewMultiDisplayPositionId(), itemData.getId(), DeviceStatusSource.Companion.getDISPLAY_COVER(), itemData.getContainerType(), -1, -1, -1, 0, 128, null));
            }
            this.honeyDataSource.insertItem(itemData);
            if (companion.getSUPPORT_FOLDABLE_COVER_HOME() && (multiDisplayPosition = itemData.getMultiDisplayPosition()) != null) {
                this.honeyDataSource.insertMultiDisplayPosition(multiDisplayPosition);
            }
        }
    }

    private final void parseHiddenComponent(XmlPullParser xmlPullParser) throws IOException {
        List<k> list;
        try {
            int depth = xmlPullParser.getDepth();
            this.hiddenComponents = new ArrayList();
            while (true) {
                int next = xmlPullParser.next();
                if ((next == 3 && xmlPullParser.getDepth() <= depth) || next == 1) {
                    return;
                }
                if (next == 2) {
                    String attributeValue = xmlPullParser.getAttributeValue(null, "component");
                    String attributeValue2 = xmlPullParser.getAttributeValue(null, ParserConstants.ATTR_PROFILE_ID);
                    String attributeValue3 = xmlPullParser.getAttributeValue(null, ParserConstants.ATTR_HIDDEN);
                    if (attributeValue3 != null && (list = this.hiddenComponents) != null) {
                        list.add(new k(attributeValue, attributeValue2, HiddenType.Companion.getType(Integer.parseInt(attributeValue3))));
                    }
                }
            }
        } catch (XmlPullParserException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during parse settings : " + e3);
        }
    }

    private final void parsePreviousSpaceData(byte[] bArr) throws XmlPullParserException, IOException {
        XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
        xmlPullParserNewPullParser.setInput(new ByteArrayInputStream(bArr), "UTF-8");
        try {
            int depth = xmlPullParserNewPullParser.getDepth();
            while (true) {
                int next = xmlPullParserNewPullParser.next();
                if ((next == 3 && xmlPullParserNewPullParser.getDepth() <= depth) || next == 1) {
                    return;
                }
                if (next == 2) {
                    String name = xmlPullParserNewPullParser.getName();
                    LogTagBuildersKt.info(this, "tag " + name);
                    if (gi.k.d(ParserConstants.TAG_HIDDEN_COMPONENTS, name)) {
                        parseHiddenComponent(xmlPullParserNewPullParser);
                    }
                }
            }
        } catch (XmlPullParserException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during parse space data : " + e3);
        }
    }

    public final HoneyGeneratedComponentManager<HoneySpaceComponent> getGeneratedComponentManager() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager != null) {
            return honeyGeneratedComponentManager;
        }
        gi.k.Z("generatedComponentManager");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void injectSpaceData(byte[] bArr) throws XmlPullParserException, IOException {
        gi.k.m(bArr, "previousSpaceData");
        parsePreviousSpaceData(bArr);
        List<k> list = this.hiddenComponents;
        if (list != null) {
            deleteOldHiddenItemsFromDB(list);
            insertNewHiddenItemsToDB(list);
            HoneySpacePackageSource honeySpacePackageSource = ((HoneySpacePackageSourceEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(getGeneratedComponentManager(), 0, 1, null), HoneySpacePackageSourceEntryPoint.class)).getHoneySpacePackageSource();
            honeySpacePackageSource.reloadHiddenItems();
            honeySpacePackageSource.reloadActiveItems();
        }
    }

    public final void setGeneratedComponentManager(HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager) {
        gi.k.m(honeyGeneratedComponentManager, "<set-?>");
        this.generatedComponentManager = honeyGeneratedComponentManager;
    }
}
