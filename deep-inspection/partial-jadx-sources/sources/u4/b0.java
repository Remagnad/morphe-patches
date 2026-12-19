package u4;

import android.content.ComponentName;
import android.content.Intent;
import android.graphics.Point;
import android.os.Bundle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.entity.ItemGroupData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.ui.common.data.SharedDataConstants;
import java.net.URISyntaxException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class b0 extends p {
    public String A;
    public boolean B;
    public boolean C;
    public String D;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23516s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23517t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f23518u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23519v;
    public String w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public String f23520x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f23521y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Point f23522z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23516s = nVar;
        this.f23517t = bundle;
        this.f23518u = new ArrayList();
        this.f23519v = -1;
        this.w = "���";
        this.f23520x = "���";
        this.f23521y = -1;
        this.A = "";
        this.C = true;
        this.D = "app_and_shortcut";
        this.f23638j = "get_home_item_info";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23517t;
        gi.k.k(bundle, "null cannot be cast to non-null type android.os.Bundle");
        this.f23519v = bundle.getInt("target_item_id", -1);
        String string = bundle.getString("component", "���");
        gi.k.l(string, "param.getString(KEY_COMPONENT_NAME, EXCEPT_CHAR)");
        this.w = string;
        String string2 = bundle.getString("intent", "���");
        gi.k.l(string2, "param.getString(KEY_INTENT, EXCEPT_CHAR)");
        this.f23520x = string2;
        this.f23521y = bundle.getInt("page", -1);
        this.f23522z = (Point) bundle.getParcelable("coordination_position", Point.class);
        String string3 = bundle.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY, "");
        gi.k.l(string3, "param.getString(KEY_LABEL, \"\")");
        this.A = string3;
        this.B = bundle.getBoolean("get_all_component", false);
        this.C = bundle.getBoolean("include_hotseat", true);
        String string4 = bundle.getString(SALogging.Constants.Detail.KEY_TYPE, "app_and_shortcut");
        gi.k.l(string4, "param.getString(KEY_ITEM_TYPE, APP_AND_SHORTCUT)");
        this.D = string4;
        if (!j()) {
            return -4;
        }
        int i6 = this.f23519v;
        String str = this.w;
        String str2 = this.f23520x;
        int i10 = this.f23521y;
        String str3 = this.A;
        Point point = this.f23522z;
        boolean z2 = this.B;
        boolean z3 = this.C;
        String str4 = this.D;
        DisplayType displayType = this.f23639k;
        StringBuilder sbL = i4.e.l("param : ", i6, ", ", str, ", ");
        com.honeyspace.ui.common.parser.a.x(sbL, str2, ", ", i10, ", ");
        sbL.append(str3);
        sbL.append(", ");
        sbL.append(point);
        sbL.append(" ");
        i4.e.v(sbL, z2, " ", z3, " ");
        sbL.append(str4);
        sbL.append(" ");
        sbL.append(displayType);
        k(sbL.toString());
        return 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        ArrayList arrayList = this.f23518u;
        bundle.putCharSequenceArray("result_list", (CharSequence[]) arrayList.toArray(new String[0]));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            k((String) it.next());
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        HoneyDataSource honeyDataSourceF = ((n) this.f23516s).f();
        int iD = d(HoneyType.WORKSPACE.getType(), this.f23639k);
        if (iD == -1) {
            return;
        }
        Iterator<T> it = honeyDataSourceF.getHoneyGroupData(iD, this.f23639k).iterator();
        while (it.hasNext()) {
            n((ItemGroupData) it.next(), false);
        }
        if (this.C) {
            List<ItemGroupData> honeyGroupData = honeyDataSourceF.getHoneyGroupData(HoneyType.HOTSEAT.getType(), this.f23639k);
            if (honeyGroupData.isEmpty()) {
                return;
            }
            n(honeyGroupData.get(0), true);
        }
    }

    public final void m(ItemData itemData, ItemGroupData itemGroupData, boolean z2, ItemData itemData2) {
        Point point;
        String intent;
        String component;
        boolean z3 = this.B;
        ArrayList arrayList = this.f23518u;
        boolean z9 = true;
        if (z3) {
            ItemType type = itemData.getType();
            String str = this.D;
            if (!gi.k.d(str, "app_and_shortcut") ? !(!gi.k.d(str, ParserConstants.TAG_SHORTCUT) || (type != ItemType.SHORTCUT && type != ItemType.DEEP_SHORTCUT)) : !(type != ItemType.APP && type != ItemType.SHORTCUT && type != ItemType.DEEP_SHORTCUT)) {
                z9 = false;
            }
            if (z9) {
                return;
            }
            String component2 = itemData.getComponent();
            if (component2 != null) {
                arrayList.add(component2);
                return;
            }
            String intent2 = itemData.getIntent();
            if (intent2 != null) {
                try {
                    ComponentName component3 = Intent.parseUri(intent2, 0).getComponent();
                    if (component3 != null) {
                        arrayList.add(component3.flattenToShortString());
                        return;
                    }
                    return;
                } catch (URISyntaxException unused) {
                    return;
                }
            }
            return;
        }
        boolean zD = itemData.getId() == this.f23519v;
        if (!zD) {
            if ((this.w.length() > 0) && (component = itemData.getComponent()) != null) {
                zD = dn.n.h0(component, this.w, false);
            }
        }
        if (!zD) {
            if ((this.f23520x.length() > 0) && (intent = itemData.getIntent()) != null) {
                zD = dn.n.h0(intent, this.f23520x, false);
            }
        }
        if (!zD) {
            if (this.A.length() > 0) {
                zD = gi.k.d(itemData.getTitle(), this.A);
            }
        }
        if (!zD && this.f23521y == itemGroupData.getRank() && (point = this.f23522z) != null) {
            zD = (itemData.getPositionX() == point.x && itemData.getPositionY() == point.y) ? true : zD;
        }
        if (zD) {
            int rank = z2 ? -101 : itemGroupData.getRank();
            if (itemData2 == null) {
                arrayList.add(o(itemData, rank));
                return;
            }
            arrayList.add(o(itemData, rank) + ", folderId=" + itemData2.getId() + ", folderTitle=" + itemData2.getTitle());
        }
    }

    public final void n(ItemGroupData itemGroupData, boolean z2) {
        HoneyDataSource honeyDataSourceF = ((n) this.f23516s).f();
        for (ItemData itemData : honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, itemGroupData.getId())) {
            m(itemData, itemGroupData, z2, null);
            if (itemData.getType() == ItemType.FOLDER) {
                Iterator<T> it = honeyDataSourceF.getHoneyData(ContainerType.FOLDER, itemData.getId()).iterator();
                while (it.hasNext()) {
                    m((ItemData) it.next(), itemGroupData, z2, itemData);
                }
            }
        }
    }

    public final String o(ItemData itemData, int i6) {
        int id2 = itemData.getId();
        DisplayType displayType = this.f23639k;
        String value = itemData.getType().getValue();
        String title = itemData.getTitle();
        int positionX = itemData.getPositionX();
        int positionY = itemData.getPositionY();
        int rank = itemData.getRank();
        int spanX = itemData.getSpanX();
        int spanY = itemData.getSpanY();
        String component = itemData.getComponent();
        String intent = itemData.getIntent();
        StringBuilder sb2 = new StringBuilder("id=");
        sb2.append(id2);
        sb2.append(", display=");
        sb2.append(displayType);
        sb2.append(", page=");
        sb2.append(i6);
        sb2.append(", type=");
        sb2.append(value);
        sb2.append(", title=");
        com.honeyspace.ui.common.parser.a.x(sb2, title, ", x=", positionX, ", y=");
        i4.e.u(sb2, positionY, ", rank=", rank, ", spanX=");
        i4.e.u(sb2, spanX, ", spanY=", spanY, ", component=");
        sb2.append(component);
        sb2.append(", intent=");
        sb2.append(intent);
        return sb2.toString();
    }
}
