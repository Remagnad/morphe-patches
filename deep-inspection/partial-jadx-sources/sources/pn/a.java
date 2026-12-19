package pn;

import android.support.v4.media.e;
import com.google.api.client.http.HttpMethods;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import nn.a0;
import nn.d;
import nn.o;
import nn.q;
import nn.t;
import nn.u;
import nn.y;
import nn.z;
import on.c;
import rn.g;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f20417a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f20418b;

    public /* synthetic */ a(int i6, t tVar) {
        this.f20417a = i6;
        this.f20418b = tVar;
    }

    public static boolean b(String str) {
        return "Content-Length".equalsIgnoreCase(str) || "Content-Encoding".equalsIgnoreCase(str) || "Content-Type".equalsIgnoreCase(str);
    }

    public static boolean c(String str) {
        return ("Connection".equalsIgnoreCase(str) || "Keep-Alive".equalsIgnoreCase(str) || "Proxy-Authenticate".equalsIgnoreCase(str) || "Proxy-Authorization".equalsIgnoreCase(str) || "TE".equalsIgnoreCase(str) || "Trailers".equalsIgnoreCase(str) || "Transfer-Encoding".equalsIgnoreCase(str) || "Upgrade".equalsIgnoreCase(str)) ? false : true;
    }

    public static a0 d(a0 a0Var) {
        if (a0Var == null || a0Var.f18340m == null) {
            return a0Var;
        }
        z zVar = new z(a0Var);
        zVar.f18524g = null;
        return zVar.a();
    }

    @Override // nn.q
    public final a0 a(g gVar) {
        switch (this.f20417a) {
            case 0:
                Object obj = this.f20418b;
                e.w(obj);
                System.currentTimeMillis();
                y yVar = gVar.f21834f;
                zh.a aVar = new zh.a(yVar, (Object) null, 10);
                if (((y) aVar.f26391h) != null) {
                    d dVarA = yVar.f18517f;
                    if (dVarA == null) {
                        dVarA = d.a(yVar.f18514c);
                        yVar.f18517f = dVarA;
                    }
                    if (dVarA.f18363j) {
                        aVar = new zh.a((Object) null, (Object) null, 10);
                    }
                }
                y yVar2 = (y) aVar.f26391h;
                a0 a0Var = (a0) aVar.f26392i;
                e.w(obj);
                if (yVar2 == null && a0Var == null) {
                    z zVar = new z();
                    zVar.f18518a = gVar.f21834f;
                    zVar.f18519b = u.HTTP_1_1;
                    zVar.f18520c = 504;
                    zVar.f18521d = "Unsatisfiable Request (only-if-cached)";
                    zVar.f18524g = c.f19547c;
                    zVar.f18528k = -1L;
                    zVar.f18529l = System.currentTimeMillis();
                    return zVar.a();
                }
                if (yVar2 == null) {
                    a0Var.getClass();
                    z zVar2 = new z(a0Var);
                    a0 a0VarD = d(a0Var);
                    if (a0VarD != null) {
                        z.b("cacheResponse", a0VarD);
                    }
                    zVar2.f18526i = a0VarD;
                    return zVar2.a();
                }
                a0 a0VarA = gVar.a(yVar2, gVar.f21830b, gVar.f21831c, gVar.f21832d);
                if (a0Var != null) {
                    if (a0VarA.f18336i == 304) {
                        z zVar3 = new z(a0Var);
                        ArrayList arrayList = new ArrayList(20);
                        o oVar = a0Var.f18339l;
                        int length = oVar.f18437a.length / 2;
                        int i6 = 0;
                        while (true) {
                            o oVar2 = a0VarA.f18339l;
                            if (i6 >= length) {
                                int length2 = oVar2.f18437a.length / 2;
                                for (int i10 = 0; i10 < length2; i10++) {
                                    String strD = oVar2.d(i10);
                                    if (!b(strD) && c(strD)) {
                                        qh.a aVar2 = qh.a.f20936h;
                                        String strF = oVar2.f(i10);
                                        aVar2.getClass();
                                        arrayList.add(strD);
                                        arrayList.add(strF.trim());
                                    }
                                }
                                String[] strArr = (String[]) arrayList.toArray(new String[arrayList.size()]);
                                c4.c cVar = new c4.c(2);
                                Collections.addAll(cVar.f3982a, strArr);
                                zVar3.f18523f = cVar;
                                zVar3.f18528k = a0VarA.f18344q;
                                zVar3.f18529l = a0VarA.f18345r;
                                a0 a0VarD2 = d(a0Var);
                                if (a0VarD2 != null) {
                                    z.b("cacheResponse", a0VarD2);
                                }
                                zVar3.f18526i = a0VarD2;
                                a0 a0VarD3 = d(a0VarA);
                                if (a0VarD3 != null) {
                                    z.b("networkResponse", a0VarD3);
                                }
                                zVar3.f18525h = a0VarD3;
                                zVar3.a();
                                a0VarA.f18340m.close();
                                e.w(obj);
                                throw null;
                            }
                            String strD2 = oVar.d(i6);
                            String strF2 = oVar.f(i6);
                            if ((!"Warning".equalsIgnoreCase(strD2) || !strF2.startsWith("1")) && (b(strD2) || !c(strD2) || oVar2.c(strD2) == null)) {
                                qh.a.f20936h.getClass();
                                arrayList.add(strD2);
                                arrayList.add(strF2.trim());
                            }
                            i6++;
                        }
                    } else {
                        c.d(a0Var.f18340m);
                    }
                }
                z zVar4 = new z(a0VarA);
                a0 a0VarD4 = d(a0Var);
                if (a0VarD4 != null) {
                    z.b("cacheResponse", a0VarD4);
                }
                zVar4.f18526i = a0VarD4;
                a0 a0VarD5 = d(a0VarA);
                if (a0VarD5 != null) {
                    z.b("networkResponse", a0VarD5);
                }
                zVar4.f18525h = a0VarD5;
                a0 a0VarA2 = zVar4.a();
                e.w(obj);
                return a0VarA2;
            default:
                y yVar3 = gVar.f21834f;
                qn.e eVar = gVar.f21830b;
                boolean z2 = !yVar3.f18513b.equals(HttpMethods.GET);
                t tVar = (t) this.f20418b;
                eVar.getClass();
                int i11 = gVar.f21837i;
                int i12 = gVar.f21838j;
                int i13 = gVar.f21839k;
                tVar.getClass();
                try {
                    rn.d dVarH = eVar.e(i11, i12, i13, tVar.f18492z, z2).h(tVar, gVar, eVar);
                    synchronized (eVar.f21060d) {
                        try {
                            eVar.f21070n = dVarH;
                        } catch (Throwable th2) {
                            throw th2;
                        }
                        break;
                    }
                    return gVar.a(yVar3, eVar, dVarH, eVar.b());
                } catch (IOException e3) {
                    throw new qn.c(e3);
                }
        }
    }
}
