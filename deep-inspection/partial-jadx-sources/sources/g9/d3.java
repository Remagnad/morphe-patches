package g9;

import android.content.Intent;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class d3 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.u1 f11713k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f9.t0 f11714l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f9.f0 f11715m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11716n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f11717o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d3(f9.u1 u1Var, f9.t0 t0Var, f9.f0 f0Var) {
        super("SUGGESTED_TAG", "");
        gi.k.m(u1Var, "settingSuggestionManager");
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(f0Var, "invalidateManager");
        this.f11713k = u1Var;
        this.f11714l = t0Var;
        this.f11715m = f0Var;
        this.f11717o = "SearchEngineSettingsTag";
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new b3(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new c3(this, null), 3, null);
        return this.f11735j;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r2v1, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.util.ArrayList] */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.w0 w0Var;
        ?? arrayList;
        if (this.f11714l.e()) {
            w0Var = new c9.w0("SUGGESTED_TAG", this.f11733h);
            ArrayList arrayList2 = w0Var.f4272e;
            f9.u1 u1Var = this.f11713k;
            u1Var.getClass();
            try {
                ArrayList arrayListA = u1Var.a();
                HashSet hashSet = new HashSet();
                ArrayList arrayList3 = new ArrayList();
                for (Object obj : arrayListA) {
                    if (hashSet.add(((k9.b) obj).f16203a)) {
                        arrayList3.add(obj);
                    }
                }
                List<k9.b> listR0 = nm.m.R0(arrayList3, gi.k.p(j8.j0.f15021r, j8.j0.f15022s));
                arrayList = new ArrayList(cn.n.u0(listR0, 10));
                for (k9.b bVar : listR0) {
                    c9.a0 a0Var = new c9.a0(Integer.parseInt(bVar.f16204b));
                    a0Var.i(bVar.f16203a);
                    int i6 = a0Var.f4175m;
                    boolean z2 = i6 == 2 || i6 == 1;
                    Intent intent = new Intent();
                    intent.setComponent(u1Var.f10744h);
                    intent.setFlags(268468224);
                    intent.putExtra(u1Var.f10745i, bVar.f16203a);
                    if (z2) {
                        intent.putExtra(u1Var.f10746j, u1Var.f10747k);
                    }
                    a0Var.f4212i = intent;
                    arrayList.add(a0Var);
                }
            } catch (Exception unused) {
                arrayList = nm.o.f18313e;
            }
            arrayList2.addAll(arrayList);
        } else {
            w0Var = new c9.v0("SUGGESTED_TAG", this.f11733h);
        }
        return uh.a.O(w0Var);
    }
}
