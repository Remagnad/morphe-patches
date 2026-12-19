package a7;

import android.text.Editable;

/* JADX INFO: loaded from: classes.dex */
public final class j extends r6.n {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l f184e;

    public j(l lVar) {
        this.f184e = lVar;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        this.f184e.b().a();
    }

    @Override // r6.n, android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        this.f184e.b().b();
    }
}
