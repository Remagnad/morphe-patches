package r3;

import android.view.View;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class k implements q {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f21140e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ArrayList f21141h;

    public k(View view, ArrayList arrayList) {
        this.f21140e = view;
        this.f21141h = arrayList;
    }

    @Override // r3.q
    public final void a() {
    }

    @Override // r3.q
    public final void b() {
    }

    @Override // r3.q
    public final void c(r rVar) {
        rVar.w(this);
        this.f21140e.setVisibility(8);
        ArrayList arrayList = this.f21141h;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((View) arrayList.get(i6)).setVisibility(0);
        }
    }

    @Override // r3.q
    public final void d() {
    }

    @Override // r3.q
    public final void e(r rVar) {
        rVar.w(this);
        rVar.a(this);
    }
}
