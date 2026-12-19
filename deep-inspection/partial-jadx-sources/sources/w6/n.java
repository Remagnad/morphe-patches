package w6;

import android.graphics.Canvas;
import android.graphics.Matrix;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class n extends t {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ List f24751c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Matrix f24752d;

    public n(ArrayList arrayList, Matrix matrix) {
        this.f24751c = arrayList;
        this.f24752d = matrix;
    }

    @Override // w6.t
    public final void a(Matrix matrix, v6.a aVar, int i6, Canvas canvas) {
        Iterator it = this.f24751c.iterator();
        while (it.hasNext()) {
            ((t) it.next()).a(this.f24752d, aVar, i6, canvas);
        }
    }
}
