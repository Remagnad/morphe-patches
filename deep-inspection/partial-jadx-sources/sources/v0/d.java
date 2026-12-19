package v0;

import android.content.Context;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24168a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f24169b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Context f24170c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ c f24171d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24172e;

    public /* synthetic */ d(String str, Context context, c cVar, int i6, int i10) {
        this.f24168a = i10;
        this.f24169b = str;
        this.f24170c = context;
        this.f24171d = cVar;
        this.f24172e = i6;
    }

    public final f a() {
        int i6 = this.f24168a;
        Context context = this.f24170c;
        String str = this.f24169b;
        int i10 = this.f24172e;
        c cVar = this.f24171d;
        switch (i6) {
            case 0:
                return g.a(str, context, cVar, i10);
            default:
                try {
                    return g.a(str, context, cVar, i10);
                } catch (Throwable unused) {
                    return new f(-3);
                }
        }
    }

    @Override // java.util.concurrent.Callable
    public final /* bridge */ /* synthetic */ Object call() {
        switch (this.f24168a) {
            case 0:
                break;
            default:
                break;
        }
        return a();
    }
}
