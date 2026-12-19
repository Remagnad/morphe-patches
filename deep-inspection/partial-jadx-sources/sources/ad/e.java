package ad;

import cd.f;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements dd.a, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyDataSource f403e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f404h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Flow f405i;

    @Inject
    public e(HoneyDataSource honeyDataSource, HoneySystemSource honeySystemSource) {
        k.m(honeyDataSource, "honeyDataSource");
        k.m(honeySystemSource, "honeySystemSource");
        this.f403e = honeyDataSource;
        this.f404h = "StackedWidgetRepositoryImpl";
        this.f405i = honeySystemSource.getPackageSource().getPackageUpdateEvent();
    }

    public final void a(f fVar, String str) {
        k.m(fVar, ParserConstants.TAG_ITEM);
        int i6 = fVar.f4544p.f4535e;
        HoneyDataSource honeyDataSource = this.f403e;
        ItemData honeyData = honeyDataSource.getHoneyData(i6);
        if (honeyData == null) {
            return;
        }
        honeyDataSource.deleteItem(honeyData, "(widget in stacked widget) ".concat(str));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(f fVar, int i6) {
        int id2 = fVar.getId();
        ItemType itemType = ItemType.WIDGET;
        String component = fVar.getComponent();
        int appWidgetId = fVar.getAppWidgetId();
        int iA = fVar.a();
        int spanX = fVar.getSpanX();
        int spanY = fVar.getSpanY();
        ContainerType containerType = ContainerType.STACK_WIDGET;
        this.f403e.insertItem(new ItemData(id2, itemType, null, null, component, appWidgetId, null, null, null, 0, 0, fVar.getUser().semGetIdentifier(), 0, null, spanX, spanY, iA, 0 == true ? 1 : 0, 0, 0, containerType, i6, 0.0f, 0.0f, 0.0f, null, 0, 130955212, null));
    }

    public final void c(f fVar, int i6) {
        k.m(fVar, ParserConstants.TAG_ITEM);
        int i10 = fVar.f4544p.f4535e;
        HoneyDataSource honeyDataSource = this.f403e;
        ItemData honeyData = honeyDataSource.getHoneyData(i10);
        if (honeyData == null) {
            return;
        }
        honeyData.setRank(fVar.f4541m);
        honeyData.setSpanX(fVar.f4538j);
        honeyData.setSpanY(fVar.f4539k);
        honeyData.setContainerId(i6);
        honeyData.setContainerType(ContainerType.STACK_WIDGET);
        honeyDataSource.updateItem(honeyData);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f404h;
    }
}
