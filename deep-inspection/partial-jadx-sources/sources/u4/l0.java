package u4;

import android.os.Bundle;
import com.honeyspace.common.utils.BnrUtils;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends x {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public File[] f23620t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23638j = "get_SRM_restore_file";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        File[] fileArrO = o(BnrUtils.SMART_SWITCH_BNR);
        this.f23620t = fileArrO;
        return !x.m(fileArrO) ? -3 : 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        File[] fileArr = this.f23620t;
        gi.k.j(fileArr);
        for (File file : fileArr) {
            bundle.putByteArray(file.getName(), n(file));
        }
        return bundle;
    }
}
