package u4;

import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.ui.common.GridOccupancy;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class e0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23559s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23560t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23561u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23559s = nVar;
        this.f23560t = bundle;
        this.f23561u = -999;
        this.f23638j = "get_home_occupancy";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23560t;
        if (bundle == null) {
            return -4;
        }
        int i6 = bundle.getInt("page", -999);
        this.f23561u = i6;
        if (i6 >= 0 && i6 <= 5) {
            return 0;
        }
        k("exceed page request.");
        return -4;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v4, types: [boolean[][], java.io.Serializable] */
    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l == 0) {
            GridOccupancy gridOccupancy = new GridOccupancy(g(), h());
            ArrayList<ItemData> arrayList = new ArrayList();
            q qVar = this.f23559s;
            int id2 = ((ItemGroupData) nm.m.H0(((n) qVar).f().getHoneyGroupData(HoneyType.WORKSPACE.getType(), this.f23639k))).getId();
            for (ItemGroupData itemGroupData : ((n) qVar).f().getHoneyGroupData(HoneyType.PAGE.getType(), this.f23639k)) {
                if (itemGroupData.getContainerId() == id2 && itemGroupData.getRank() == this.f23561u) {
                    int id3 = itemGroupData.getId();
                    List<ItemData> allHoneyData = ((n) qVar).f().getAllHoneyData();
                    ArrayList arrayList2 = new ArrayList();
                    for (Object obj : allHoneyData) {
                        ItemData itemData = (ItemData) obj;
                        if (id3 == itemData.getContainerId() && itemData.getContainerType() == ContainerType.ITEM_GROUP) {
                            arrayList2.add(obj);
                        }
                    }
                    Iterator it = arrayList2.iterator();
                    while (it.hasNext()) {
                        arrayList.add((ItemData) it.next());
                    }
                    for (ItemData itemData2 : arrayList) {
                        gi.k.l(itemData2, ParserConstants.TAG_ITEM);
                        gridOccupancy.markCells(itemData2, true);
                    }
                    bundle.putSerializable("gridOccupancy", gridOccupancy.getCells());
                }
            }
            throw new NoSuchElementException("Collection contains no element matching the predicate.");
        }
        return bundle;
    }
}
