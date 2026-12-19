package u4;

import android.os.Bundle;
import java.io.File;
import java.io.FileWriter;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23613s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final String f23614t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Bundle f23615u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(n nVar, String str, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23613s = nVar;
        this.f23614t = str;
        this.f23615u = bundle;
        this.f23638j = "write_default_layout_xml";
        this.f23642n = 1;
    }

    @Override // u4.p
    public final int b() {
        Bundle bundle = this.f23615u;
        if (bundle == null || !bundle.containsKey("content") || gi.k.d(this.f23614t, "")) {
            return -4;
        }
        return this.f23640l;
    }

    @Override // u4.p, java.util.function.Supplier
    /* JADX INFO: renamed from: c */
    public final Bundle get() {
        Bundle bundle = super.get();
        if (this.f23640l == 0 && bundle.containsKey("content")) {
            bundle.putString("resultMessage", "no content fields.");
        }
        return bundle;
    }

    @Override // u4.p
    public final void l() {
        q qVar = this.f23613s;
        String str = this.f23614t;
        Bundle bundle = this.f23615u;
        String string = bundle != null ? bundle.getString("content") : null;
        try {
            File file = new File(((n) qVar).f23623e.getApplicationContext().getFilesDir(), str);
            if (file.exists()) {
                file.delete();
            }
            FileWriter fileWriter = new FileWriter(file);
            try {
                fileWriter.append((CharSequence) string);
                fileWriter.flush();
                fileWriter.close();
                k9.c.l(fileWriter, null);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileWriter, th2);
                    throw th3;
                }
            }
        } catch (Exception e3) {
            k("Error writing logs to file. " + e3);
        }
        BuildersKt__Builders_commonKt.launch$default(((n) qVar).f23624h, null, null, new j1(qVar, null), 3, null);
    }
}
