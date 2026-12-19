package u4;

import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23532s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23533t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23534u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23535v;
    public int w;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23532s = nVar;
        this.f23533t = bundle;
        this.f23534u = -1;
        this.f23535v = -1;
        this.f23638j = "remove_page_from_home";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Object next;
        Bundle bundle = this.f23533t;
        if (bundle == null || !j()) {
            return -4;
        }
        int i6 = bundle.getInt("page", -1);
        this.f23534u = i6;
        if (i6 == -1) {
            k("invalid page : " + i6);
            return -3;
        }
        q qVar = this.f23532s;
        HoneyDataSource honeyDataSourceF = ((n) qVar).f();
        ItemGroupData itemGroupData = (ItemGroupData) nm.m.I0(honeyDataSourceF.getHoneyGroupData(HoneyType.WORKSPACE.getType(), this.f23639k));
        if (itemGroupData != null) {
            List<ItemGroupData> honeyGroupData = honeyDataSourceF.getHoneyGroupData(itemGroupData.getId(), this.f23639k);
            this.w = honeyGroupData.size();
            Iterator<T> it = honeyGroupData.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(this.f23534u == ((ItemGroupData) next).getRank()));
            ItemGroupData itemGroupData2 = (ItemGroupData) next;
            this.f23535v = itemGroupData2 != null ? itemGroupData2.getId() : -1;
        }
        int i10 = this.f23534u;
        int i11 = this.w;
        if (i10 >= i11) {
            k("wrong page rank : " + i10 + " >= " + i11);
            return -3;
        }
        if (this.f23535v == -1) {
            k("invalid page id : " + i10);
            return -3;
        }
        if (i11 == 1 && i10 == 0) {
            return -2;
        }
        return (!((n) qVar).g().isHomeOnlySpace() || ((n) qVar).f().getHoneyData(ContainerType.ITEM_GROUP, this.f23535v).isEmpty()) ? 0 : -2;
    }

    @Override // u4.p
    public final void l() {
        q qVar = this.f23532s;
        HoneyDataSource honeyDataSourceF = ((n) qVar).f();
        ItemGroupData honeyGroupData = honeyDataSourceF.getHoneyGroupData(this.f23535v);
        if (honeyGroupData != null) {
            if (i()) {
                honeyDataSourceF.deleteItemGroup(honeyGroupData, "by external method(remove page)");
                k("skip to send event to view");
            } else {
                Bundle bundle = new Bundle();
                bundle.putInt(ExternalMethodEvent.CONTAINER_ID, this.f23535v);
                ((n) qVar).d().getEvent().tryEmit(new ExternalMethodEvent(ExternalMethodTarget.WORKSPACE, ExternalMethodActionType.REMOVE_PAGE, bundle));
            }
        }
    }
}
