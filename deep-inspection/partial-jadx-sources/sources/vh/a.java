package vh;

import android.content.Context;
import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24555e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b f24556h;

    public /* synthetic */ a(b bVar, int i6) {
        this.f24555e = i6;
        this.f24556h = bVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f24555e;
        b bVar = this.f24556h;
        switch (i6) {
            case 0:
                bVar.postValue(hi.a.x(bVar.f24558a, bVar.f24559b));
                break;
            default:
                Context context = bVar.f24558a;
                Uri uri = bVar.f24559b;
                bVar.postValue(hi.a.x(context, uri));
                tm.a.R("CommandLiveDataImpl", "onActive: " + bVar + uri);
                break;
        }
    }
}
