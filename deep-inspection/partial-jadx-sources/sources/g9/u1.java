package g9;

import android.util.Log;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneySystemSource;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt__BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final class u1 extends f0 {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final f9.t0 f11995k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c f11996l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f9.f f11997m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f9.r1 f11998n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HoneySystemSource f11999o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f12000p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public String f12001q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f12002r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(String str, f9.t0 t0Var, c cVar, f9.f fVar, f9.r1 r1Var, HoneySystemSource honeySystemSource) {
        super("PREDICT_CONTENTS", str);
        gi.k.m(t0Var, "preferenceManager");
        gi.k.m(cVar, "predictEngineFactory");
        gi.k.m(fVar, "appGridManager");
        gi.k.m(r1Var, "searchedApplicationManager");
        gi.k.m(honeySystemSource, "honeySystemSource");
        this.f11995k = t0Var;
        this.f11996l = cVar;
        this.f11997m = fVar;
        this.f11998n = r1Var;
        this.f11999o = honeySystemSource;
        this.f12000p = "SearchEngineApplicationContent";
        this.f12001q = "";
    }

    /* JADX WARN: Code duplicated, block: B:57:0x011d  */
    /* JADX WARN: Code duplicated, block: B:61:0x0184  */
    /* JADX WARN: Code duplicated, block: B:7:0x001c  */
    /* JADX WARN: Code duplicated, block: B:82:? A[RETURN, SYNTHETIC] */
    public static final Object j(u1 u1Var, v vVar, List list, Continuation continuation) {
        p1 p1Var;
        Object next;
        c9.w0 w0Var;
        c cVar;
        Object next2;
        List list2;
        Object objG;
        Object objG2;
        u1 u1Var2;
        c9.w0 w0Var2;
        u1 u1Var3 = u1Var;
        v vVar2 = vVar;
        u1Var.getClass();
        if (continuation instanceof p1) {
            p1Var = (p1) continuation;
            int i6 = p1Var.f11934l;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                p1Var.f11934l = i6 - Integer.MIN_VALUE;
            } else {
                p1Var = new p1(u1Var3, continuation);
            }
        } else {
            p1Var = new p1(u1Var3, continuation);
        }
        Object obj = p1Var.f11932j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = p1Var.f11934l;
        if (i10 != 0) {
            if (i10 == 1) {
                c9.w0 w0Var3 = p1Var.f11931i;
                vVar2 = (v) p1Var.f11930h;
                u1 u1Var4 = p1Var.f11929e;
                uh.a.l0(obj);
                w0Var = w0Var3;
                u1Var3 = u1Var4;
                objG = obj;
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                w0Var2 = (c9.w0) p1Var.f11930h;
                u1Var2 = p1Var.f11929e;
                uh.a.l0(obj);
            }
            List list3 = (List) obj;
            Object obj2 = w0Var2.f4272e.get(0);
            gi.k.k(obj2, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
            u1Var2.f12001q = ((c9.b) obj2).f4176m;
            return list3;
        }
        uh.a.l0(obj);
        Iterator it = list.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!gi.k.d(((c9.w0) next).f4268a, "AppTask"));
        w0Var = (c9.w0) next;
        String str = u1Var3.f12000p;
        if (w0Var != null) {
            ArrayList arrayList = w0Var.f4272e;
            if (!arrayList.isEmpty()) {
                if (!u1Var3.f11995k.d()) {
                    Log.i(str, "queryAppContent: suggestion off");
                    return uh.a.O(new c9.v0("PREDICT_CONTENTS", u1Var3.f11733h));
                }
                List listSubList = arrayList.subList(0, Integer.min(arrayList.size(), u1Var3.f11997m.f10518q));
                ArrayList arrayList2 = new ArrayList();
                for (Object obj3 : listSubList) {
                    if (obj3 instanceof c9.b) {
                        arrayList2.add(obj3);
                    }
                }
                Iterator it2 = arrayList2.iterator();
                do {
                    boolean zHasNext = it2.hasNext();
                    cVar = u1Var3.f11996l;
                    if (!zHasNext) {
                        next2 = null;
                        break;
                    }
                    next2 = it2.next();
                } while (!(cVar.a(((c9.b) next2).f4176m, u1Var3.f11733h) != null));
                c9.b bVar = (c9.b) next2;
                if (bVar != null) {
                    String str2 = bVar.f4176m;
                    u1Var3.f12001q = str2;
                    f0 f0VarA = cVar.a(str2, u1Var3.f11733h);
                    if (f0VarA != null) {
                        p1Var.f11929e = u1Var3;
                        p1Var.f11930h = vVar2;
                        p1Var.f11931i = w0Var;
                        p1Var.f11934l = 1;
                        objG = f0VarA.g(vVar2, p1Var);
                        if (objG == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    } else {
                        list2 = null;
                    }
                    if (list2 != null) {
                        return list2;
                    }
                }
                c cVar2 = u1Var3.f11996l;
                Object obj4 = w0Var.f4272e.get(0);
                gi.k.k(obj4, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                String str3 = ((c9.b) obj4).f4176m;
                ArrayList arrayList3 = w0Var.f4272e;
                String strD = ((c9.i0) arrayList3.get(0)).d();
                String str4 = u1Var3.f11733h;
                Object obj5 = arrayList3.get(0);
                gi.k.k(obj5, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                String str5 = ((c9.b) obj5).f4177n;
                cVar2.getClass();
                gi.k.m(str3, "firstPackageName");
                gi.k.m(strD, "firstAppName");
                gi.k.m(str4, "keyword");
                f9.t0 t0Var = u1Var3.f11995k;
                gi.k.m(t0Var, "preferenceManager");
                gi.k.m(str5, ParserConstants.ATTR_CLASS_NAME);
                p pVar = new p(str4, str3, strD, t0Var, cVar2.f11678d, str5);
                p1Var.f11929e = u1Var3;
                p1Var.f11930h = w0Var;
                p1Var.f11931i = null;
                p1Var.f11934l = 2;
                objG2 = pVar.g(vVar2, p1Var);
                if (objG2 == coroutine_suspended) {
                    return coroutine_suspended;
                }
                u1Var2 = u1Var3;
                w0Var2 = w0Var;
                obj = objG2;
                List list4 = (List) obj;
                Object obj6 = w0Var2.f4272e.get(0);
                gi.k.k(obj6, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
                u1Var2.f12001q = ((c9.b) obj6).f4176m;
                return list4;
            }
        }
        Log.i(str, "queryAppContent: empty app list");
        return uh.a.O(new c9.v0("PREDICT_CONTENTS", u1Var3.f11733h));
        list2 = (List) objG;
        if (list2 != null) {
            return list2;
        }
        c cVar3 = u1Var3.f11996l;
        Object obj7 = w0Var.f4272e.get(0);
        gi.k.k(obj7, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
        String str6 = ((c9.b) obj7).f4176m;
        ArrayList arrayList4 = w0Var.f4272e;
        String strD2 = ((c9.i0) arrayList4.get(0)).d();
        String str7 = u1Var3.f11733h;
        Object obj8 = arrayList4.get(0);
        gi.k.k(obj8, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
        String str8 = ((c9.b) obj8).f4177n;
        cVar3.getClass();
        gi.k.m(str6, "firstPackageName");
        gi.k.m(strD2, "firstAppName");
        gi.k.m(str7, "keyword");
        f9.t0 t0Var2 = u1Var3.f11995k;
        gi.k.m(t0Var2, "preferenceManager");
        gi.k.m(str8, ParserConstants.ATTR_CLASS_NAME);
        p pVar2 = new p(str7, str6, strD2, t0Var2, cVar3.f11678d, str8);
        p1Var.f11929e = u1Var3;
        p1Var.f11930h = w0Var;
        p1Var.f11931i = null;
        p1Var.f11934l = 2;
        objG2 = pVar2.g(vVar2, p1Var);
        if (objG2 == coroutine_suspended) {
            return coroutine_suspended;
        }
        u1Var2 = u1Var3;
        w0Var2 = w0Var;
        obj = objG2;
        List list5 = (List) obj;
        Object obj9 = w0Var2.f4272e.get(0);
        gi.k.k(obj9, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent");
        u1Var2.f12001q = ((c9.b) obj9).f4176m;
        return list5;
    }

    @Override // g9.f0
    public final Object d(v vVar) {
        BuildersKt__Builders_commonKt.launch$default(vVar.f12008c, null, null, new o1(this, null), 3, null);
        return this.f11735j;
    }

    @Override // g9.f0
    public final Object g(v vVar, Continuation continuation) {
        kotlin.jvm.internal.z zVar = new kotlin.jvm.internal.z();
        zVar.f16619e = nm.o.f18313e;
        BuildersKt__BuildersKt.runBlocking$default(null, new t1(this, zVar, vVar, null), 1, null);
        return zVar.f16619e;
    }
}
