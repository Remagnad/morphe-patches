package t6;

import android.graphics.Typeface;
import gi.k;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class c extends k {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ s f22780q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ e f22781r;

    public c(e eVar, s sVar) {
        this.f22781r = eVar;
        this.f22780q = sVar;
    }

    @Override // gi.k
    public final void J(int i6) {
        this.f22781r.f22798m = true;
        this.f22780q.T(i6);
    }

    @Override // gi.k
    public final void K(Typeface typeface) {
        e eVar = this.f22781r;
        eVar.f22799n = Typeface.create(typeface, eVar.f22788c);
        eVar.f22798m = true;
        this.f22780q.U(eVar.f22799n, false);
    }
}
