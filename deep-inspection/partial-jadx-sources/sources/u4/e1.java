package u4;

import android.content.ComponentName;
import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class e1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23562s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23563t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ComponentName f23564u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23565v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23562s = nVar;
        this.f23563t = bundle;
        this.f23565v = UserHandleWrapper.INSTANCE.getMyUserId();
        this.f23638j = "remove_shortcut";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23563t;
        if (bundle == null || !j()) {
            return -4;
        }
        ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
        this.f23564u = componentName;
        if (componentName == null) {
            k("component name is null");
            return -4;
        }
        this.f23565v = bundle.getInt("user_id", UserHandleWrapper.INSTANCE.getMyUserId());
        return 0;
    }

    @Override // u4.p
    public final void l() {
        ArrayList arrayList = new ArrayList();
        ComponentName componentName = this.f23564u;
        q qVar = this.f23562s;
        if (componentName != null) {
            HoneyDataSource honeyDataSourceF = ((n) qVar).f();
            Iterator<T> it = honeyDataSourceF.getHoneyGroupData(HoneyType.WORKSPACE.getType(), this.f23639k).iterator();
            while (it.hasNext()) {
                Iterator<T> it2 = honeyDataSourceF.getHoneyGroupData(((ItemGroupData) it.next()).getId(), this.f23639k).iterator();
                while (it2.hasNext()) {
                    List<ItemData> honeyData = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, ((ItemGroupData) it2.next()).getId());
                    ArrayList<ItemData> arrayList2 = new ArrayList();
                    for (Object obj : honeyData) {
                        ItemData itemData = (ItemData) obj;
                        if (gi.k.d(itemData.getComponent(), componentName.flattenToShortString()) && itemData.getProfileId() == this.f23565v) {
                            arrayList2.add(obj);
                        }
                    }
                    for (ItemData itemData2 : arrayList2) {
                        honeyDataSourceF.deleteItem(itemData2, "by external method");
                        arrayList.add(Integer.valueOf(itemData2.getId()));
                    }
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
            ((n) qVar).d().getEvent().tryEmit(new ExternalMethodEvent(ExternalMethodTarget.WORKSPACE, ExternalMethodActionType.REMOVE_WIDGET, bundle));
        }
    }
}
