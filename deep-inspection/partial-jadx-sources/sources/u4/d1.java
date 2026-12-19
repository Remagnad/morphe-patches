package u4;

import android.content.ComponentName;
import android.content.Intent;
import android.os.Bundle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.sdk.source.entity.ComponentKey;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d1 extends p {
    public final ArrayList A;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23545s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23546t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ComponentName f23547u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23548v;
    public String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f23549x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f23550y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public String f23551z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d1(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23545s = nVar;
        this.f23546t = bundle;
        this.f23548v = UserHandleWrapper.INSTANCE.getMyUserId();
        this.f23549x = -1;
        this.f23550y = -1;
        this.A = new ArrayList();
        this.f23638j = "remove_shortcut";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23546t;
        if (bundle == null) {
            return -4;
        }
        int i6 = bundle.getInt("target_item_id", -1);
        this.f23549x = i6;
        if (i6 != -1) {
            return 0;
        }
        if (!j()) {
            return -4;
        }
        this.f23551z = bundle.getString(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE);
        ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
        this.f23547u = componentName;
        if (componentName == null && this.f23551z == null) {
            return -4;
        }
        q qVar = this.f23545s;
        if (componentName != null) {
            HoneySystemSource honeySystemSource = ((n) qVar).honeySystemSource;
            Object obj = null;
            if (honeySystemSource == null) {
                gi.k.Z("honeySystemSource");
                throw null;
            }
            for (Object obj2 : honeySystemSource.getPackageSource().getActivityList()) {
                if (gi.k.d(((ComponentKey) obj2).getComponentName(), this.f23547u)) {
                    obj = obj2;
                    break;
                }
            }
            if (((ComponentKey) obj) == null) {
                return -3;
            }
        }
        this.f23548v = bundle.getInt("user_id", UserHandleWrapper.INSTANCE.getMyUserId());
        this.w = bundle.getString("shortcut_id");
        ArrayList arrayList = this.A;
        arrayList.add(this.f23639k);
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && this.w != null && !((n) qVar).g().isHomeOnlySpace()) {
            k("check cover display with " + this.f23639k);
            arrayList.add(DisplayType.COVER);
        }
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0136  */
    @Override // u4.p
    public final void l() {
        boolean z2;
        boolean z3;
        String intent;
        Intent uri;
        ArrayList arrayList = new ArrayList();
        n nVar = (n) this.f23545s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        int i6 = this.f23549x;
        if (i6 != -1) {
            ItemData honeyData = honeyDataSourceF.getHoneyData(i6);
            if (honeyData != null) {
                honeyDataSourceF.deleteItem(honeyData, "by external method");
                arrayList.add(Integer.valueOf(honeyData.getId()));
                if (honeyData.getContainerType() == ContainerType.FOLDER) {
                    this.f23550y = honeyData.getContainerId();
                }
            }
        } else {
            for (DisplayType displayType : this.A) {
                Iterator<T> it = honeyDataSourceF.getHoneyGroupData(HoneyType.WORKSPACE.getType(), displayType).iterator();
                while (it.hasNext()) {
                    Iterator<T> it2 = honeyDataSourceF.getHoneyGroupData(((ItemGroupData) it.next()).getId(), displayType).iterator();
                    while (it2.hasNext()) {
                        List<ItemData> honeyData2 = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, ((ItemGroupData) it2.next()).getId());
                        ArrayList<ItemData> arrayList2 = new ArrayList();
                        for (Object obj : honeyData2) {
                            ItemData itemData = (ItemData) obj;
                            if (itemData.getType() == ItemType.WIDGET || itemData.getType() == ItemType.STACKED_WIDGET) {
                                z2 = false;
                                z3 = z2;
                            } else {
                                if (this.f23551z != null) {
                                    String component = itemData.getComponent();
                                    if (component != null) {
                                        ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(component);
                                        if (!gi.k.d(componentNameUnflattenFromString != null ? componentNameUnflattenFromString.getPackageName() : null, this.f23551z) || itemData.getProfileId() != this.f23548v) {
                                        }
                                    }
                                    z3 = false;
                                } else {
                                    ComponentName componentName = this.f23547u;
                                    gi.k.k(componentName, "null cannot be cast to non-null type android.content.ComponentName");
                                    if (this.w != null) {
                                        if (itemData.getType() == ItemType.DEEP_SHORTCUT && itemData.getProfileId() == this.f23548v && (intent = itemData.getIntent()) != null) {
                                            z2 = false;
                                            try {
                                                uri = Intent.parseUri(intent, 0);
                                            } catch (URISyntaxException unused) {
                                                uri = null;
                                            }
                                            if (uri != null) {
                                                String stringExtra = uri.getStringExtra("shortcut_id");
                                                if (!gi.k.d(componentName, uri.getComponent()) || !gi.k.d(this.w, stringExtra)) {
                                                }
                                            }
                                        } else {
                                            z2 = false;
                                        }
                                        z3 = z2;
                                    } else {
                                        z2 = false;
                                        if (!gi.k.d(itemData.getComponent(), componentName.flattenToShortString()) || itemData.getProfileId() != this.f23548v) {
                                            z3 = z2;
                                        }
                                    }
                                }
                                z3 = true;
                            }
                            if (z3) {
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
        }
        if (!(!arrayList.isEmpty())) {
            this.f23640l = -3;
            return;
        }
        if (this.w == null && i()) {
            k("skip to send event to view");
            return;
        }
        Bundle bundle = new Bundle();
        bundle.putIntArray(ExternalMethodEvent.ID_LIST, nm.m.V0(arrayList));
        int i10 = this.f23550y;
        if (i10 != -1) {
            bundle.putInt(ExternalMethodEvent.FOLDER_ID, i10);
        }
        nVar.d().getEvent().tryEmit(new ExternalMethodEvent(this.f23550y != -1 ? ExternalMethodTarget.FOLDER : ExternalMethodTarget.WORKSPACE, ExternalMethodActionType.REMOVE_SHORTCUT, bundle));
    }
}
