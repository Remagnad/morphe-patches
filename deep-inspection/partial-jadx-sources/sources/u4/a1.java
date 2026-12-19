package u4;

import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class a1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23506s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23507t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23508u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23506s = nVar;
        this.f23507t = bundle;
        this.f23508u = -1;
        this.f23638j = "remove_hotseat_item";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23507t;
        if (bundle == null || !j()) {
            return -4;
        }
        int i6 = bundle.getInt("index", -1);
        this.f23508u = i6;
        if (i6 == -1) {
            return -4;
        }
        return (i6 == -100 || e() >= this.f23508u) ? 0 : -2;
    }

    @Override // u4.p
    public final void l() {
        ArrayList arrayList = new ArrayList();
        n nVar = (n) this.f23506s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(honeyDataSourceF.getHoneyGroupData(HoneyType.HOTSEAT.getType(), this.f23639k));
        if (itemGroupData != null) {
            for (ItemData itemData : honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId())) {
                if (this.f23508u == -100 || itemData.getRank() == this.f23508u) {
                    honeyDataSourceF.deleteItem(itemData, "by external method");
                    arrayList.add(Integer.valueOf(itemData.getId()));
                }
            }
            if (this.f23508u != -100) {
                List<ItemData> honeyData = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId());
                ArrayList<ItemData> arrayList2 = new ArrayList();
                for (Object obj : honeyData) {
                    if (((ItemData) obj).getRank() > this.f23508u) {
                        arrayList2.add(obj);
                    }
                }
                for (ItemData itemData2 : arrayList2) {
                    itemData2.setRank(itemData2.getRank() - 1);
                    honeyDataSourceF.updateItem(itemData2);
                }
            }
        }
        if (!(!arrayList.isEmpty())) {
            this.f23640l = -3;
        } else {
            if (i()) {
                k("skip to send event to view");
                return;
            }
            Bundle bundle = new Bundle();
            bundle.putIntArray(ExternalMethodEvent.ID_LIST, nm.m.V0(arrayList));
            nVar.d().getEvent().tryEmit(new ExternalMethodEvent(ExternalMethodTarget.HOTSEAT, ExternalMethodActionType.REMOVE_SHORTCUT, bundle));
        }
    }
}
