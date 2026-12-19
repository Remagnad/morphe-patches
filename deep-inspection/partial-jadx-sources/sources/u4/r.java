package u4;

import android.hardware.input.InputManager;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.entity.MultiDisplayPosition;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class r extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23652s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f23653t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final JSONArray f23654u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f23655v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public DisplayType f23656x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23652s = nVar;
        this.f23653t = new ArrayList();
        this.f23654u = new JSONArray();
        this.f23655v = -102;
        this.f23656x = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        this.f23638j = "get_apps_item_info";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        ArrayList arrayList = this.f23653t;
        bundle.putCharSequenceArray("result_list", (CharSequence[]) arrayList.toArray(new String[0]));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            k((String) it.next());
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        n nVar = (n) this.f23652s;
        this.w = nVar.c().isCoverMainSyncEnabled();
        Object objD = n0.g.d(nVar.b(), InputManager.class);
        if (objD == null) {
            throw new IllegalStateException(android.support.v4.media.e.r("Cannot find system service ", kotlin.jvm.internal.a0.a(InputManager.class).b(), ".").toString());
        }
        int iSemGetLidState = ((InputManager) objD).semGetLidState();
        this.f23656x = (iSemGetLidState == -1 || iSemGetLidState != 1) ? DeviceStatusSource.Companion.getDISPLAY_MAIN() : DeviceStatusSource.Companion.getDISPLAY_COVER();
        if (this.w) {
            this.f23656x = DeviceStatusSource.Companion.getDISPLAY_COVER();
        }
        Iterator<T> it = nVar.f().getHoneyGroupData(d(HoneyType.APPLIST.getType(), this.f23656x), this.f23656x).iterator();
        int i6 = 0;
        while (true) {
            boolean zHasNext = it.hasNext();
            JSONArray jSONArray = this.f23654u;
            if (!zHasNext) {
                this.f23653t.add(jSONArray.toString());
                return;
            }
            Object next = it.next();
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            ItemGroupData itemGroupData = (ItemGroupData) next;
            if (itemGroupData.getDisplayType() == this.f23656x) {
                int id2 = itemGroupData.getId();
                HoneyDataSource honeyDataSourceF = nVar.f();
                for (ItemData itemData : honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, id2)) {
                    jSONArray.put(m(itemData, id2, i6, this.f23655v, false));
                    if (itemData.getType() == ItemType.FOLDER) {
                        for (ItemData itemData2 : honeyDataSourceF.getHoneyData(ContainerType.FOLDER, itemData.getId())) {
                            jSONArray.put(m(itemData2, id2, -1, itemData2.getContainerId(), true));
                        }
                    }
                }
                List<ItemData> hiddenAppList = nVar.f().getHiddenAppList();
                ArrayList arrayList = new ArrayList();
                for (Object obj : hiddenAppList) {
                    if (((ItemData) obj).getHidden() != HiddenType.UNHIDDEN) {
                        arrayList.add(obj);
                    }
                }
                Iterator it2 = arrayList.iterator();
                while (it2.hasNext()) {
                    jSONArray.put(m((ItemData) it2.next(), id2, i6, this.f23655v, false));
                }
            }
            i6 = i10;
        }
    }

    public final JSONObject m(ItemData itemData, int i6, int i10, int i11, boolean z2) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        int rank = itemData.getRank();
        if (this.f23656x == DeviceStatusSource.Companion.getDISPLAY_COVER() && !z2) {
            MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
            rank = multiDisplayPosition != null ? multiDisplayPosition.getRank() : 0;
        }
        jSONObject.put("id", itemData.getId());
        jSONObject.put("displayType", this.f23656x);
        jSONObject.put("page", i6);
        jSONObject.put(ParserConstants.ATTR_SCREEN, i10);
        jSONObject.put(SALogging.Constants.Detail.KEY_TYPE, itemData.getType().getValue());
        jSONObject.put("title", itemData.getTitle());
        jSONObject.put(ExternalMethodEvent.RANK, rank);
        jSONObject.put(ParserConstants.ATTR_PROFILE_ID, itemData.getProfileId());
        jSONObject.put("component", itemData.getComponent());
        jSONObject.put(ExternalMethodEvent.CONTAINER_ID, i11);
        jSONObject.put(ParserConstants.ATTR_HIDDEN, itemData.getHidden());
        jSONObject.put(ParserConstants.ATTR_COLOR, itemData.getColor());
        return jSONObject;
    }
}
