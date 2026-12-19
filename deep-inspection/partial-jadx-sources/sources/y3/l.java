package y3;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public List f25932a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ m f25933b;

    public l(m mVar) {
        this.f25933b = mVar;
    }

    public final void a(ArrayList arrayList) {
        this.f25932a = arrayList;
        Iterator it = this.f25933b.f25938d.iterator();
        if (it.hasNext()) {
            android.support.v4.media.e.w(it.next());
            throw null;
        }
    }
}
