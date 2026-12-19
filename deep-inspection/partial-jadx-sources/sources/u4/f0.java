package u4;

import android.os.Bundle;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.field.ContainerType;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23570s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23570s = nVar;
        this.f23638j = "get_hotseat_item_count";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        if (!j()) {
            bundle.putInt("invocation_result", -4);
            return bundle;
        }
        HoneyDataSource honeyDataSourceF = ((n) this.f23570s).f();
        bundle.putInt("itemcount", honeyDataSourceF.getHoneyData(ContainerType.ITEM_GROUP, honeyDataSourceF.getHoneyGroupData(HoneyType.HOTSEAT.getType(), this.f23639k).get(0).getId()).size());
        return bundle;
    }
}
