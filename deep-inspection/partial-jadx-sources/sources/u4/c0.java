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
public final class c0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23526s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f23527t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final JSONArray f23528u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int f23529v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f23530x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public DisplayType f23531y;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23526s = nVar;
        this.f23527t = new ArrayList();
        this.f23528u = new JSONArray();
        this.f23529v = -100;
        this.w = -101;
        this.f23531y = DeviceStatusSource.Companion.getDISPLAY_MAIN();
        this.f23638j = "get_home_only_item_info";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        ArrayList arrayList = this.f23527t;
        bundle.putCharSequenceArray("result_list", (CharSequence[]) arrayList.toArray(new String[0]));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            k((String) it.next());
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        n nVar = (n) this.f23526s;
        this.f23530x = nVar.c().isCoverMainSyncEnabled();
        Object objD = n0.g.d(nVar.b(), InputManager.class);
        if (objD == null) {
            throw new IllegalStateException(android.support.v4.media.e.r("Cannot find system service ", kotlin.jvm.internal.a0.a(InputManager.class).b(), ".").toString());
        }
        int iSemGetLidState = ((InputManager) objD).semGetLidState();
        this.f23531y = (iSemGetLidState == -1 || iSemGetLidState != 1) ? DeviceStatusSource.Companion.getDISPLAY_MAIN() : DeviceStatusSource.Companion.getDISPLAY_COVER();
        if (this.f23530x) {
            this.f23531y = DeviceStatusSource.Companion.getDISPLAY_COVER();
        }
        HoneyDataSource honeyDataSourceF = nVar.f();
        int i6 = 0;
        int i10 = 0;
        for (Object obj : honeyDataSourceF.getHoneyGroupData(d(HoneyType.WORKSPACE.getType(), this.f23531y), this.f23531y)) {
            int i11 = i10 + 1;
            if (i10 < 0) {
                uh.a.k0();
                throw null;
            }
            ItemGroupData itemGroupData = (ItemGroupData) obj;
            if (itemGroupData.getDisplayType() == this.f23531y) {
                m(itemGroupData.getId(), itemGroupData.getRank(), this.f23529v);
            }
            i10 = i11;
        }
        DisplayType displayType = this.f23531y;
        DisplayType display_cover = DeviceStatusSource.Companion.getDISPLAY_COVER();
        int i12 = this.w;
        if (displayType == display_cover) {
            m(d(HoneyType.HOTSEAT.getType(), this.f23531y), 0, i12);
        } else {
            for (Object obj2 : honeyDataSourceF.getHoneyGroupData(d(HoneyType.HOME_SCREEN.getType(), this.f23531y), this.f23531y)) {
                int i13 = i6 + 1;
                if (i6 < 0) {
                    uh.a.k0();
                    throw null;
                }
                ItemGroupData itemGroupData2 = (ItemGroupData) obj2;
                if (itemGroupData2.getDisplayType() == this.f23531y) {
                    m(itemGroupData2.getId(), i6, i12);
                }
                i6 = i13;
            }
        }
        this.f23527t.add(this.f23528u.toString());
    }

    public final void m(int i6, int i10, int i11) {
        JSONArray jSONArray;
        n nVar = (n) this.f23526s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        Iterator<T> it = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, i6).iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            jSONArray = this.f23528u;
            if (!zHasNext) {
                break;
            }
            ItemData itemData = (ItemData) it.next();
            jSONArray.put(n(itemData, i6, i10, i11, false));
            if (itemData.getType() == ItemType.FOLDER) {
                for (ItemData itemData2 : honeyDataSourceF.getHoneyData(ContainerType.FOLDER, itemData.getId())) {
                    jSONArray.put(n(itemData2, i6, -1, itemData2.getContainerId(), true));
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
            jSONArray.put(n((ItemData) it2.next(), i6, i10, i11, false));
        }
    }

    public final JSONObject n(ItemData itemData, int i6, int i10, int i11, boolean z2) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        int rank = itemData.getRank();
        int positionX = itemData.getPositionX();
        int positionY = itemData.getPositionY();
        if (this.f23531y == DeviceStatusSource.Companion.getDISPLAY_COVER() && !z2) {
            MultiDisplayPosition multiDisplayPosition = itemData.getMultiDisplayPosition();
            int rank2 = multiDisplayPosition != null ? multiDisplayPosition.getRank() : 0;
            MultiDisplayPosition multiDisplayPosition2 = itemData.getMultiDisplayPosition();
            positionX = multiDisplayPosition2 != null ? multiDisplayPosition2.getPositionX() : 0;
            MultiDisplayPosition multiDisplayPosition3 = itemData.getMultiDisplayPosition();
            positionY = multiDisplayPosition3 != null ? multiDisplayPosition3.getPositionY() : 0;
            rank = rank2;
        }
        jSONObject.put("id", itemData.getId());
        jSONObject.put("displayType", this.f23531y);
        jSONObject.put("page", i6);
        jSONObject.put(ParserConstants.ATTR_SCREEN, i10);
        jSONObject.put(SALogging.Constants.Detail.KEY_TYPE, itemData.getType().getValue());
        jSONObject.put("title", itemData.getTitle());
        jSONObject.put(ExternalMethodEvent.RANK, rank);
        jSONObject.put(ParserConstants.ATTR_PROFILE_ID, itemData.getProfileId());
        jSONObject.put("component", itemData.getComponent());
        jSONObject.put(ExternalMethodEvent.CONTAINER_ID, i11);
        jSONObject.put(ExternalMethodEvent.POSITION_X, positionX);
        jSONObject.put(ExternalMethodEvent.POSITION_Y, positionY);
        jSONObject.put(ParserConstants.ATTR_HIDDEN, itemData.getHidden());
        jSONObject.put(ParserConstants.ATTR_COLOR, itemData.getColor());
        return jSONObject;
    }
}
