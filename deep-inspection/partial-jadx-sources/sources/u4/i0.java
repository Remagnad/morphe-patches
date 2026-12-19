package u4;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends p {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23638j = "get_hotseat_maxitem_count";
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
        bundle.putInt("itemcount", e());
        LogTagBuildersKt.info(this, "get_hotseat_maxitem_count - " + this.f23639k + " " + bundle.getInt("itemcount"));
        return bundle;
    }
}
