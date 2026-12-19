package u3;

import android.database.DataSetObservable;
import android.database.DataSetObserver;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import androidx.picker.widget.SeslDatePicker;
import androidx.picker.widget.h0;
import androidx.picker.widget.j1;
import androidx.viewpager.widget.ViewPager;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final DataSetObservable f23491a = new DataSetObservable();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public DataSetObserver f23492b;

    public final void a(ViewGroup viewGroup, int i6, j1 j1Var) {
        h0 h0Var = (h0) this;
        PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
        h0Var.f2615d.getClass();
        ((ViewPager) viewGroup).removeView(j1Var);
        h0Var.f2614c.remove(i6);
    }

    public abstract int b();

    public final void c() {
        synchronized (this) {
            DataSetObserver dataSetObserver = this.f23492b;
            if (dataSetObserver != null) {
                dataSetObserver.onChanged();
            }
        }
        this.f23491a.notifyChanged();
    }
}
