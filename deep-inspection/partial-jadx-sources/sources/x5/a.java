package x5;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f25168b = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public j.a f25169a = null;

    public static j.a a(Context context) {
        j.a aVar;
        a aVar2 = f25168b;
        synchronized (aVar2) {
            if (aVar2.f25169a == null) {
                if (context.getApplicationContext() != null) {
                    context = context.getApplicationContext();
                }
                aVar2.f25169a = new j.a(context);
            }
            aVar = aVar2.f25169a;
        }
        return aVar;
    }
}
