package j4;

import a4.b0;
import a4.o;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f14779a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final oc.a f14780b;

    public d(c cVar, oc.a aVar) {
        this.f14779a = cVar;
        this.f14780b = aVar;
    }

    public final b0 a(String str, InputStream inputStream, String str2, String str3) {
        b bVar;
        b0 b0VarF;
        if (str2 == null) {
            str2 = "application/json";
        }
        boolean zContains = str2.contains("application/zip");
        c cVar = this.f14779a;
        if (zContains || str2.contains("application/x-zip") || str2.contains("application/x-zip-compressed") || str.split("\\?")[0].endsWith(".lottie")) {
            m4.b.a();
            bVar = b.ZIP;
            b0VarF = str3 == null ? o.f(new ZipInputStream(inputStream), null) : o.f(new ZipInputStream(new FileInputStream(cVar.B(str, inputStream, bVar))), str);
        } else {
            m4.b.a();
            bVar = b.JSON;
            b0VarF = str3 == null ? o.c(inputStream, null) : o.c(new FileInputStream(cVar.B(str, inputStream, bVar).getAbsolutePath()), str);
        }
        if (str3 != null && b0VarF.f47a != null) {
            cVar.getClass();
            File file = new File(cVar.i(), c.g(str, bVar, true));
            File file2 = new File(file.getAbsolutePath().replace(".temp", ""));
            boolean zRenameTo = file.renameTo(file2);
            file2.toString();
            m4.b.a();
            if (!zRenameTo) {
                m4.b.b("Unable to rename cache file " + file.getAbsolutePath() + " to " + file2.getAbsolutePath() + ".");
            }
        }
        return b0VarF;
    }
}
