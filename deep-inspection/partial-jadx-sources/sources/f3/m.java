package f3;

import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class m extends k.d {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(d0 d0Var, int i6) {
        super(d0Var);
        if (i6 != 1) {
            gi.k.m(d0Var, "database");
        } else {
            gi.k.m(d0Var, "database");
            super(d0Var);
        }
    }

    public abstract void i(k3.j jVar, Object obj);

    public final int j(Object obj) {
        k3.j jVarC = c();
        try {
            i(jVarC, obj);
            return jVarC.l();
        } finally {
            h(jVarC);
        }
    }

    public final void k(Object obj) {
        k3.j jVarC = c();
        try {
            i(jVarC, obj);
            jVarC.V();
        } finally {
            h(jVarC);
        }
    }

    public final om.b l(List list) {
        gi.k.m(list, "entities");
        k3.j jVarC = c();
        try {
            om.b bVar = new om.b();
            Iterator it = list.iterator();
            while (it.hasNext()) {
                i(jVarC, it.next());
                bVar.add(Long.valueOf(jVarC.V()));
            }
            return uh.a.g(bVar);
        } finally {
            h(jVarC);
        }
    }
}
