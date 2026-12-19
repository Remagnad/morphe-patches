package androidx.activity;

import android.os.Bundle;
import androidx.fragment.app.d0;
import androidx.fragment.app.x0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c implements h3.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f642a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f643b;

    public /* synthetic */ c(int i6, Object obj) {
        this.f642a = i6;
        this.f643b = obj;
    }

    @Override // h3.c
    public final Bundle saveState() {
        int i6 = this.f642a;
        Object obj = this.f643b;
        switch (i6) {
            case 0:
                return i.b((i) obj);
            case 1:
                return d0.e((d0) obj);
            default:
                return ((x0) obj).V();
        }
    }
}
