package f3;

import android.content.Context;
import android.content.Intent;
import android.os.RemoteException;
import android.util.Log;
import java.util.concurrent.Executor;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f10290a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u f10291b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Executor f10292c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Context f10293d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f10294e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public s f10295f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public q f10296g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w f10297h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicBoolean f10298i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final android.support.v4.media.k f10299j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final v f10300k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final v f10301l;

    /* JADX WARN: Type inference failed for: r1v0, types: [f3.v] */
    /* JADX WARN: Type inference failed for: r1v1, types: [f3.v] */
    public x(Context context, String str, Intent intent, u uVar, Executor executor) {
        this.f10290a = str;
        this.f10291b = uVar;
        this.f10292c = executor;
        Context applicationContext = context.getApplicationContext();
        this.f10293d = applicationContext;
        this.f10297h = new w(this);
        final int i6 = 0;
        this.f10298i = new AtomicBoolean(false);
        final int i10 = 1;
        android.support.v4.media.k kVar = new android.support.v4.media.k(i10, this);
        this.f10299j = kVar;
        this.f10300k = new Runnable(this) { // from class: f3.v

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ x f10287h;

            {
                this.f10287h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i11 = i6;
                x xVar = this.f10287h;
                switch (i11) {
                    case 0:
                        gi.k.m(xVar, "this$0");
                        try {
                            q qVar = xVar.f10296g;
                            if (qVar != null) {
                                xVar.f10294e = qVar.E(xVar.f10297h, xVar.f10290a);
                                u uVar2 = xVar.f10291b;
                                s sVar = xVar.f10295f;
                                if (sVar != null) {
                                    uVar2.a(sVar);
                                    return;
                                } else {
                                    gi.k.Z("observer");
                                    throw null;
                                }
                            }
                            return;
                        } catch (RemoteException e3) {
                            Log.w("ROOM", "Cannot register multi-instance invalidation callback", e3);
                            return;
                        }
                    default:
                        gi.k.m(xVar, "this$0");
                        s sVar2 = xVar.f10295f;
                        if (sVar2 != null) {
                            xVar.f10291b.c(sVar2);
                            return;
                        } else {
                            gi.k.Z("observer");
                            throw null;
                        }
                }
            }
        };
        this.f10301l = new Runnable(this) { // from class: f3.v

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ x f10287h;

            {
                this.f10287h = this;
            }

            @Override // java.lang.Runnable
            public final void run() {
                int i11 = i10;
                x xVar = this.f10287h;
                switch (i11) {
                    case 0:
                        gi.k.m(xVar, "this$0");
                        try {
                            q qVar = xVar.f10296g;
                            if (qVar != null) {
                                xVar.f10294e = qVar.E(xVar.f10297h, xVar.f10290a);
                                u uVar2 = xVar.f10291b;
                                s sVar = xVar.f10295f;
                                if (sVar != null) {
                                    uVar2.a(sVar);
                                    return;
                                } else {
                                    gi.k.Z("observer");
                                    throw null;
                                }
                            }
                            return;
                        } catch (RemoteException e3) {
                            Log.w("ROOM", "Cannot register multi-instance invalidation callback", e3);
                            return;
                        }
                    default:
                        gi.k.m(xVar, "this$0");
                        s sVar2 = xVar.f10295f;
                        if (sVar2 != null) {
                            xVar.f10291b.c(sVar2);
                            return;
                        } else {
                            gi.k.Z("observer");
                            throw null;
                        }
                }
            }
        };
        Object[] array = uVar.f10275d.keySet().toArray(new String[0]);
        gi.k.k(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
        this.f10295f = new f(this, (String[]) array);
        applicationContext.bindService(intent, kVar, 1);
    }
}
