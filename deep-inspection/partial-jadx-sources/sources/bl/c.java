package bl;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.icu.text.SimpleDateFormat;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import f.l;
import hk.y;
import i4.e;
import java.util.Date;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends FrameLayout {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static l f3893q;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f3894e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f3895h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3896i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f3897j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Context f3898k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public b f3899l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f3900m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3901n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f3902o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final r6.c f3903p;

    public c(Context context) {
        super(context);
        this.f3897j = false;
        this.f3903p = new r6.c(10, this);
        f3893q = new l(this);
        this.f3898k = context;
    }

    private void setHandlePosition(int i6) {
        Context context = this.f3898k;
        k9.c.I0(context, y.o(context, i6));
    }

    public final void a(int i6, int i10) {
        String str;
        int i11 = i6 < this.f3898k.getResources().getDisplayMetrics().widthPixels / 2 ? 0 : 1;
        if (this.f3900m != i11) {
            hk.d.a().c(this.f3898k.getContentResolver(), 2, "active_edge_area", i11);
        }
        Point lastPosition = getLastPosition();
        if (lastPosition != null) {
            int i12 = lastPosition.y;
            int i13 = (int) ((this.f3902o / 2.0f) + 0.5f);
            Context context = this.f3898k;
            int iF = (i12 + i13) - (y.f(context) + y.a(context));
            if (!this.f3895h.f3889l && iF != this.f3901n) {
                setHandlePosition(iF);
                k9.c.P0(this.f3898k);
            }
        } else {
            Log.e("Edge.HandlerDragView", "finish() point is null");
        }
        boolean z2 = this.f3900m != i11;
        if (this.f3895h != null) {
            if (System.currentTimeMillis() - this.f3894e >= 1000) {
                d dVar = this.f3895h;
                if (Math.abs(dVar.f3882e.y - dVar.f3885h.y) >= (y.c(dVar.f3878a) - dVar.f3886i) / 25) {
                    str = SALoggingId.Common.HANDLER_UP_AND_DOWN;
                } else if (z2) {
                    str = SALoggingId.Common.HANDLER_RIGHT_OR_LEFT;
                }
            } else {
                str = SALoggingId.Common.HANDLER_NOT_INTEND;
            }
            ComponentName componentNameK = hi.a.K(this.f3898k, 1);
            SALoggingUtils.sendEventLogWithoutSI(getContext(), SALoggingId.Common.EDGE_PANELS_HANDLE_LONG_PRESS_MOVE, SALoggingUtils.getCustomDimen(componentNameK == null ? "null" : componentNameK.getPackageName(), str));
        }
        Point point = this.f3895h.f3883f;
        Context context2 = this.f3898k;
        int i14 = point.x;
        int i15 = point.y;
        SharedPreferences.Editor editorQ = hi.a.Q(context2);
        StringBuilder sb2 = new StringBuilder("\n\nHandler move - ");
        sb2.append(new SimpleDateFormat("MM-dd HH:mm:ss.SSS").format(new Date()));
        sb2.append("\nstartX : ");
        sb2.append(i14);
        sb2.append(", startY : ");
        e.u(sb2, i15, "\nfinishX : ", i6, ", finishY : ");
        sb2.append(i10);
        sb2.append("\nActive area : ");
        sb2.append(k9.c.F(context2));
        sb2.append("\nHandler position : ");
        sb2.append(k9.c.L(context2));
        sb2.append(ParserConstants.NEW_LINE);
        editorQ.putString("handler_move", sb2.toString());
        editorQ.apply();
    }

    public final void b() {
        Log.i("Edge.HandlerDragView", "long press handle dismiss");
        if (!this.f3896i) {
            Log.i("Edge.HandlerDragView", "already dismissed");
            return;
        }
        d dVar = this.f3895h;
        if (dVar != null) {
            switch (dVar.f3904p) {
                case 0:
                    dVar.f3889l = true;
                    dVar.f3879b.setAlpha(0.0f);
                    dVar.f3892o.onDismiss();
                    break;
                default:
                    dVar.f3889l = true;
                    dVar.f3879b.setAlpha(0.0f);
                    dVar.f3892o.onDismiss();
                    break;
            }
        }
        this.f3896i = false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if ((keyCode == 3 || keyCode == 4) && keyEvent.getAction() == 1 && !keyEvent.isCanceled() && this.f3896i) {
            b();
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() != 2 || !this.f3896i) {
            return true;
        }
        int rawX = (int) motionEvent.getRawX();
        int rawY = (int) motionEvent.getRawY();
        d dVar = this.f3895h;
        if (dVar == null) {
            return true;
        }
        dVar.a(rawX, rawY);
        return true;
    }

    public Point getLastPosition() {
        d dVar = this.f3895h;
        if (dVar != null) {
            return dVar.f3885h;
        }
        return null;
    }

    public void setOnHandlerDragViewChanged(b bVar) {
        this.f3899l = bVar;
    }
}
