package of;

import android.content.res.Resources;
import android.view.View;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Resources f18932a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final um.a f18933b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public View f18934c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CopyOnWriteArrayList f18935d = new CopyOnWriteArrayList();

    public a0(Resources resources, j0 j0Var) {
        this.f18932a = resources;
        this.f18933b = j0Var;
    }

    public final void a() {
        Iterator it = this.f18935d.iterator();
        while (it.hasNext()) {
            ((y) it.next()).a();
        }
    }
}
