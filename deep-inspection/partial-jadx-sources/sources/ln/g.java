package ln;

import java.util.Set;
import kn.r;
import kn.v;
import nm.u;

/* JADX INFO: loaded from: classes2.dex */
public class g extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17338e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final r f17339f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f17340g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final hn.g f17341h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(kn.b bVar, r rVar, String str, hn.g gVar) {
        super(bVar);
        gi.k.m(bVar, "json");
        gi.k.m(rVar, "value");
        this.f17339f = rVar;
        this.f17340g = str;
        this.f17341h = gVar;
    }

    @Override // ln.a
    public kn.j O(String str) {
        gi.k.m(str, "tag");
        return (kn.j) u.s0(Q(), str);
    }

    @Override // ln.a
    /* JADX INFO: renamed from: S, reason: merged with bridge method [inline-methods] */
    public r Q() {
        return this.f17339f;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x003d  */
    @Override // in.a
    public int a(hn.g gVar) {
        boolean z2;
        gi.k.m(gVar, "descriptor");
        while (this.f17338e < gVar.f()) {
            int i6 = this.f17338e;
            this.f17338e = i6 + 1;
            String strL = L(gVar, i6);
            if (Q().containsKey(strL)) {
                if (this.f17316c.f17326g) {
                    hn.g gVarH = gVar.h(this.f17338e - 1);
                    if (!(O(strL) instanceof kn.o) || gVarH.c()) {
                        if (gi.k.d(gVarH.e(), hn.j.f13979a)) {
                            kn.j jVarO = O(strL);
                            if (!(jVarO instanceof v)) {
                                jVarO = null;
                            }
                            v vVar = (v) jVarO;
                            if (vVar != null) {
                                String strS = vVar instanceof kn.o ? null : vVar.s();
                                if (strS != null && gVarH.d(strS) == -3) {
                                    z2 = true;
                                }
                            }
                        }
                        z2 = false;
                    } else {
                        z2 = true;
                    }
                    if (!z2) {
                    }
                }
                return this.f17338e - 1;
            }
        }
        return -1;
    }

    @Override // ln.a, in.a
    public void f(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        if (this.f17316c.f17321b || (gVar.e() instanceof hn.d)) {
            return;
        }
        Set setD = tm.a.d(gVar);
        for (String str : Q().keySet()) {
            if (!setD.contains(str) && (!gi.k.d(str, this.f17340g))) {
                String string = Q().toString();
                gi.k.m(str, "key");
                StringBuilder sbT = android.support.v4.media.e.t("Encountered unknown key '", str, "'.\nUse 'ignoreUnknownKeys = true' in 'Json {}' builder to ignore unknown keys.\nCurrent input: ");
                sbT.append(t5.f.y(-1, string));
                throw t5.f.e(-1, sbT.toString());
            }
        }
    }

    @Override // ln.a, in.c
    public final in.a i(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        return gVar == this.f17341h ? this : super.i(gVar);
    }
}
