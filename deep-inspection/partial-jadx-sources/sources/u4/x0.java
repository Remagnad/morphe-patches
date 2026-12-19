package u4;

import android.graphics.Point;
import android.os.Bundle;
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
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class x0 extends p {
    public final mm.j A;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23671s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23672t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23673u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23674v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f23675x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f23676y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f23677z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23671s = nVar;
        this.f23672t = bundle;
        this.f23673u = -1;
        this.f23674v = -1;
        this.w = -1;
        this.f23675x = 1;
        this.f23676y = 1;
        this.A = gi.k.G(new g1.y(13, this));
        this.f23638j = "make_empty_position";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        int i6;
        Bundle bundle = this.f23672t;
        if (bundle == null || !j()) {
            return -4;
        }
        int i10 = bundle.getInt("page", -1);
        this.f23673u = i10;
        if (i10 == -1) {
            return -4;
        }
        Point point = (Point) bundle.getParcelable("coordination_position", Point.class);
        if (point == null) {
            k("size is null");
            return -4;
        }
        int i11 = point.x;
        this.f23674v = i11;
        int i12 = point.y;
        this.w = i12;
        this.f23677z = i11 == -100 && i12 == -100;
        Point point2 = (Point) bundle.getParcelable("coordination_size", Point.class);
        if (point2 != null) {
            this.f23675x = point2.x - 1;
            this.f23676y = point2.y - 1;
            ((GridOccupancy) this.A.getValue()).markCells(this.f23674v, this.w, point2.x, point2.y, true);
        }
        if (!this.f23677z) {
            int i13 = this.f23675x;
            if (!(i13 >= 0 && this.f23674v + i13 < g() && (i6 = this.f23676y) >= 0 && this.w + i6 < h())) {
                k("not valid position to remove items");
                return -4;
            }
        }
        int i14 = this.f23673u;
        int i15 = this.f23674v;
        int i16 = this.w;
        int i17 = this.f23675x;
        int i18 = this.f23676y;
        StringBuilder sbS = android.support.v4.media.e.s("checkParams : ", i14, " ", i15, ", ");
        i4.e.u(sbS, i16, " - ", i17, ", ");
        sbS.append(i18);
        k(sbS.toString());
        return 0;
    }

    @Override // u4.p
    public final void l() {
        ArrayList arrayList = new ArrayList();
        n nVar = (n) this.f23671s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(honeyDataSourceF.getHoneyGroupData(HoneyType.WORKSPACE.getType(), this.f23639k));
        if (itemGroupData != null) {
            for (ItemGroupData itemGroupData2 : honeyDataSourceF.getHoneyGroupData(itemGroupData.getId(), this.f23639k)) {
                if (this.f23673u == -100 || itemGroupData2.getRank() == this.f23673u) {
                    List<ItemData> honeyData = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData2.getId());
                    ArrayList<ItemData> arrayList2 = new ArrayList();
                    for (Object obj : honeyData) {
                        ItemData itemData = (ItemData) obj;
                        boolean z2 = true;
                        if (!this.f23677z && (itemData.getSpanX() > 1 || itemData.getSpanY() > 1 ? !((GridOccupancy) this.A.getValue()).isOccupied(itemData.getPositionX(), itemData.getPositionY(), itemData.getSpanX(), itemData.getSpanY()) : itemData.getPositionX() < this.f23674v || itemData.getPositionX() > this.f23674v + this.f23675x || itemData.getPositionY() < this.w || itemData.getPositionY() > this.w + this.f23676y)) {
                            z2 = false;
                        }
                        if (z2) {
                            arrayList2.add(obj);
                        }
                    }
                    for (ItemData itemData2 : arrayList2) {
                        honeyDataSourceF.deleteItem(itemData2, "by external method");
                        arrayList.add(Integer.valueOf(itemData2.getId()));
                        if (itemData2.getType() == ItemType.FOLDER) {
                            for (ItemData itemData3 : honeyDataSourceF.getHoneyData(ContainerType.FOLDER, itemData2.getId())) {
                                honeyDataSourceF.deleteItem(itemData3, "by external method (folder)");
                                arrayList.add(Integer.valueOf(itemData3.getId()));
                            }
                        }
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            this.f23640l = -3;
        } else {
            if (i()) {
                k("skip to send event to view");
                return;
            }
            Bundle bundle = new Bundle();
            bundle.putIntArray(ExternalMethodEvent.ID_LIST, nm.m.V0(arrayList));
            nVar.d().getEvent().tryEmit(new ExternalMethodEvent(ExternalMethodTarget.WORKSPACE, ExternalMethodActionType.REMOVE_SHORTCUT, bundle));
        }
    }
}
