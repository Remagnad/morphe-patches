package g9;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import java.util.ArrayList;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class g2 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f11758k = 1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f9.t0 f11759l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f11760m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f11761n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Object f11762o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g2(f9.y yVar, f9.t0 t0Var) {
        super("HISTORY_KEYWORD", "");
        gi.k.m(yVar, "historyDataManager");
        gi.k.m(t0Var, "preferenceManager");
        this.f11762o = yVar;
        this.f11759l = t0Var;
        this.f11761n = "SearchEngineHistory";
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        int i6 = this.f11758k;
        MutableSharedFlow mutableSharedFlow = this.f11735j;
        switch (i6) {
            case 0:
                BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new d2(this, null), 3, null);
                BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new e2(this, null), 3, null);
                break;
            default:
                BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new i2(this, null), 3, null);
                BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new j2(this, null), 3, null);
                break;
        }
        return mutableSharedFlow;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0021  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v2, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r2v3, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r2v4, types: [java.util.ArrayList] */
    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        c9.w0 w0Var;
        ?? arrayList;
        f2 f2Var;
        c9.w0 v0Var;
        c9.w0 w0Var2;
        int i6 = this.f11758k;
        Object obj = this.f11762o;
        f9.t0 t0Var = this.f11759l;
        boolean z2 = true;
        switch (i6) {
            case 0:
                if (continuation instanceof f2) {
                    f2Var = (f2) continuation;
                    int i10 = f2Var.f11743k;
                    if ((i10 & Integer.MIN_VALUE) != 0) {
                        f2Var.f11743k = i10 - Integer.MIN_VALUE;
                    } else {
                        f2Var = new f2(this, continuation);
                    }
                } else {
                    f2Var = new f2(this, continuation);
                }
                Object obj2 = f2Var.f11741i;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i11 = f2Var.f11743k;
                if (i11 == 0) {
                    uh.a.l0(obj2);
                    if (t0Var.c()) {
                        c9.w0 w0Var3 = new c9.w0("HISTORY_KEYWORD", this.f11733h);
                        f2Var.f11739e = w0Var3;
                        f2Var.f11740h = w0Var3;
                        f2Var.f11743k = 1;
                        Object objC = ((f9.y) obj).c(f2Var);
                        if (objC == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        v0Var = w0Var3;
                        obj2 = objC;
                        w0Var2 = v0Var;
                    } else {
                        v0Var = new c9.v0("HISTORY_KEYWORD", this.f11733h);
                    }
                    return uh.a.O(v0Var);
                }
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                w0Var2 = f2Var.f11740h;
                v0Var = f2Var.f11739e;
                uh.a.l0(obj2);
                Iterable<String> iterable = (Iterable) obj2;
                ArrayList arrayList2 = new ArrayList(cn.n.u0(iterable, 10));
                for (String str : iterable) {
                    c9.m mVar = new c9.m();
                    mVar.i(str);
                    arrayList2.add(mVar);
                }
                w0Var2.f4272e.addAll(nm.m.W0(arrayList2));
                return uh.a.O(v0Var);
            default:
                Context context = vVar.f12006a;
                gi.k.m(context, "context");
                if (!(!f9.o.a() ? false : context.getSharedPreferences("pref_data_confirm", 0).getBoolean("key_data_confirm_not_show_again", true)) && t0Var.f10712a.getSharedPreferences("pref_default", 0).getBoolean("show_hot_words", true) && vVar.d() && f9.o.a()) {
                    z2 = false;
                }
                if (z2) {
                    w0Var = new c9.v0("HOT_WORDS", this.f11733h);
                } else {
                    w0Var = new c9.w0("HOT_WORDS", this.f11733h);
                    ArrayList arrayList3 = w0Var.f4272e;
                    f9.v0 v0Var2 = (f9.v0) obj;
                    v0Var2.getClass();
                    try {
                        List<f9.z> listA = v0Var2.a();
                        arrayList = new ArrayList(cn.n.u0(listA, 10));
                        for (f9.z zVar : listA) {
                            c9.d dVar = new c9.d();
                            String str2 = zVar.f10805a;
                            String str3 = zVar.f10806b;
                            gi.k.m(str2, "<set-?>");
                            gi.k.m(str3, "<set-?>");
                            dVar.i(zVar.f10805a);
                            Intent intent = new Intent("android.intent.action.VIEW");
                            intent.setData(Uri.parse(str3));
                            intent.addFlags(268468224);
                            dVar.f4212i = intent;
                            arrayList.add(dVar);
                        }
                    } catch (Exception unused) {
                        arrayList = nm.o.f18313e;
                    }
                    arrayList3.addAll(arrayList);
                }
                return uh.a.O(w0Var);
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g2(f9.v0 v0Var, f9.t0 t0Var) {
        super("HOT_WORDS", "");
        gi.k.m(v0Var, "sO360HotWordManager");
        gi.k.m(t0Var, "preferenceManager");
        this.f11762o = v0Var;
        this.f11759l = t0Var;
        this.f11761n = "SearchEngineHotwords";
    }
}
