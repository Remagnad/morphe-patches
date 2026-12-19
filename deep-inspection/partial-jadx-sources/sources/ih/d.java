package ih;

import android.content.Context;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import w6.f;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14541e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f14542h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f14543i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ParcelFileDescriptor f14544j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ String f14545k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Uri f14546l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ hh.b f14547m;

    public /* synthetic */ d(hh.b bVar, Object obj, Context context, ParcelFileDescriptor parcelFileDescriptor, String str, Uri uri, int i6) {
        this.f14541e = i6;
        this.f14547m = bVar;
        this.f14542h = obj;
        this.f14543i = context;
        this.f14544j = parcelFileDescriptor;
        this.f14545k = str;
        this.f14546l = uri;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f14541e;
        ParcelFileDescriptor parcelFileDescriptor = this.f14544j;
        Context context = this.f14543i;
        Object obj = this.f14542h;
        switch (i6) {
            case 0:
                ((b) obj).backup(context, parcelFileDescriptor, new f(7, this));
                break;
            default:
                ((b) obj).restore(context, parcelFileDescriptor, new r6.c(6, this));
                break;
        }
    }
}
