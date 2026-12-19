package u4;

import android.os.Bundle;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class v extends x {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public File[] f23667t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public File[] f23668u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23638j = "get_backup_file";
        this.f23642n = 0;
    }

    @Override // u4.p
    public final int b() {
        File[] fileArrO = o(".AutoBackup");
        this.f23667t = fileArrO;
        if (!x.m(fileArrO)) {
            return -3;
        }
        File[] fileArrO2 = o(".AutoBackupPreview");
        this.f23668u = fileArrO2;
        return !x.m(fileArrO2) ? -3 : 0;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l != 0) {
            return bundle;
        }
        File[] fileArr = this.f23668u;
        gi.k.j(fileArr);
        for (File file : fileArr) {
            bundle.putByteArray(file.getName(), n(file));
        }
        File[] fileArr2 = this.f23667t;
        gi.k.j(fileArr2);
        for (File file2 : fileArr2) {
            bundle.putByteArray(file2.getName(), n(file2));
        }
        return bundle;
    }
}
