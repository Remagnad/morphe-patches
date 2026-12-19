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
import java.util.Iterator;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class b extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23509s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23510t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f23511u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f23512v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f23513x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final ArrayList f23514y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ArrayList f23515z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23509s = nVar;
        this.f23510t = bundle;
        this.f23511u = "";
        this.f23512v = -999;
        this.w = -1;
        this.f23513x = -1;
        this.f23514y = new ArrayList();
        this.f23515z = new ArrayList();
        this.f23638j = "add_shortcut";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23510t;
        if (bundle == null || !j()) {
            return -4;
        }
        String string = bundle.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY, "");
        gi.k.l(string, "param.getString(KEY_LABEL, \"\")");
        this.f23511u = string;
        int i6 = bundle.getInt("itemcount", 0);
        int i10 = 2;
        if (i6 < 2) {
            return -4;
        }
        ArrayList arrayList = this.f23514y;
        int i11 = 1;
        if (1 <= i6) {
            int i12 = 1;
            while (true) {
                Bundle bundle2 = bundle.getBundle("folder_child" + i12);
                if (bundle2 != null) {
                    ItemType.Companion companion = ItemType.Companion;
                    String string2 = bundle2.getString(SALogging.Constants.Detail.KEY_TYPE, ItemType.APP.getValue());
                    gi.k.l(string2, "child.getString(KEY_ITEM_TYPE, ItemType.APP.value)");
                    ItemType type = companion.getType(string2);
                    int i13 = a.f23505a[type.ordinal()];
                    if (i13 == i11) {
                        ComponentName componentName = (ComponentName) bundle2.getParcelable("component", ComponentName.class);
                        k(i12 + " " + type + " - " + componentName);
                        int iA = a(componentName);
                        if (iA != 0) {
                            return iA;
                        }
                    } else {
                        if (i13 != i10) {
                            return -4;
                        }
                        String string3 = bundle2.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                        String string4 = bundle2.getString("intent");
                        Bitmap bitmap = (Bitmap) bundle2.getParcelable(ParserConstants.ATTR_ICON, Bitmap.class);
                        k(i12 + " " + type + " - " + string3 + ", " + string4 + ", " + bitmap);
                        if (string3 == null || string4 == null || bitmap == null) {
                            return -4;
                        }
                    }
                    arrayList.add(bundle2);
                    if (i12 == i6) {
                        break;
                    }
                    i12++;
                    i10 = 2;
                    i11 = 1;
                } else {
                    return -4;
                }
            }
        }
        if (i6 != arrayList.size()) {
            return -4;
        }
        if (bundle.getBoolean("add_to_empty_position", false)) {
            this.f23646r = true;
            return 0;
        }
        int i14 = bundle.getInt("page", -999);
        this.f23512v = i14;
        if (i14 < 0 || i14 > 5) {
            k("exceed page request.");
            return -4;
        }
        Point point = (Point) bundle.getParcelable("coordination_position", Point.class);
        if (this.f23512v != -999 && point != null) {
            this.w = point.x;
            this.f23513x = point.y;
        }
        int i15 = this.w;
        if (i15 < 0 || this.f23513x < 0) {
            k("request position is not valid");
            return -4;
        }
        if (i15 >= g() || this.f23513x >= h()) {
            k("request position exceed current grid. so add to empty position");
            this.w = -1;
            this.f23513x = -1;
            this.f23646r = true;
        }
        return 0;
    }

    @Override // u4.p
    public final void l() {
        ArrayList arrayList;
        ItemType type;
        ComponentName componentName;
        String str;
        String str2;
        Bitmap bitmap;
        n nVar = (n) this.f23509s;
        HoneyDataSource honeyDataSourceF = nVar.f();
        ArrayList arrayList2 = new ArrayList();
        ItemGroupData itemGroupDataF = f(this.f23512v, this.f23639k, arrayList2);
        if (itemGroupDataF == null) {
            k("page is not exist");
            this.f23640l = -2;
            return;
        }
        int i6 = 0;
        ItemData itemData = new ItemData(honeyDataSourceF.getNewHoneyId(), ItemType.FOLDER, this.f23511u, null, null, 0, null, null, null, i6, i6, 0, 0, null, 0, 0, 0, null, this.w, this.f23513x, ContainerType.ITEM_GROUP, itemGroupDataF.getId(), 0.0f, 0.0f, 0.0f, null, 0, 130285560, null);
        Iterator it = this.f23514y.iterator();
        int i10 = 0;
        loop0: while (true) {
            int i11 = i10;
            while (true) {
                boolean zHasNext = it.hasNext();
                arrayList = this.f23515z;
                if (!zHasNext) {
                    break loop0;
                }
                Bundle bundle = (Bundle) it.next();
                ItemType.Companion companion = ItemType.Companion;
                String string = bundle.getString(SALogging.Constants.Detail.KEY_TYPE, ItemType.APP.getValue());
                gi.k.l(string, "it.getString(KEY_ITEM_TYPE, ItemType.APP.value)");
                type = companion.getType(string);
                int i12 = a.f23505a[type.ordinal()];
                if (i12 == 1) {
                    componentName = (ComponentName) bundle.getParcelable("component", ComponentName.class);
                    str = null;
                    str2 = null;
                    bitmap = null;
                    break;
                }
                if (i12 == 2) {
                    String string2 = bundle.getString(SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
                    String string3 = bundle.getString("intent");
                    bitmap = (Bitmap) bundle.getParcelable(ParserConstants.ATTR_ICON, Bitmap.class);
                    str = string2;
                    str2 = string3;
                    componentName = null;
                    break;
                }
            }
            int newHoneyId = honeyDataSourceF.getNewHoneyId();
            String strFlattenToShortString = componentName != null ? componentName.flattenToShortString() : null;
            i10 = i11 + 1;
            ItemData itemData2 = new ItemData(newHoneyId, type, str, str2, strFlattenToShortString, 0, bitmap, null, null, 0, 0, 0, 0, null, 0, 0, i11, null, 0, 0, ContainerType.FOLDER, itemData.getId(), 0.0f, 0.0f, 0.0f, null, 0, 131006368, null);
            honeyDataSourceF.insertItem(itemData2);
            arrayList.add(Integer.valueOf(itemData2.getId()));
        }
        honeyDataSourceF.insertItem(itemData);
        this.f23643o = itemData.getId();
        this.f23644p.putIntArray("folder_child_id", nm.m.V0(arrayList));
        if (i()) {
            k("skip to send event to view");
            return;
        }
        MutableSharedFlow<ExternalMethodEvent> event = nVar.d().getEvent();
        ExternalMethodTarget externalMethodTarget = ExternalMethodTarget.WORKSPACE;
        ExternalMethodActionType externalMethodActionType = ExternalMethodActionType.ADD_ITEM;
        Bundle bundle2 = new Bundle();
        bundle2.putInt(ExternalMethodEvent.ITEM_ID, itemData.getId());
        bundle2.putInt(ExternalMethodEvent.CONTAINER_ID, itemGroupDataF.getId());
        bundle2.putInt(ExternalMethodEvent.PAGE_RANK, itemGroupDataF.getRank());
        bundle2.putInt(ExternalMethodEvent.POSITION_X, this.w);
        bundle2.putInt(ExternalMethodEvent.POSITION_Y, this.f23513x);
        if (!arrayList2.isEmpty()) {
            bundle2.putIntArray(ExternalMethodEvent.ADDED_PAGE, nm.m.V0(arrayList2));
        }
        event.tryEmit(new ExternalMethodEvent(externalMethodTarget, externalMethodActionType, bundle2));
    }
}
