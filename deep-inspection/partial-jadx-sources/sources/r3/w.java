package r3;

import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.performance.BinderChecker;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class w extends r {
    public int F;
    public ArrayList D = new ArrayList();
    public boolean E = true;
    public boolean G = false;
    public int H = 0;

    @Override // r3.r
    public final void A(long j10) {
        ArrayList arrayList;
        this.f21160i = j10;
        if (j10 < 0 || (arrayList = this.D) == null) {
            return;
        }
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).A(j10);
        }
    }

    @Override // r3.r
    public final void B(gi.k kVar) {
        this.f21175y = kVar;
        this.H |= 8;
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).B(kVar);
        }
    }

    @Override // r3.r
    public final void C(TimeInterpolator timeInterpolator) {
        this.H |= 1;
        ArrayList arrayList = this.D;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                ((r) this.D.get(i6)).C(timeInterpolator);
            }
        }
        this.f21161j = timeInterpolator;
    }

    @Override // r3.r
    public final void D(e2.b bVar) {
        super.D(bVar);
        this.H |= 4;
        if (this.D != null) {
            for (int i6 = 0; i6 < this.D.size(); i6++) {
                ((r) this.D.get(i6)).D(bVar);
            }
        }
    }

    @Override // r3.r
    public final void E() {
        this.H |= 2;
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).E();
        }
    }

    @Override // r3.r
    public final void F(long j10) {
        this.f21159h = j10;
    }

    @Override // r3.r
    public final String H(String str) {
        String strH = super.H(str);
        for (int i6 = 0; i6 < this.D.size(); i6++) {
            StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(strH, ParserConstants.NEW_LINE);
            sbQ.append(((r) this.D.get(i6)).H(str + BinderChecker.LINE_PREFIX));
            strH = sbQ.toString();
        }
        return strH;
    }

    public final void I(r rVar) {
        this.D.add(rVar);
        rVar.f21166o = this;
        long j10 = this.f21160i;
        if (j10 >= 0) {
            rVar.A(j10);
        }
        if ((this.H & 1) != 0) {
            rVar.C(this.f21161j);
        }
        if ((this.H & 2) != 0) {
            rVar.E();
        }
        if ((this.H & 4) != 0) {
            rVar.D(this.f21176z);
        }
        if ((this.H & 8) != 0) {
            rVar.B(this.f21175y);
        }
    }

    @Override // r3.r
    public final void a(q qVar) {
        super.a(qVar);
    }

    @Override // r3.r
    public final void b(View view) {
        for (int i6 = 0; i6 < this.D.size(); i6++) {
            ((r) this.D.get(i6)).b(view);
        }
        this.f21163l.add(view);
    }

    @Override // r3.r
    public final void d() {
        super.d();
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).d();
        }
    }

    @Override // r3.r
    public final void e(x xVar) {
        View view = xVar.f21184b;
        if (t(view)) {
            for (r rVar : this.D) {
                if (rVar.t(view)) {
                    rVar.e(xVar);
                    xVar.f21185c.add(rVar);
                }
            }
        }
    }

    @Override // r3.r
    public final void g(x xVar) {
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).g(xVar);
        }
    }

    @Override // r3.r
    public final void h(x xVar) {
        View view = xVar.f21184b;
        if (t(view)) {
            for (r rVar : this.D) {
                if (rVar.t(view)) {
                    rVar.h(xVar);
                    xVar.f21185c.add(rVar);
                }
            }
        }
    }

    @Override // r3.r
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public final r clone() {
        w wVar = (w) super.clone();
        wVar.D = new ArrayList();
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            r rVarClone = ((r) this.D.get(i6)).clone();
            wVar.D.add(rVarClone);
            rVarClone.f21166o = wVar;
        }
        return wVar;
    }

    @Override // r3.r
    public final void m(ViewGroup viewGroup, w8.h0 h0Var, w8.h0 h0Var2, ArrayList arrayList, ArrayList arrayList2) {
        long j10 = this.f21159h;
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            r rVar = (r) this.D.get(i6);
            if (j10 > 0 && (this.E || i6 == 0)) {
                long j11 = rVar.f21159h;
                if (j11 > 0) {
                    rVar.F(j11 + j10);
                } else {
                    rVar.F(j10);
                }
            }
            rVar.m(viewGroup, h0Var, h0Var2, arrayList, arrayList2);
        }
    }

    @Override // r3.r
    public final void v(View view) {
        super.v(view);
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).v(view);
        }
    }

    @Override // r3.r
    public final void w(q qVar) {
        super.w(qVar);
    }

    @Override // r3.r
    public final void x(View view) {
        for (int i6 = 0; i6 < this.D.size(); i6++) {
            ((r) this.D.get(i6)).x(view);
        }
        this.f21163l.remove(view);
    }

    @Override // r3.r
    public final void y(ViewGroup viewGroup) {
        super.y(viewGroup);
        int size = this.D.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((r) this.D.get(i6)).y(viewGroup);
        }
    }

    @Override // r3.r
    public final void z() {
        if (this.D.isEmpty()) {
            G();
            n();
            return;
        }
        v vVar = new v(this);
        Iterator it = this.D.iterator();
        while (it.hasNext()) {
            ((r) it.next()).a(vVar);
        }
        this.F = this.D.size();
        if (this.E) {
            Iterator it2 = this.D.iterator();
            while (it2.hasNext()) {
                ((r) it2.next()).z();
            }
            return;
        }
        for (int i6 = 1; i6 < this.D.size(); i6++) {
            ((r) this.D.get(i6 - 1)).a(new g(2, this, (r) this.D.get(i6)));
        }
        r rVar = (r) this.D.get(0);
        if (rVar != null) {
            rVar.z();
        }
    }
}
