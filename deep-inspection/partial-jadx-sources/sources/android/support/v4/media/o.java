package android.support.v4.media;

import android.os.Bundle;
import f9.a2;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f589a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f590b = new ArrayList();

    public final void a(Bundle bundle, a2 a2Var) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f590b;
            int size = arrayList.size();
            ArrayList arrayList2 = this.f589a;
            if (i6 >= size) {
                arrayList2.add(a2Var);
                arrayList.add(bundle);
                return;
            } else {
                if (k9.a.e((Bundle) arrayList.get(i6), bundle)) {
                    arrayList2.set(i6, a2Var);
                    return;
                }
                i6++;
            }
        }
    }
}
