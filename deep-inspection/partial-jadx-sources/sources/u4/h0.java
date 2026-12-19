package u4;

import android.content.ComponentName;
import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23586s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23587t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23588u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f23589v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23586s = nVar;
        this.f23587t = bundle;
        this.f23588u = -999;
        this.f23638j = "get_hotseat_item";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23587t;
        if (bundle == null || !j()) {
            return -4;
        }
        this.f23588u = bundle.getInt("index", -999);
        boolean z2 = bundle.getBoolean("get_all_component", false);
        this.f23589v = z2;
        if (z2) {
            return 0;
        }
        int i6 = this.f23588u;
        return (i6 < 0 || i6 >= e()) ? -4 : 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Object next;
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        q qVar = this.f23586s;
        HoneyDataSource honeyDataSourceF = ((n) qVar).f();
        List<ItemGroupData> honeyGroupData = honeyDataSourceF.getHoneyGroupData(HoneyType.HOTSEAT.getType(), this.f23639k);
        if (honeyGroupData.isEmpty()) {
            k("hotseat not founded. displayType=" + this.f23639k);
            bundle.putInt("invocation_result", -3);
            return bundle;
        }
        int id2 = honeyGroupData.get(0).getId();
        if (this.f23589v) {
            ArrayList arrayList = new ArrayList();
            HoneyDataSource honeyDataSourceF2 = ((n) qVar).f();
            for (ItemData itemData : honeyDataSourceF2.getHoneyData(ContainerType.ITEM_GROUP, id2)) {
                int i6 = g0.f23581a[itemData.getType().ordinal()];
                if (i6 == 1) {
                    String component = itemData.getComponent();
                    if (component != null) {
                        arrayList.add(component);
                    }
                } else if (i6 == 2) {
                    Iterator<T> it = honeyDataSourceF2.getHoneyData(ContainerType.FOLDER, itemData.getId()).iterator();
                    while (it.hasNext()) {
                        String component2 = ((ItemData) it.next()).getComponent();
                        if (component2 != null) {
                            arrayList.add(component2);
                        }
                    }
                }
            }
            bundle.putCharSequenceArray("result_list", (CharSequence[]) arrayList.toArray(new String[0]));
            return bundle;
        }
        Iterator<T> it2 = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, id2).iterator();
        do {
            if (!it2.hasNext()) {
                next = null;
                break;
            }
            next = it2.next();
        } while (!(((ItemData) next).getRank() == this.f23588u));
        ItemData itemData2 = (ItemData) next;
        if (itemData2 == null) {
            k("item not founded. rank=" + this.f23588u);
            bundle.putInt("invocation_result", -3);
            return bundle;
        }
        if (itemData2.getType() == ItemType.APP) {
            String component3 = itemData2.getComponent();
            bundle.putParcelable("component", ComponentName.unflattenFromString(component3 != null ? component3 : ""));
            bundle.putInt("user_id", itemData2.getProfileId());
        } else {
            String intent = itemData2.getIntent();
            bundle.putString("intent", intent != null ? intent : "");
        }
        return bundle;
    }
}
