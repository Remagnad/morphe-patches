package u4;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class t extends p {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23638j = "get_apps_cell_dimension";
        this.f23642n = 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        int iIntValue;
        int iIntValue2;
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        if (!j()) {
            bundle.putInt("invocation_result", -4);
            return bundle;
        }
        DisplayType displayType = this.f23639k;
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        DisplayType display_main = companion.getDISPLAY_MAIN();
        q qVar = this.f23635e;
        if (displayType == display_main) {
            iIntValue = ((n) qVar).h().getApplistCellX().getValue().intValue();
        } else {
            n nVar = (n) qVar;
            StateFlow<Integer> applistCellXForCover = nVar.h().getApplistCellXForCover();
            iIntValue = applistCellXForCover != null ? applistCellXForCover.getValue().intValue() : nVar.h().getApplistCellX().getValue().intValue();
        }
        bundle.putInt("cols", iIntValue);
        if (this.f23639k == companion.getDISPLAY_MAIN()) {
            iIntValue2 = ((n) qVar).h().getApplistCellY().getValue().intValue();
        } else {
            n nVar2 = (n) qVar;
            StateFlow<Integer> applistCellYForCover = nVar2.h().getApplistCellYForCover();
            iIntValue2 = applistCellYForCover != null ? applistCellYForCover.getValue().intValue() : nVar2.h().getApplistCellY().getValue().intValue();
        }
        bundle.putInt("rows", iIntValue2);
        LogTagBuildersKt.info(this, "get_apps_cell_dimension - " + this.f23639k + " " + bundle.getInt("cols") + "x" + bundle.getInt("rows"));
        return bundle;
    }
}
