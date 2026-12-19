package sh;

import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f22553d;

    public a(boolean z2) {
        this.f22553d = z2;
    }

    @Override // sh.c
    public final String a() {
        return null;
    }

    @Override // sh.c
    public final int b() {
        return 1;
    }

    @Override // sh.c
    public final Bundle d() {
        Bundle bundleD = super.d();
        bundleD.putBoolean("key_new_state", this.f22553d);
        return bundleD;
    }
}
