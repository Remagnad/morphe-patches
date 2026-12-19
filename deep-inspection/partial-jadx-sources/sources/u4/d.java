package u4;

import android.content.ComponentName;
import android.graphics.Bitmap;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.ExternalMethodActionType;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.ExternalMethodTarget;
import com.honeyspace.ui.common.data.SharedDataConstants;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class d extends p {
    public final mm.j A;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23536s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23537t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f23538u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public ItemType f23539v;
    public ComponentName w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f23540x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public String f23541y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Bitmap f23542z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23536s = nVar;
        this.f23537t = bundle;
        this.f23538u = -999;
        this.f23539v = ItemType.APP;
        this.A = gi.k.G(new g1.y(12, this));
        this.f23638j = "add_hotseat_item";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23537t;
        if (bundle == null || !j()) {
            return -4;
        }
        ItemType.Companion companion = ItemType.Companion;
        String string = bundle.getString(SALogging.Constants.Detail.KEY_TYPE, ItemType.APP.getValue());
        gi.k.l(string, "param.getString(KEY_ITEM_TYPE, ItemType.APP.value)");
        ItemType type = companion.getType(string);
        this.f23539v = type;
        int i6 = c.f23525a[type.ordinal()];
        if (i6 == 1) {
            ComponentName componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
            this.w = componentName;
            k(this.f23539v + " - " + componentName);
            int iA = a(this.w);
            if (iA != 0) {
                return iA;
            }
        } else if (i6 == 2) {
            this.f23540x = bundle.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
            this.f23541y = bundle.getString("intent");
            Bitmap bitmap = (Bitmap) bundle.getParcelable(ParserConstants.ATTR_ICON, Bitmap.class);
            this.f23542z = bitmap;
            k(this.f23539v + " - " + this.f23540x + ", " + this.f23541y + ", " + bitmap);
            if (this.f23540x == null || this.f23541y == null || this.f23542z == null) {
                return -4;
            }
        }
        this.f23538u = bundle.getInt("index", -999);
        int size = ((n) this.f23536s).f().getHoneyData(ContainerType.ITEM_GROUP, m()).size();
        int iE = e();
        int i10 = this.f23538u;
        if (i10 < 0 || size >= iE) {
            StringBuilder sbS = android.support.v4.media.e.s("request position is not valid. ", i10, ", ", size, " ");
            sbS.append(iE);
            k(sbS.toString());
            return -4;
        }
        if (i10 >= iE) {
            StringBuilder sbS2 = android.support.v4.media.e.s("request position(", i10, ") bigger than max count(", iE, "). change to ");
            sbS2.append(size);
            k(sbS2.toString());
            this.f23538u = size;
        }
        return this.f23640l;
    }

    @Override // u4.p
    public final void l() {
        q qVar = this.f23536s;
        HoneyDataSource honeyDataSourceF = ((n) qVar).f();
        List<ItemData> honeyData = honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, m());
        ArrayList<ItemData> arrayList = new ArrayList();
        Iterator<T> it = honeyData.iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            if (((ItemData) next).getRank() >= this.f23538u) {
                arrayList.add(next);
            }
        }
        for (ItemData itemData : arrayList) {
            itemData.setRank(itemData.getRank() + 1);
            honeyDataSourceF.updateItem(itemData);
        }
        int newHoneyId = honeyDataSourceF.getNewHoneyId();
        ItemType itemType = this.f23539v;
        ComponentName componentName = this.w;
        ItemData itemData2 = new ItemData(newHoneyId, itemType, this.f23540x, this.f23541y, componentName != null ? componentName.flattenToShortString() : null, 0, this.f23542z, null, null, 0, 0, 0, 0, null, 0, 0, this.f23538u, null, 0, 0, ContainerType.ITEM_GROUP, m(), 0.0f, 0.0f, 0.0f, null, 0, 131006368, null);
        honeyDataSourceF.insertItem(itemData2);
        this.f23643o = itemData2.getId();
        if (i()) {
            k("skip to send event to view");
            return;
        }
        MutableSharedFlow<ExternalMethodEvent> event = ((n) qVar).d().getEvent();
        ExternalMethodTarget externalMethodTarget = ExternalMethodTarget.HOTSEAT;
        ExternalMethodActionType externalMethodActionType = ExternalMethodActionType.ADD_ITEM;
        Bundle bundle = new Bundle();
        bundle.putInt(ExternalMethodEvent.ITEM_ID, itemData2.getId());
        bundle.putInt(ExternalMethodEvent.CONTAINER_ID, m());
        bundle.putInt(ExternalMethodEvent.RANK, this.f23538u);
        event.tryEmit(new ExternalMethodEvent(externalMethodTarget, externalMethodActionType, bundle));
    }

    public final int m() {
        return ((Number) this.A.getValue()).intValue();
    }
}
