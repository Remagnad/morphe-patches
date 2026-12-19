package u4;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class y0 extends p {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static String f23679v = ".Restore/";

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23680s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Bundle f23681t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public File f23682u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23680s = nVar;
        this.f23681t = bundle;
        this.f23638j = "put_restore_file";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        if (this.f23681t == null) {
            return -4;
        }
        File externalFilesDir = ((n) this.f23680s).f23623e.getExternalFilesDir(f23679v);
        this.f23682u = externalFilesDir;
        if (externalFilesDir == null) {
            k("Couldn't get restore directory");
            return -2;
        }
        if ((externalFilesDir == null || externalFilesDir.exists()) ? false : true) {
            File file = this.f23682u;
            if ((file == null || file.mkdirs()) ? false : true) {
                k("Failed creating backup directory");
                return -2;
            }
        }
        return this.f23640l;
    }

    @Override // u4.p
    public final void l() {
        File file = this.f23682u;
        if (file != null) {
            j8.f1 f1Var = new j8.f1();
            String path = file.getPath();
            gi.k.l(path, "it.path");
            f1Var.e(path);
        }
        File file2 = this.f23682u;
        Bundle bundle = this.f23681t;
        gi.k.k(bundle, "null cannot be cast to non-null type android.os.Bundle");
        for (String str : bundle.keySet()) {
            if (file2 != null) {
                try {
                    gi.k.l(str, "key");
                    File fileM = m(str, file2);
                    if (fileM != null) {
                        FileOutputStream fileOutputStream = new FileOutputStream(fileM);
                        try {
                            byte[] byteArray = bundle.getByteArray(str);
                            if (byteArray != null) {
                                k(str + " file size: " + byteArray.length);
                                fileOutputStream.write(byteArray);
                            }
                            k9.c.l(fileOutputStream, null);
                        } catch (Throwable th2) {
                            try {
                                throw th2;
                            } catch (Throwable th3) {
                                k9.c.l(fileOutputStream, th2);
                                throw th3;
                            }
                        }
                    }
                } catch (IOException unused) {
                    LogTagBuildersKt.warn(this, "Failed to get file.");
                }
            }
        }
    }

    public final File m(String str, File file) throws IOException {
        File file2 = new File(file.getPath(), str);
        File parentFile = file2.getCanonicalFile().getParentFile();
        if (parentFile != null && gi.k.d(parentFile.getCanonicalPath(), file.getPath())) {
            String canonicalPath = file2.getCanonicalPath();
            gi.k.l(canonicalPath, "restoreFile.canonicalPath");
            if (dn.n.j0(canonicalPath, BnrUtils.RESTORE_FILE_EXTENSION, false)) {
                return file2;
            }
        }
        k("Failed due to illegal key");
        return null;
    }
}
