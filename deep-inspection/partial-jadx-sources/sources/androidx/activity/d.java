package androidx.activity;

import android.content.Context;
import androidx.fragment.app.d0;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class d implements b.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f644a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ i f645b;

    public /* synthetic */ d(i iVar, int i6) {
        this.f644a = i6;
        this.f645b = iVar;
    }

    @Override // b.b
    public final void a(Context context) {
        int i6 = this.f644a;
        i iVar = this.f645b;
        switch (i6) {
            case 0:
                i.a(iVar);
                break;
            default:
                d0.d((d0) iVar);
                break;
        }
    }
}
