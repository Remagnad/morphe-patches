package u4;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends p {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23638j = "get_home_cell_dimension";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        if (!j()) {
            bundle.putInt("invocation_result", -4);
            return bundle;
        }
        bundle.putInt("cols", g());
        bundle.putInt("rows", h());
        LogTagBuildersKt.info(this, "get_home_cell_dimension - " + this.f23639k + " " + bundle.getInt("cols") + "x" + bundle.getInt("rows"));
        return bundle;
    }
}
