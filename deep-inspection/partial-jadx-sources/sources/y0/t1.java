package y0;

import android.view.DisplayCutout;
import android.view.WindowInsets;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public abstract class t1 extends s1 {
    public t1(y1 y1Var, WindowInsets windowInsets) {
        super(y1Var, windowInsets);
    }

    @Override // y0.w1
    public y1 a() {
        return y1.f(null, this.f25885c.consumeDisplayCutout());
    }

    @Override // y0.w1
    public e e() {
        DisplayCutout displayCutout = this.f25885c.getDisplayCutout();
        if (displayCutout == null) {
            return null;
        }
        return new e(displayCutout);
    }

    @Override // y0.w1
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof t1)) {
            return false;
        }
        t1 t1Var = (t1) obj;
        if (Objects.equals(this.f25885c, t1Var.f25885c)) {
            t1Var.getClass();
            if (Objects.equals(null, null)) {
                return true;
            }
        }
        return false;
    }

    @Override // y0.w1
    public int hashCode() {
        return this.f25885c.hashCode();
    }
}
