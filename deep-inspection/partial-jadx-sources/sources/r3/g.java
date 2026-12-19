package r3;

import android.view.View;
import androidx.appcompat.widget.d4;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class g extends s {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21127e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21128h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21129i;

    public /* synthetic */ g(int i6, Object obj, Object obj2) {
        this.f21127e = i6;
        this.f21129i = obj;
        this.f21128h = obj2;
    }

    @Override // r3.q
    public final void c(r rVar) {
        int i6 = this.f21127e;
        Object obj = this.f21128h;
        switch (i6) {
            case 0:
                d4 d4Var = y.f21186a;
                ((View) obj).setTransitionAlpha(1.0f);
                rVar.w(this);
                break;
            case 1:
                ((ArrayList) ((androidx.collection.b) obj).get(((t) this.f21129i).f21178h)).remove(rVar);
                rVar.w(this);
                break;
            default:
                ((r) obj).z();
                rVar.w(this);
                break;
        }
    }
}
