package a2;

import androidx.picker.loader.select.AllAppsSelectableItem;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.j;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b extends j implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(int i6, q2.b bVar) {
        super(1, bVar, q2.b.class, "createGroupTitleViewData", "createGroupTitleViewData(Landroidx/picker/model/appdata/GroupAppData;)Landroidx/picker/model/viewdata/GroupTitleViewData;");
        this.f17e = i6;
        switch (i6) {
            case 1:
                super(1, bVar, q2.b.class, "createAppInfoViewData", "createAppInfoViewData(Landroidx/picker/model/AppInfoData;)Landroidx/picker/model/viewdata/AppInfoViewData;");
                break;
            case 2:
                super(1, bVar, q2.b.class, "createGroupTitleViewData", "createGroupTitleViewData(Landroidx/picker/model/appdata/GroupAppData;)Landroidx/picker/model/viewdata/GroupTitleViewData;");
                break;
            case 3:
                super(1, bVar, q2.b.class, "createAppInfoViewData", "createAppInfoViewData(Landroidx/picker/model/AppInfoData;)Landroidx/picker/model/viewdata/AppInfoViewData;");
                break;
            case 4:
                super(1, bVar, q2.b.class, "createGroupTitleViewData", "createGroupTitleViewData(Landroidx/picker/model/appdata/GroupAppData;)Landroidx/picker/model/viewdata/GroupTitleViewData;");
                break;
            case 5:
                super(1, bVar, q2.b.class, "createAppInfoViewData", "createAppInfoViewData(Landroidx/picker/model/AppInfoData;)Landroidx/picker/model/viewdata/AppInfoViewData;");
                break;
            case 6:
                super(1, bVar, q2.b.class, "createGroupTitleViewData", "createGroupTitleViewData(Landroidx/picker/model/appdata/GroupAppData;)Landroidx/picker/model/viewdata/GroupTitleViewData;");
                break;
            case 7:
                super(1, bVar, q2.b.class, "createAppInfoViewData", "createAppInfoViewData(Landroidx/picker/model/AppInfoData;)Landroidx/picker/model/viewdata/AppInfoViewData;");
                break;
            case 8:
                break;
            default:
                super(1, bVar, q2.b.class, "createAllAppsViewData", "createAllAppsViewData(Ljava/util/List;)Landroidx/picker/model/viewdata/AllAppsViewData;");
                break;
        }
    }

    public final p2.c a(n2.d dVar) {
        switch (this.f17e) {
            case 1:
                k.m(dVar, "p0");
                break;
            case 2:
            case 4:
            default:
                k.m(dVar, "p0");
                break;
            case 3:
                k.m(dVar, "p0");
                break;
            case 5:
                k.m(dVar, "p0");
                break;
        }
        return ((q2.b) this.receiver).a(dVar);
    }

    public final p2.f b(o2.b bVar) {
        switch (this.f17e) {
            case 2:
                k.m(bVar, "p0");
                ((q2.b) this.receiver).getClass();
                break;
            case 3:
            case 5:
            default:
                k.m(bVar, "p0");
                ((q2.b) this.receiver).getClass();
                break;
            case 4:
                k.m(bVar, "p0");
                ((q2.b) this.receiver).getClass();
                break;
            case 6:
                k.m(bVar, "p0");
                ((q2.b) this.receiver).getClass();
                break;
        }
        return q2.b.c(bVar);
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        switch (this.f17e) {
            case 0:
                List list = (List) obj;
                k.m(list, "p0");
                q2.b bVar = (q2.b) this.receiver;
                bVar.getClass();
                ArrayList arrayList = new ArrayList();
                Iterator it = list.iterator();
                while (it.hasNext()) {
                    SelectableItem selectableItem = ((p2.c) it.next()).f19583c;
                    if (selectableItem != null) {
                        arrayList.add(selectableItem);
                    }
                }
                m2.e eVar = bVar.f20496b;
                eVar.getClass();
                AllAppsSelectableItem allAppsSelectableItem = eVar.f17405b;
                if (allAppsSelectableItem != null) {
                    allAppsSelectableItem.dispose();
                }
                AllAppsSelectableItem allAppsSelectableItem2 = new AllAppsSelectableItem(arrayList, new androidx.compose.ui.platform.e(13, eVar));
                AllAppsSelectableItem allAppsSelectableItem3 = eVar.f17405b;
                if (allAppsSelectableItem3 != null) {
                    allAppsSelectableItem3.dispose();
                }
                eVar.f17405b = allAppsSelectableItem2;
                return new p2.a(allAppsSelectableItem2);
            case 1:
                return a((n2.d) obj);
            case 2:
                return b((o2.b) obj);
            case 3:
                return a((n2.d) obj);
            case 4:
                return b((o2.b) obj);
            case 5:
                return a((n2.d) obj);
            case 6:
                return b((o2.b) obj);
            case 7:
                return a((n2.d) obj);
            default:
                return b((o2.b) obj);
        }
    }
}
