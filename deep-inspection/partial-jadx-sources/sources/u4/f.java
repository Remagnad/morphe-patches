package u4;

import android.content.ComponentName;
import android.graphics.Point;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.ui.common.GridOccupancy;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class f extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23566s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23567t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23568u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f23569v;
    public final ArrayList w;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23566s = nVar;
        this.f23567t = bundle;
        this.f23568u = -999;
        this.f23569v = new ArrayList();
        this.w = new ArrayList();
        this.f23638j = "add_icon_to_home";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        String str;
        ComponentName componentName;
        ArrayList arrayList;
        Bundle bundle = this.f23567t;
        if (bundle == null || !j()) {
            return -4;
        }
        int i6 = bundle.getInt("page", -999);
        this.f23568u = i6;
        if (i6 >= 0) {
            n nVar = (n) this.f23566s;
            ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(nVar.f().getHoneyGroupData(HoneyType.WORKSPACE.getType(), this.f23639k));
            if (i6 < (itemGroupData != null ? nVar.f().getHoneyGroupData(itemGroupData.getId(), this.f23639k).size() : 0)) {
                ArrayList arrayList2 = (ArrayList) bundle.getSerializable(ParserConstants.TAG_ITEM, ArrayList.class);
                if (arrayList2 != null) {
                    ArrayList<HashMap> arrayList3 = new ArrayList();
                    for (Object obj : arrayList2) {
                        if (obj instanceof HashMap) {
                            arrayList3.add(obj);
                        }
                    }
                    for (HashMap map : arrayList3) {
                        gi.k.k(map, "null cannot be cast to non-null type java.util.HashMap<kotlin.String, kotlin.Any>{ kotlin.collections.TypeAliasesKt.HashMap<kotlin.String, kotlin.Any> }");
                        Object obj2 = map.get("itemType");
                        gi.k.k(obj2, "null cannot be cast to non-null type kotlin.Int");
                        int iIntValue = ((Integer) obj2).intValue();
                        Object obj3 = map.get("point");
                        gi.k.k(obj3, "null cannot be cast to non-null type android.graphics.Point");
                        Point point = (Point) obj3;
                        if (iIntValue == 1) {
                            Object obj4 = map.get("folderName");
                            gi.k.k(obj4, "null cannot be cast to non-null type kotlin.String");
                            str = (String) obj4;
                        } else {
                            str = "";
                        }
                        String str2 = str;
                        if (iIntValue == 0) {
                            Object obj5 = map.get("component");
                            gi.k.k(obj5, "null cannot be cast to non-null type android.content.ComponentName");
                            componentName = (ComponentName) obj5;
                        } else {
                            componentName = null;
                        }
                        ComponentName componentName2 = componentName;
                        if (iIntValue == 1) {
                            Object obj6 = map.get("contents");
                            gi.k.k(obj6, "null cannot be cast to non-null type java.util.ArrayList<android.content.ComponentName>{ kotlin.collections.TypeAliasesKt.ArrayList<android.content.ComponentName> }");
                            arrayList = (ArrayList) obj6;
                        } else {
                            arrayList = new ArrayList();
                        }
                        this.w.add(new e(iIntValue, point.x, point.y, str2, componentName2, arrayList));
                    }
                }
                return 0;
            }
        }
        k("exceed page request.");
        return -4;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        ArrayList arrayList = this.f23569v;
        if (!arrayList.isEmpty()) {
            bundle.putInt("invocation_result", -2);
            bundle.putSerializable("failed_list", arrayList);
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        String str;
        ItemGroupData itemGroupData;
        f fVar = this;
        GridOccupancy gridOccupancy = new GridOccupancy(g(), h());
        n nVar = (n) fVar.f23566s;
        ItemGroupData itemGroupData2 = (ItemGroupData) nm.m.I0(nVar.f().getHoneyGroupData(HoneyType.WORKSPACE.getType(), fVar.f23639k));
        if (itemGroupData2 != null) {
            Iterator<T> it = nVar.f().getHoneyGroupData(itemGroupData2.getId(), fVar.f23639k).iterator();
            do {
                if (!it.hasNext()) {
                    throw new NoSuchElementException("Collection contains no element matching the predicate.");
                }
                itemGroupData = (ItemGroupData) it.next();
            } while (!(itemGroupData.getRank() == fVar.f23568u));
            int id2 = itemGroupData.getId();
            List<ItemData> allHoneyData = nVar.f().getAllHoneyData();
            ArrayList arrayList = new ArrayList();
            for (Object obj : allHoneyData) {
                ItemData itemData = (ItemData) obj;
                if (id2 == itemData.getContainerId() && itemData.getContainerType() == ContainerType.ITEM_GROUP) {
                    arrayList.add(obj);
                }
            }
            Iterator it2 = arrayList.iterator();
            while (it2.hasNext()) {
                gridOccupancy.markCells((ItemData) it2.next(), true);
            }
        }
        ArrayList arrayList2 = fVar.w;
        ArrayList<e> arrayList3 = new ArrayList();
        for (Object obj2 : arrayList2) {
            e eVar = (e) obj2;
            if (GridOccupancy.isOccupied$default(gridOccupancy, eVar.f23553b, eVar.f23554c, 0, 0, 12, null)) {
                arrayList3.add(obj2);
            }
        }
        for (e eVar2 : arrayList3) {
            eVar2.f23558g = false;
            ArrayList arrayList4 = fVar.f23569v;
            if (eVar2.f23552a == 0) {
                ComponentName componentName = eVar2.f23556e;
                if (componentName != null) {
                    arrayList4.add(componentName);
                }
            } else {
                arrayList4.addAll(eVar2.f23557f);
            }
            fVar.k("can't add item cellX : " + eVar2.f23553b + " cellY : " + eVar2.f23554c);
        }
        ArrayList arrayList5 = new ArrayList();
        for (Object obj3 : arrayList2) {
            e eVar3 = (e) obj3;
            if (eVar3.f23558g && eVar3.f23552a == 0) {
                arrayList5.add(obj3);
            }
        }
        Iterator it3 = arrayList5.iterator();
        while (true) {
            str = "page is not exist";
            if (it3.hasNext()) {
                e eVar4 = (e) it3.next();
                HoneyDataSource honeyDataSourceF = nVar.f();
                ArrayList arrayList6 = new ArrayList();
                Iterator it4 = it3;
                ItemGroupData itemGroupDataF = fVar.f(fVar.f23568u, fVar.f23639k, arrayList6);
                if (itemGroupDataF == null) {
                    fVar.k("page is not exist");
                    fVar.f23640l = -2;
                } else {
                    int newHoneyId = honeyDataSourceF.getNewHoneyId();
                    ItemType itemType = ItemType.APP;
                    String str2 = null;
                    String str3 = null;
                    ComponentName componentName2 = eVar4.f23556e;
                    ItemData itemData2 = new ItemData(newHoneyId, itemType, str2, str3, componentName2 != null ? componentName2.flattenToShortString() : null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, eVar4.f23553b, eVar4.f23554c, ContainerType.ITEM_GROUP, itemGroupDataF.getId(), 0.0f, 0.0f, 0.0f, null, 0, 130285548, null);
                    honeyDataSourceF.insertItem(itemData2);
                    fVar.f23643o = itemData2.getId();
                    if (i()) {
                        fVar.k("skip to send event to view");
                        break;
                    }
                    MutableSharedFlow<ExternalMethodEvent> event = nVar.d().getEvent();
                    ExternalMethodTarget externalMethodTarget = ExternalMethodTarget.WORKSPACE;
                    ExternalMethodActionType externalMethodActionType = ExternalMethodActionType.ADD_ITEM;
                    Bundle bundle = new Bundle();
                    bundle.putInt(ExternalMethodEvent.ITEM_ID, itemData2.getId());
                    bundle.putInt(ExternalMethodEvent.CONTAINER_ID, itemGroupDataF.getId());
                    bundle.putInt(ExternalMethodEvent.PAGE_RANK, itemGroupDataF.getRank());
                    bundle.putInt(ExternalMethodEvent.POSITION_X, eVar4.f23553b);
                    bundle.putInt(ExternalMethodEvent.POSITION_Y, eVar4.f23554c);
                    if (!arrayList6.isEmpty()) {
                        bundle.putIntArray(ExternalMethodEvent.ADDED_PAGE, nm.m.V0(arrayList6));
                    }
                    event.tryEmit(new ExternalMethodEvent(externalMethodTarget, externalMethodActionType, bundle));
                    fVar = this;
                    it3 = it4;
                }
            }
            break;
        }
        ArrayList arrayList7 = new ArrayList();
        for (Object obj4 : arrayList2) {
            e eVar5 = (e) obj4;
            if (eVar5.f23558g && eVar5.f23552a == 1) {
                arrayList7.add(obj4);
            }
        }
        Iterator it5 = arrayList7.iterator();
        while (it5.hasNext()) {
            e eVar6 = (e) it5.next();
            HoneyDataSource honeyDataSourceF2 = nVar.f();
            ArrayList arrayList8 = new ArrayList();
            ItemGroupData itemGroupDataF2 = f(this.f23568u, this.f23639k, arrayList8);
            if (itemGroupDataF2 == null) {
                k(str);
                this.f23640l = -2;
                return;
            }
            String str4 = str;
            Iterator it6 = it5;
            ItemData itemData3 = new ItemData(honeyDataSourceF2.getNewHoneyId(), ItemType.FOLDER, eVar6.f23555d, null, null, 0, null, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, eVar6.f23553b, eVar6.f23554c, ContainerType.ITEM_GROUP, itemGroupDataF2.getId(), 0.0f, 0.0f, 0.0f, null, 0, 130285560, null);
            Iterator it7 = eVar6.f23557f.iterator();
            int i6 = 0;
            while (it7.hasNext()) {
                honeyDataSourceF2.insertItem(new ItemData(honeyDataSourceF2.getNewHoneyId(), ItemType.APP, null, null, ((ComponentName) it7.next()).flattenToShortString(), 0, null, null, null, 0, 0, 0, 0, null, 0, 0, i6, null, 0, 0, ContainerType.FOLDER, itemData3.getId(), 0.0f, 0.0f, 0.0f, null, 0, 131006444, null));
                it7 = it7;
                i6++;
            }
            honeyDataSourceF2.insertItem(itemData3);
            this.f23643o = itemData3.getId();
            if (i()) {
                k("skip to send event to view");
                return;
            }
            MutableSharedFlow<ExternalMethodEvent> event2 = nVar.d().getEvent();
            ExternalMethodTarget externalMethodTarget2 = ExternalMethodTarget.WORKSPACE;
            n nVar2 = nVar;
            ExternalMethodActionType externalMethodActionType2 = ExternalMethodActionType.ADD_ITEM;
            Bundle bundle2 = new Bundle();
            bundle2.putInt(ExternalMethodEvent.ITEM_ID, itemData3.getId());
            bundle2.putInt(ExternalMethodEvent.CONTAINER_ID, itemGroupDataF2.getId());
            bundle2.putInt(ExternalMethodEvent.PAGE_RANK, itemGroupDataF2.getRank());
            bundle2.putInt(ExternalMethodEvent.POSITION_X, eVar6.f23553b);
            bundle2.putInt(ExternalMethodEvent.POSITION_Y, eVar6.f23554c);
            if (!arrayList8.isEmpty()) {
                bundle2.putIntArray(ExternalMethodEvent.ADDED_PAGE, nm.m.V0(arrayList8));
            }
            event2.tryEmit(new ExternalMethodEvent(externalMethodTarget2, externalMethodActionType2, bundle2));
            str = str4;
            nVar = nVar2;
            it5 = it6;
        }
    }
}
