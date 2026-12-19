package androidx.appcompat.widget;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class a implements y0.k1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f944a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f945b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ b f946c;

    public a(b bVar) {
        this.f946c = bVar;
    }

    @Override // y0.k1
    public final void a(View view) {
        this.f944a = true;
    }

    @Override // y0.k1
    public final void b() {
        super/*android.view.View*/.setVisibility(0);
        this.f944a = false;
    }

    @Override // y0.k1
    public final void c() {
        if (this.f944a) {
            return;
        }
        b bVar = this.f946c;
        bVar.f957l = null;
        super/*android.view.View*/.setVisibility(this.f945b);
    }
}
