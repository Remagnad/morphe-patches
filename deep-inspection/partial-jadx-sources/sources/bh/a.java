package bh;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements hh.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3808a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ f f3809b;

    public /* synthetic */ a(f fVar, int i6) {
        this.f3808a = i6;
        this.f3809b = fVar;
    }

    @Override // hh.b
    public final Bundle a(Context context, Object obj, String str, Bundle bundle) {
        int i6 = this.f3808a;
        f fVar = this.f3809b;
        switch (i6) {
            case 0:
                int i10 = c.f3812c;
                ch.c.c("c", "[" + str + "] REQUEST_CANCEL");
                ((c) fVar).getClass();
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean("is_success", true);
                return bundle2;
            case 1:
                ((c) fVar).getClass();
                return f.d(bundle, str);
            default:
                ((h) fVar).getClass();
                return f.d(bundle, str);
        }
    }
}
