package c4;

import android.graphics.Path;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f3982a;

    public c(int i6) {
        if (i6 == 1) {
            this.f3982a = new ArrayList();
        } else if (i6 != 2) {
            this.f3982a = new ArrayList();
        } else {
            this.f3982a = new ArrayList(20);
        }
    }

    public final void a(String str, String str2) {
        ArrayList arrayList = this.f3982a;
        arrayList.add(str);
        arrayList.add(str2.trim());
    }

    public final void b(Path path) {
        ArrayList arrayList = this.f3982a;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            u uVar = (u) arrayList.get(size);
            m4.f fVar = m4.g.f17430a;
            if (uVar != null && !uVar.f4099a) {
                m4.g.a(path, uVar.f4102d.l() / 100.0f, uVar.f4103e.l() / 100.0f, uVar.f4104f.l() / 360.0f);
            }
        }
    }

    public final void c(String str) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f3982a;
            if (i6 >= arrayList.size()) {
                return;
            }
            if (str.equalsIgnoreCase((String) arrayList.get(i6))) {
                arrayList.remove(i6);
                arrayList.remove(i6);
                i6 -= 2;
            }
            i6 += 2;
        }
    }

    public final void d(String str, String str2) {
        nn.o.a(str);
        nn.o.b(str2, str);
        c(str);
        a(str, str2);
    }
}
