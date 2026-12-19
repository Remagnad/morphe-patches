package a2;

import gi.k;
import java.util.List;
import kotlin.jvm.internal.j;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d extends j implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(int i6, q2.b bVar) {
        super(2, bVar, q2.b.class, "createCategoryViewData", "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;");
        this.f21e = i6;
        if (i6 == 1) {
            super(2, bVar, q2.b.class, "createCategoryViewData", "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;");
            return;
        }
        if (i6 == 2) {
            super(2, bVar, q2.b.class, "createCategoryViewData", "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;");
        } else if (i6 != 3) {
        } else {
            super(2, bVar, q2.b.class, "createCategoryViewData", "createCategoryViewData(Landroidx/picker/model/appdata/CategoryAppData;Ljava/util/List;)Landroidx/picker/model/viewdata/CategoryViewData;");
        }
    }

    public final p2.e a(o2.a aVar, List list) {
        switch (this.f21e) {
            case 0:
                k.m(aVar, "p0");
                k.m(list, "p1");
                break;
            case 1:
                k.m(aVar, "p0");
                k.m(list, "p1");
                break;
            case 2:
                k.m(aVar, "p0");
                k.m(list, "p1");
                break;
            default:
                k.m(aVar, "p0");
                k.m(list, "p1");
                break;
        }
        return ((q2.b) this.receiver).b(aVar, list);
    }

    @Override // um.e
    public final /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        switch (this.f21e) {
            case 0:
                break;
            case 1:
                break;
            case 2:
                break;
            default:
                break;
        }
        return a((o2.a) obj, (List) obj2);
    }
}
