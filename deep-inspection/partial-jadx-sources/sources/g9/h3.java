package g9;

import android.net.Uri;
import java.util.ArrayList;
import java.util.Arrays;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public final class h3 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f11774k;

    public h3(String str) {
        super("WEB_SEARCH", str);
        this.f11774k = "https://m.so.com/s?q=%s&srcg=cs_sxllq_5&nav=1&src=home";
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        if (!e9.c.f9253d || !vVar.d()) {
            return uh.a.O(new c9.v0("WEB_SEARCH", this.f11733h));
        }
        c9.w0 w0Var = new c9.w0("WEB_SEARCH", this.f11733h);
        ArrayList arrayList = w0Var.f4272e;
        c9.f0 f0Var = new c9.f0();
        String str = String.format(this.f11774k, Arrays.copyOf(new Object[]{Uri.encode(this.f11733h)}, 1));
        gi.k.l(str, "format(this, *args)");
        f0Var.f4187m = str;
        arrayList.add(f0Var);
        return uh.a.O(w0Var);
    }
}
