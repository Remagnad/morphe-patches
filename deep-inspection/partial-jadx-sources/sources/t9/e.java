package t9;

import android.view.View;
import d9.o;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f22908h = 0;

    /* JADX WARN: Illegal instructions before constructor call */
    public e(d9.g gVar) {
        View root = gVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
    }

    @Override // t9.d
    public final void r(a aVar, CoroutineScope coroutineScope) {
        switch (this.f22908h) {
            case 0:
                gi.k.m(aVar, "card");
                break;
            default:
                gi.k.m(aVar, "card");
                break;
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public e(o oVar) {
        View root = oVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
    }
}
