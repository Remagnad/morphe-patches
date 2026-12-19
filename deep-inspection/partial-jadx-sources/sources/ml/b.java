package ml;

import com.honeyspace.ui.common.ModelFeature;
import com.samsung.android.gtscell.data.GtsEmbeddedItemBuilder;
import com.samsung.android.gtscell.data.GtsItemBuilder;
import com.samsung.android.gtscell.data.GtsSupplier;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements GtsSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ c f17922a;

    public b(c cVar) {
        this.f17922a = cVar;
    }

    @Override // com.samsung.android.gtscell.data.GtsSupplier
    public final Object get(Object obj) {
        int i6;
        GtsItemBuilder gtsItemBuilder = (GtsItemBuilder) obj;
        gi.k.m(gtsItemBuilder, "t");
        GtsItemBuilder text = gtsItemBuilder.setText(this.f17922a.a());
        GtsEmbeddedItemBuilder gtsEmbeddedItemBuilder = new GtsEmbeddedItemBuilder();
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isFoldModel()) {
            i6 = 1;
        } else {
            i6 = companion.isTabletModel() ? 2 : 0;
        }
        return text.addEmbeddedItem(gtsEmbeddedItemBuilder.setInt("device_type", i6).build()).build();
    }
}
