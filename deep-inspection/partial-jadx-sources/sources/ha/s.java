package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends d0 {
    public final TaskbarUtil X;
    public final float Y;
    public final float Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final int f13006a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final mm.j f13007b0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point, TaskbarUtil taskbarUtil) {
        super(context, i6, i10, windowBounds, j4Var, point);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.X = taskbarUtil;
        this.Y = -(J(R.fraction.apps_page_indicator_transition_y_bottom_padding_ratio_tablet, i10) + G());
        this.Z = J(R.fraction.screen_grid_page_indicator_transition_y_ratio_tablet, i10);
        this.f13006a0 = (G() + J(R.fraction.apps_page_bottom_padding_height_ratio_tablet, i10)) - windowBounds.getInsets().bottom;
        this.f13007b0 = gi.k.G(new r9.b(5, this));
    }

    @Override // ha.n
    public final int G() {
        return this.X.getTaskbarHeight(this.f12956a);
    }

    @Override // ha.d0, ha.n
    public final float a() {
        return this.Y;
    }

    @Override // ha.n
    public final int e() {
        int i6 = (this.f12958c + 0) - this.f13006a0;
        WindowBounds windowBounds = this.f12959d;
        return (G() + (((i6 - windowBounds.getInsets().top) - this.f12969n) - this.f12970o)) - windowBounds.getInsets().bottom;
    }

    @Override // ha.d0, ha.n
    public final int h() {
        return this.f13006a0;
    }

    @Override // ha.n
    public final int p() {
        WindowBounds windowBounds = this.f12959d;
        return (G() + ((this.f12958c - windowBounds.getInsets().top) - q(k()))) - windowBounds.getInsets().bottom;
    }

    @Override // ha.d0, ha.n
    public final float r() {
        return this.Z;
    }

    @Override // ha.n
    public final float t() {
        return ((Number) this.f13007b0.getValue()).floatValue();
    }
}
