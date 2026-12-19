package u4;

import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23659s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f23660t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23659s = nVar;
        this.f23660t = new ArrayList();
        this.f23638j = "get_widget_info";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        ArrayList arrayList = this.f23660t;
        bundle.putCharSequenceArray("result_list", (CharSequence[]) arrayList.toArray(new String[0]));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            k((String) it.next());
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        DisplayType displayType;
        int iD;
        q qVar = this.f23659s;
        HoneyDataSource honeyDataSourceF = ((n) qVar).f();
        DeviceStatusSource deviceStatusSource = ((n) qVar).deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        Iterator<T> it = deviceStatusSource.getSupportDisplayList().iterator();
        while (it.hasNext() && (iD = d(HoneyType.WORKSPACE.getType(), (displayType = (DisplayType) it.next()))) != -1) {
            Iterator<T> it2 = honeyDataSourceF.getHoneyGroupData(iD, displayType).iterator();
            while (it2.hasNext()) {
                for (ItemData itemData : honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, ((ItemGroupData) it2.next()).getId())) {
                    int i6 = r0.f23657a[itemData.getType().ordinal()];
                    ArrayList arrayList = this.f23660t;
                    if (i6 == 1) {
                        String component = itemData.getComponent();
                        if (component != null) {
                            arrayList.add(component);
                        }
                    } else if (i6 == 2) {
                        Iterator<T> it3 = honeyDataSourceF.getHoneyData(ContainerType.STACK_WIDGET, itemData.getId()).iterator();
                        while (it3.hasNext()) {
                            String component2 = ((ItemData) it3.next()).getComponent();
                            if (component2 != null) {
                                arrayList.add(component2);
                            }
                        }
                    }
                }
            }
        }
    }
}
