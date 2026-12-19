package zk;

import android.view.MotionEvent;
import com.samsung.android.util.SemLog;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f26412a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f26413b = -1.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f26414c = -1.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f26415d = -1.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f26416e = -1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f26417f = 0.0f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f26418g = 0.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f26419h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f26420i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ g f26421j;

    public b(g gVar) {
        this.f26421j = gVar;
    }

    public final boolean a(float f10, float f11) {
        float f12 = this.f26420i == 1 ? this.f26414c : this.f26415d;
        StringBuilder sb2 = new StringBuilder("is RevolveThreshold  mDir=");
        sb2.append(this.f26420i);
        sb2.append(" Move Length : ");
        float f13 = f10 - f12;
        sb2.append(Math.abs(f13));
        sb2.append("    Threshold : ");
        sb2.append(f11);
        SemLog.i("Edge.CocktailBarGestureDetector", sb2.toString());
        return Math.abs(f13) >= f11;
    }

    public final void b(float f10, float f11) {
        int i6;
        float f12 = this.f26412a;
        if (f12 > f10) {
            int i10 = this.f26420i;
            if (i10 != 2 && this.f26415d - f10 > 5.0f) {
                if (i10 == 1) {
                    this.f26419h = true;
                }
                this.f26420i = 2;
            }
        } else if (f12 < f10 && (i6 = this.f26420i) != 1 && f10 - this.f26414c > 5.0f) {
            if (i6 == 2) {
                this.f26419h = true;
            }
            this.f26420i = 1;
        }
        this.f26412a = f10;
        if (this.f26414c > f10) {
            this.f26414c = f10;
        } else if (this.f26415d < f10) {
            this.f26415d = f10;
        }
        this.f26417f = Math.max(Math.abs((this.f26420i == 1 ? this.f26414c : this.f26415d) - f10), this.f26417f);
        this.f26418g = Math.max(this.f26418g, Math.abs(this.f26416e - f11));
        SemLog.e("Edge.CocktailBarGestureDetector", "_recordLongestGesture revolveAxis=" + f10 + ",mDir=" + this.f26420i + ",mChangedDirection=" + this.f26419h);
    }

    public final void c(float f10, float f11) {
        SemLog.i("Edge.CocktailBarGestureDetector", "_setInitStartPoint revolveAxis= " + f10 + ", scrollAxis=" + f11);
        this.f26419h = false;
        this.f26420i = -1;
        this.f26412a = f10;
        this.f26413b = f10;
        this.f26414c = f10;
        this.f26415d = f10;
        this.f26416e = f11;
        this.f26417f = 0.0f;
        this.f26418g = 0.0f;
    }

    public final String d(MotionEvent motionEvent) {
        return "Revolve Move Event ".concat(h() ? "To Main" : "To Sub");
    }

    public final float e() {
        return this.f26412a - this.f26413b;
    }

    public final float f(MotionEvent motionEvent) {
        int i6;
        if (motionEvent.getToolType(motionEvent.getActionIndex()) == 2) {
            i6 = h() ? g.f26426l : g.f26428n;
        } else {
            i6 = h() ? g.f26425k : g.f26427m;
        }
        return i6 * 3.0f;
    }

    public final float g() {
        return this.f26421j.f26429a;
    }

    public abstract boolean h();
}
