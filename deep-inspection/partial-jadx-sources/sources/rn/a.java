package rn;

import androidx.activity.result.j;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.logging.Logger;
import nn.a0;
import nn.b0;
import nn.k;
import nn.p;
import nn.q;
import nn.r;
import nn.y;
import nn.z;
import xn.m;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final k f21825a;

    public a(qh.a aVar) {
        this.f21825a = aVar;
    }

    @Override // nn.q
    public final a0 a(g gVar) {
        boolean z2;
        y yVar = gVar.f21834f;
        yVar.getClass();
        w8.h hVar = new w8.h(yVar);
        j jVar = yVar.f18515d;
        if (jVar != null) {
            r rVar = (r) jVar.f692i;
            if (rVar != null) {
                ((c4.c) hVar.f24856j).d("Content-Type", rVar.f18450a);
            }
            long j10 = jVar.f690e;
            if (j10 != -1) {
                ((c4.c) hVar.f24856j).d("Content-Length", Long.toString(j10));
                hVar.h("Transfer-Encoding");
            } else {
                ((c4.c) hVar.f24856j).d("Transfer-Encoding", "chunked");
                hVar.h("Content-Length");
            }
        }
        String strA = yVar.a("Host");
        p pVar = yVar.f18512a;
        if (strA == null) {
            ((c4.c) hVar.f24856j).d("Host", on.c.l(pVar, false));
        }
        if (yVar.a("Connection") == null) {
            ((c4.c) hVar.f24856j).d("Connection", "Keep-Alive");
        }
        if (yVar.a("Accept-Encoding") == null && yVar.a("Range") == null) {
            ((c4.c) hVar.f24856j).d("Accept-Encoding", "gzip");
            z2 = true;
        } else {
            z2 = false;
        }
        k kVar = this.f21825a;
        ((qh.a) kVar).getClass();
        List listEmptyList = Collections.emptyList();
        if (!listEmptyList.isEmpty()) {
            StringBuilder sb2 = new StringBuilder();
            int size = listEmptyList.size();
            for (int i6 = 0; i6 < size; i6++) {
                if (i6 > 0) {
                    sb2.append("; ");
                }
                nn.j jVar2 = (nn.j) listEmptyList.get(i6);
                sb2.append(jVar2.f18418a);
                sb2.append('=');
                sb2.append(jVar2.f18419b);
            }
            ((c4.c) hVar.f24856j).d("Cookie", sb2.toString());
        }
        if (yVar.a("User-Agent") == null) {
            ((c4.c) hVar.f24856j).d("User-Agent", "okhttp/3.12.6");
        }
        a0 a0VarA = gVar.a(hVar.a(), gVar.f21830b, gVar.f21831c, gVar.f21832d);
        f.d(kVar, pVar, a0VarA.f18339l);
        z zVar = new z(a0VarA);
        zVar.f18518a = yVar;
        if (z2 && "gzip".equalsIgnoreCase(a0VarA.N("Content-Encoding")) && f.b(a0VarA)) {
            xn.k kVar2 = new xn.k(((b0) a0VarA.f18340m).f18349i);
            c4.c cVarE = a0VarA.f18339l.e();
            cVarE.c("Content-Encoding");
            cVarE.c("Content-Length");
            ArrayList arrayList = cVarE.f3982a;
            String[] strArr = (String[]) arrayList.toArray(new String[arrayList.size()]);
            c4.c cVar = new c4.c(2);
            Collections.addAll(cVar.f3982a, strArr);
            zVar.f18523f = cVar;
            String strN = a0VarA.N("Content-Type");
            Logger logger = m.f25786a;
            zVar.f18524g = new b0(strN, -1L, new xn.q(kVar2));
        }
        return zVar.a();
    }
}
