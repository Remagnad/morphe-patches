package sh;

import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f22560d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f22561e;

    public f(String str) {
        this.f22561e = str;
    }

    @Override // sh.c
    public final int b() {
        switch (this.f22560d) {
            case 0:
                return 5;
            default:
                return 4;
        }
    }

    @Override // sh.c
    public final Bundle d() {
        int i6 = this.f22560d;
        String str = this.f22561e;
        switch (i6) {
            case 0:
                Bundle bundleD = super.d();
                bundleD.putString("key_new_value", str);
                return bundleD;
            default:
                Bundle bundleD2 = super.d();
                bundleD2.putString("key_new_value", str);
                return bundleD2;
        }
    }
}
