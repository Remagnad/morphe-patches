package x3;

import android.util.Log;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import nm.j;
import nm.o;

/* JADX INFO: loaded from: classes.dex */
public final class c extends zn.a {
    public final d A;
    public final int B;
    public final t5.c C;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final Object f25139x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final String f25140y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final String f25141z;

    public c(Object obj, String str, d dVar, int i6) {
        Collection collectionO;
        k.m(obj, "value");
        k.m(str, "tag");
        k.m(dVar, "logger");
        com.honeyspace.ui.common.parser.a.u(i6, "verificationMode");
        this.f25139x = obj;
        this.f25140y = str;
        this.f25141z = "Ratio must be in range (0.0, 1.0). Use SplitType.expandContainers() instead of 0 or 1.";
        this.A = dVar;
        this.B = i6;
        t5.c cVar = new t5.c(zn.a.k(obj, "Ratio must be in range (0.0, 1.0). Use SplitType.expandContainers() instead of 0 or 1."));
        StackTraceElement[] stackTrace = cVar.getStackTrace();
        k.l(stackTrace, "stackTrace");
        int length = stackTrace.length - 2;
        length = length < 0 ? 0 : length;
        if (!(length >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested element count ", length, " is less than zero.").toString());
        }
        if (length == 0) {
            collectionO = o.f18313e;
        } else {
            int length2 = stackTrace.length;
            if (length >= length2) {
                collectionO = j.m1(stackTrace);
            } else if (length == 1) {
                collectionO = uh.a.O(stackTrace[length2 - 1]);
            } else {
                ArrayList arrayList = new ArrayList(length);
                for (int i10 = length2 - length; i10 < length2; i10++) {
                    arrayList.add(stackTrace[i10]);
                }
                collectionO = arrayList;
            }
        }
        cVar.setStackTrace((StackTraceElement[]) collectionO.toArray(new StackTraceElement[0]));
        this.C = cVar;
    }

    @Override // zn.a
    public final Object j() throws t5.c {
        int iG = b3.g(this.B);
        if (iG == 0) {
            throw this.C;
        }
        if (iG != 1) {
            if (iG == 2) {
                return null;
            }
            throw new y();
        }
        String strK = zn.a.k(this.f25139x, this.f25141z);
        ((oc.a) this.A).getClass();
        String str = this.f25140y;
        k.m(str, "tag");
        k.m(strK, "message");
        Log.d(str, strK);
        return null;
    }
}
