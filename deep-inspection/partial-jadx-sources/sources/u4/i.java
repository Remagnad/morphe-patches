package u4;

import android.content.ComponentName;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.ui.common.data.SharedDataConstants;
import java.util.ArrayList;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class i extends p {
    public String A;
    public Bitmap B;
    public int C;
    public int D;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23593s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23594t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23595u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23596v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ItemType f23597x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ComponentName f23598y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public String f23599z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23593s = nVar;
        this.f23594t = bundle;
        this.f23595u = -999;
        this.f23596v = -1;
        this.w = -1;
        this.f23597x = ItemType.APP;
        this.C = -1;
        this.D = -1;
        this.f23638j = "add_shortcut";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        mm.n nVar;
        Bundle bundle = this.f23594t;
        if (bundle == null || !j()) {
            return -4;
        }
        ItemType.Companion companion = ItemType.Companion;
        String string = bundle.getString(SALogging.Constants.Detail.KEY_TYPE, ItemType.APP.getValue());
        gi.k.l(string, "param.getString(KEY_ITEM_TYPE, ItemType.APP.value)");
        ItemType type = companion.getType(string);
        this.f23597x = type;
        int i6 = h.f23585a[type.ordinal()];
        if (i6 == 1) {
            ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
            this.f23598y = componentName;
            k(this.f23597x + " - " + componentName);
            int iA = a(this.f23598y);
            if (iA != 0) {
                return iA;
            }
        } else if (i6 == 2) {
            this.f23599z = bundle.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            this.A = bundle.getString("intent");
            Bitmap bitmap = (Bitmap) bundle.getParcelable(ParserConstants.ATTR_ICON, Bitmap.class);
            this.B = bitmap;
            k(this.f23597x + " - " + this.f23599z + ", " + this.A + ", " + bitmap);
            if (this.f23599z == null || this.A == null || this.B == null) {
                return -4;
            }
        }
        this.D = bundle.getInt("replace_id", -1);
        this.C = bundle.getInt("target_folder_id", -1);
        int i10 = this.D;
        q qVar = this.f23593s;
        if (i10 != -1) {
            ItemData honeyData = ((n) qVar).f().getHoneyData(this.D);
            if (honeyData == null) {
                nVar = null;
            } else {
                if (honeyData.getContainerType() != ContainerType.FOLDER || honeyData.getContainerId() != this.C) {
                    k("replace item is not folder child " + this.D + " " + this.C);
                    return -3;
                }
                nVar = mm.n.f17980a;
            }
            if (nVar == null) {
                return -3;
            }
        }
        if (this.C != -1) {
            ItemData honeyData2 = ((n) qVar).f().getHoneyData(this.C);
            if (honeyData2 != null && honeyData2.getType() == ItemType.FOLDER) {
                return 0;
            }
            k("target folder not found " + this.C);
            return -3;
        }
        if (bundle.getBoolean("add_to_last_position", false)) {
            this.f23645q = true;
            return 0;
        }
        if (bundle.getBoolean("add_to_empty_position", false)) {
            this.f23646r = true;
            return 0;
        }
        int i11 = bundle.getInt("page", -999);
        this.f23595u = i11;
        if (i11 < 0 || i11 > 5) {
            k("exceed page request.");
            return -4;
        }
        Point point = (Point) bundle.getParcelable("coordination_position", Point.class);
        if (this.f23595u != -999 && point != null) {
            this.f23596v = point.x;
            this.w = point.y;
        }
        int i12 = this.f23596v;
        if (i12 < 0 || this.w < 0) {
            k("request position is not valid");
            return -4;
        }
        if (i12 >= g() || this.w >= h()) {
            k("request position exceed current grid. so add to empty position");
            this.f23596v = -1;
            this.w = -1;
            this.f23646r = true;
        }
        return this.f23640l;
    }

    @Override // u4.p
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        return super.get();
    }

    @Override // u4.p, java.util.function.Supplier
    public final Object get() {
        return super.get();
    }

    @Override // u4.p
    public final void l() {
        int id2;
        int i6;
        ItemData honeyData;
        n nVar = (n) this.f23593s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        boolean z2 = this.C != -1;
        ArrayList arrayList = new ArrayList();
        ItemGroupData itemGroupDataF = z2 ? null : f(this.f23595u, this.f23639k, arrayList);
        if (!z2 && itemGroupDataF == null) {
            k("page is not exist");
            this.f23640l = -2;
            return;
        }
        ContainerType containerType = z2 ? ContainerType.FOLDER : ContainerType.ITEM_GROUP;
        if (z2) {
            id2 = this.C;
        } else {
            id2 = itemGroupDataF != null ? itemGroupDataF.getId() : -1;
        }
        int newHoneyId = honeyDataSourceF.getNewHoneyId();
        ItemType itemType = this.f23597x;
        ComponentName componentName = this.f23598y;
        ItemData itemData = new ItemData(newHoneyId, itemType, this.f23599z, this.A, componentName != null ? componentName.flattenToShortString() : null, 0, this.B, null, null, 0, 0, 0, 0, null, 0, 0, 0, null, this.f23596v, this.w, containerType, id2, 0.0f, 0.0f, 0.0f, null, 0, 130285472, null);
        honeyDataSourceF.insertItem(itemData);
        this.f23643o = itemData.getId();
        if (i()) {
            k("skip to send event to view");
            if (!z2 || (i6 = this.D) == -1 || (honeyData = honeyDataSourceF.getHoneyData(i6)) == null) {
                return;
            }
            itemData.setRank(honeyData.getRank());
            honeyDataSourceF.updateItem(itemData);
            honeyDataSourceF.deleteItem(honeyData, "external method - replace without view event");
            return;
        }
        MutableSharedFlow<ExternalMethodEvent> event = nVar.d().getEvent();
        ExternalMethodTarget externalMethodTarget = z2 ? ExternalMethodTarget.FOLDER : ExternalMethodTarget.WORKSPACE;
        ExternalMethodActionType externalMethodActionType = (!z2 || this.D == -1) ? ExternalMethodActionType.ADD_ITEM : ExternalMethodActionType.REPLACE_ITEM;
        Bundle bundle = new Bundle();
        bundle.putInt(ExternalMethodEvent.ITEM_ID, itemData.getId());
        bundle.putInt(ExternalMethodEvent.CONTAINER_ID, id2);
        bundle.putInt(ExternalMethodEvent.PAGE_RANK, itemGroupDataF != null ? itemGroupDataF.getRank() : -1);
        bundle.putInt(ExternalMethodEvent.POSITION_X, this.f23596v);
        bundle.putInt(ExternalMethodEvent.POSITION_Y, this.w);
        bundle.putInt(ExternalMethodEvent.FOLDER_ID, this.C);
        bundle.putInt(ExternalMethodEvent.REPLACE_ID, this.D);
        if (!arrayList.isEmpty()) {
            bundle.putIntArray(ExternalMethodEvent.ADDED_PAGE, nm.m.V0(arrayList));
        }
        event.tryEmit(new ExternalMethodEvent(externalMethodTarget, externalMethodActionType, bundle));
    }
}
