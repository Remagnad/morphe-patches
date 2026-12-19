package fa;

import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.HiddenType;
import com.honeyspace.sdk.source.entity.AppItem;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10834e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q f10835h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(q qVar, int i6) {
        super(1);
        this.f10834e = i6;
        this.f10835h = qVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        boolean z2;
        int i6 = this.f10834e;
        q qVar = this.f10835h;
        switch (i6) {
            case 0:
                ItemData itemData = (ItemData) obj;
                gi.k.m(itemData, "it");
                if (itemData.getHidden() != HiddenType.UNHIDDEN) {
                    z2 = true;
                    qVar.f10932o.updateHiddenItemContainer(itemData, true);
                } else {
                    z2 = false;
                }
                return Boolean.valueOf(z2);
            default:
                AppItem appItem = (AppItem) obj;
                gi.k.m(appItem, "appItem");
                appItem.getComponent().updateSuspendState(qVar.f10924e);
                appItem.getIconState().setValue(qVar.f10937t.getIconState(appItem.getComponent()));
                return new ha.c(appItem, -1, -1);
        }
    }
}
