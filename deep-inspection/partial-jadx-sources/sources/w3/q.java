package w3;

import androidx.recyclerview.widget.RecyclerView;
import com.google.android.material.datepicker.MaterialCalendar;

/* JADX INFO: loaded from: classes.dex */
public final class q implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24663e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f24664h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f24665i;

    public q(MaterialCalendar materialCalendar, int i6) {
        this.f24665i = materialCalendar;
        this.f24664h = i6;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f24663e;
        int i10 = this.f24664h;
        Object obj = this.f24665i;
        switch (i6) {
            case 0:
                ((RecyclerView) obj).smoothScrollToPosition(i10);
                break;
            default:
                ((MaterialCalendar) obj).f5127n.smoothScrollToPosition(i10);
                break;
        }
    }

    public q(o oVar, int i6) {
        this.f24664h = i6;
        this.f24665i = oVar;
    }
}
