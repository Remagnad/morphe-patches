package u4;

import android.os.Bundle;
import android.text.TextUtils;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class q0 extends x {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23649t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public String f23650u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f23651v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23649t = bundle;
        this.f23651v = new ArrayList();
        this.f23638j = "get_vcf_file";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23649t;
        if (bundle == null) {
            return -4;
        }
        String string = bundle.getString("filename");
        this.f23650u = string;
        if (TextUtils.isEmpty(string)) {
            k("Error file name is empty : " + this.f23650u);
            return -4;
        }
        File[] fileArrO = o("TempVcfForContact");
        if (!x.m(fileArrO)) {
            k("Error vcf files not exist in dir.");
            return -3;
        }
        ArrayList arrayList = this.f23651v;
        gi.k.j(fileArrO);
        Collections.addAll(arrayList, Arrays.copyOf(fileArrO, fileArrO.length));
        return 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l == 0) {
            int i6 = 0;
            this.f23651v.stream().filter(new o0(i6, new androidx.compose.ui.platform.e(16, this))).forEach(new p0(i6, new a2.c(12, bundle, this)));
            k("Successful set vcf data to bundle. fileName : " + this.f23650u);
        } else {
            k("Failed set vcf data to bundle. fileName : " + this.f23650u);
        }
        return bundle;
    }
}
