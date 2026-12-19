package f;

import android.content.Context;
import android.content.IntentFilter;
import android.location.Location;
import android.os.PowerManager;
import android.util.Log;
import java.util.Calendar;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends i0 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ int f9971d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ l0 f9972e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Object f9973f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(l0 l0Var, fe.g gVar) {
        super(l0Var);
        this.f9972e = l0Var;
        this.f9973f = gVar;
    }

    @Override // f.i0
    public final IntentFilter c() {
        switch (this.f9971d) {
            case 0:
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction("android.os.action.POWER_SAVE_MODE_CHANGED");
                return intentFilter;
            default:
                IntentFilter intentFilter2 = new IntentFilter();
                intentFilter2.addAction("android.intent.action.TIME_SET");
                intentFilter2.addAction("android.intent.action.TIMEZONE_CHANGED");
                intentFilter2.addAction("android.intent.action.TIME_TICK");
                return intentFilter2;
        }
    }

    @Override // f.i0
    public final int f() {
        boolean z2;
        long j10;
        long j11;
        int i6 = this.f9971d;
        Object obj = this.f9973f;
        switch (i6) {
            case 0:
                return ((PowerManager) obj).isPowerSaveMode() ? 2 : 1;
            default:
                fe.g gVar = (fe.g) obj;
                z0 z0Var = (z0) gVar.f11187j;
                if (z0Var != null && z0Var.f10138b > System.currentTimeMillis()) {
                    z2 = z0Var.f10137a;
                } else {
                    Location locationC = zn.a.i((Context) gVar.f11185h, "android.permission.ACCESS_COARSE_LOCATION") == 0 ? gVar.c("network") : null;
                    Location locationC2 = zn.a.i((Context) gVar.f11185h, "android.permission.ACCESS_FINE_LOCATION") == 0 ? gVar.c("gps") : null;
                    if (locationC2 == null || locationC == null ? locationC2 != null : locationC2.getTime() > locationC.getTime()) {
                        locationC = locationC2;
                    }
                    if (locationC != null) {
                        z0 z0Var2 = (z0) gVar.f11187j;
                        long jCurrentTimeMillis = System.currentTimeMillis();
                        if (y0.f10132d == null) {
                            y0.f10132d = new y0();
                        }
                        y0 y0Var = y0.f10132d;
                        y0Var.a(locationC.getLatitude(), locationC.getLongitude(), jCurrentTimeMillis - 86400000);
                        y0Var.a(locationC.getLatitude(), locationC.getLongitude(), jCurrentTimeMillis);
                        boolean z3 = y0Var.f10135c == 1;
                        long j12 = y0Var.f10134b;
                        long j13 = y0Var.f10133a;
                        y0Var.a(locationC.getLatitude(), locationC.getLongitude(), jCurrentTimeMillis + 86400000);
                        long j14 = y0Var.f10134b;
                        if (j12 == -1 || j13 == -1) {
                            j10 = jCurrentTimeMillis + 43200000;
                        } else {
                            if (jCurrentTimeMillis > j13) {
                                j11 = j14 + 0;
                            } else {
                                j11 = jCurrentTimeMillis > j12 ? j13 + 0 : j12 + 0;
                            }
                            j10 = j11 + 60000;
                        }
                        z0Var2.f10137a = z3;
                        z0Var2.f10138b = j10;
                        z2 = z0Var.f10137a;
                    } else {
                        Log.i("TwilightManager", "Could not get last known location. This is probably because the app does not have any location permissions. Falling back to hardcoded sunrise/sunset values.");
                        int i10 = Calendar.getInstance().get(11);
                        z2 = i10 < 6 || i10 >= 22;
                    }
                }
                return z2 ? 2 : 1;
        }
    }

    @Override // f.i0
    public final void i() {
        int i6 = this.f9971d;
        l0 l0Var = this.f9972e;
        switch (i6) {
            case 0:
                l0Var.r(true, true);
                break;
            default:
                l0Var.r(true, true);
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(l0 l0Var, Context context) {
        super(l0Var);
        this.f9972e = l0Var;
        this.f9973f = (PowerManager) context.getApplicationContext().getSystemService("power");
    }
}
