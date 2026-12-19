package v0;

import android.support.v4.media.n;
import androidx.collection.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e implements x0.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24173a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24174b;

    public /* synthetic */ e(int i6, Object obj) {
        this.f24173a = i6;
        this.f24174b = obj;
    }

    public final void a(f fVar) {
        switch (this.f24173a) {
            case 0:
                if (fVar == null) {
                    fVar = new f(-3);
                }
                ((n) this.f24174b).q(fVar);
                return;
            default:
                synchronized (g.f24179c) {
                    k kVar = g.f24180d;
                    ArrayList arrayList = (ArrayList) kVar.get((String) this.f24174b);
                    if (arrayList == null) {
                        return;
                    }
                    kVar.remove((String) this.f24174b);
                    for (int i6 = 0; i6 < arrayList.size(); i6++) {
                        ((x0.a) arrayList.get(i6)).accept(fVar);
                    }
                    return;
                }
        }
    }

    @Override // x0.a
    public final /* bridge */ /* synthetic */ void accept(Object obj) {
        switch (this.f24173a) {
            case 0:
                a((f) obj);
                break;
            default:
                a((f) obj);
                break;
        }
    }
}
