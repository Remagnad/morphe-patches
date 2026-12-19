package g9;

import java.util.ArrayList;
import kotlin.coroutines.Continuation;

/* JADX INFO: loaded from: classes.dex */
public final class e3 extends f0 {
    public e3(String str) {
        super("SEARCH_MORE", str);
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.w0 w0Var = new c9.w0("SEARCH_MORE", this.f11733h);
        ArrayList arrayList = w0Var.f4272e;
        c9.d dVar = new c9.d();
        String str = this.f11733h;
        gi.k.m(str, "<set-?>");
        dVar.f4205b = str;
        arrayList.add(dVar);
        return uh.a.O(w0Var);
    }
}
