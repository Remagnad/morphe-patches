package f9;

import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Looper;
import android.os.RemoteException;
import android.util.Log;
import com.netflix.partner.INetflixPartner;
import com.netflix.partner.NetflixPartnerRecoResults;
import dagger.hilt.android.qualifiers.ApplicationContext;
import g9.o2;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.DelayKt;
import kotlinx.coroutines.channels.ProducerScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes.dex */
public final class l0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10616a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f10617b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f10618c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f10619d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public INetflixPartner f10620e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public g0 f10621f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f10622g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f10623h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public NetflixPartnerRecoResults f10624i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final long f10625j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f10626k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f10627l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f10628m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f10629n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10630o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f10631p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final Handler f10632q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final androidx.activity.b f10633r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public ProducerScope f10634s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final j0 f10635t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final i0 f10636u;

    @Inject
    public l0(@ApplicationContext Context context) {
        gi.k.m(context, "context");
        this.f10616a = context;
        this.f10617b = "NetflixManager";
        this.f10618c = "com.netflix.mediaclient";
        this.f10619d = "com.netflix.intent.action.BIND";
        this.f10623h = -1.0f;
        this.f10625j = 9000L;
        this.f10626k = 3000;
        this.f10627l = 500;
        this.f10628m = 1;
        this.f10629n = 2;
        this.f10630o = 3;
        this.f10631p = 3;
        this.f10632q = new Handler(Looper.getMainLooper());
        this.f10633r = new androidx.activity.b(19, this);
        this.f10635t = new j0(this);
        this.f10636u = new i0(this);
    }

    public final void a() {
        String str = this.f10617b;
        try {
            Log.d(str, "bindService");
            this.f10631p = 0;
            Context context = this.f10616a;
            Intent intent = new Intent().setAction(this.f10619d).setPackage(this.f10618c);
            gi.k.l(intent, "Intent()\n            .se….setPackage(PACKAGE_NAME)");
            context.bindService(intent, this.f10635t, 1);
        } catch (Exception e3) {
            Log.e(str, "Fail to bindService: " + e3);
        }
    }

    public final Flow b() {
        int i6 = this.f10631p;
        if (i6 != this.f10629n && i6 != 0) {
            return FlowKt.callbackFlow(new h0(this, null));
        }
        Log.d(this.f10617b, "Service is already in used - " + i6);
        return FlowKt.flowOf(Boolean.TRUE);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object c(String str, o2 o2Var, Continuation continuation) {
        k0 k0Var;
        long jCurrentTimeMillis;
        l0 l0Var;
        InterruptedException e3;
        RemoteException e10;
        long j10;
        if (continuation instanceof k0) {
            k0Var = (k0) continuation;
            int i6 = k0Var.f10604k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                k0Var.f10604k = i6 - Integer.MIN_VALUE;
            } else {
                k0Var = new k0(this, continuation);
            }
        } else {
            k0Var = new k0(this, continuation);
        }
        Object obj = k0Var.f10602i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = k0Var.f10604k;
        if (i10 == 0) {
            uh.a.l0(obj);
            Log.i(this.f10617b, "requestSearch start");
            this.f10622g = str;
            this.f10621f = o2Var;
            try {
                jCurrentTimeMillis = System.currentTimeMillis();
            } catch (RemoteException e11) {
                l0 l0Var2 = this;
                e10 = e11;
                l0Var = l0Var2;
                Log.e(l0Var.f10617b, "search error", e10);
                this = l0Var;
            } catch (InterruptedException e12) {
                l0 l0Var3 = this;
                e3 = e12;
                l0Var = l0Var3;
                Log.e(l0Var.f10617b, "search error", e3);
                this = l0Var;
            }
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j11 = k0Var.f10601h;
            l0Var = k0Var.f10600e;
            try {
                uh.a.l0(obj);
                this = l0Var;
                jCurrentTimeMillis = j11;
            } catch (RemoteException e13) {
                e10 = e13;
                Log.e(l0Var.f10617b, "search error", e10);
                this = l0Var;
            } catch (InterruptedException e14) {
                e3 = e14;
                Log.e(l0Var.f10617b, "search error", e3);
                this = l0Var;
            }
        }
        do {
            if ((this.f10620e != null && this.f10631p == this.f10629n) || System.currentTimeMillis() - jCurrentTimeMillis >= this.f10626k) {
                INetflixPartner iNetflixPartner = this.f10620e;
                if (iNetflixPartner != null) {
                    iNetflixPartner.search(this.f10622g, 12, this.f10636u);
                }
                Log.i(this.f10617b, "requestSearch end");
                return mm.n.f17980a;
            }
            j10 = this.f10627l;
            k0Var.f10600e = this;
            k0Var.f10601h = jCurrentTimeMillis;
            k0Var.f10604k = 1;
        } while (DelayKt.delay(j10, k0Var) != coroutine_suspended);
        return coroutine_suspended;
    }

    public final void d() {
        String str = this.f10617b;
        this.f10623h = -1.0f;
        try {
            Log.d(str, "unbindService");
            this.f10616a.unbindService(this.f10635t);
            this.f10631p = this.f10628m;
        } catch (Exception e3) {
            Log.d(str, "fail to unbindServices: " + e3);
        }
    }
}
