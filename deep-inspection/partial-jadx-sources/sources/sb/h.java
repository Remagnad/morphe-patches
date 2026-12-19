package sb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.util.TaskbarUtil;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends j {
    public final TaskbarUtil H;
    public final int I;
    public final mm.j J;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Context context, WindowBounds windowBounds, TaskbarUtil taskbarUtil) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        k.m(taskbarUtil, "taskbarUtil");
        this.H = taskbarUtil;
        this.I = windowBounds.getHeight() - taskbarUtil.getTaskbarHeight(this.f22374a);
        this.J = k.G(new r9.b(20, this));
    }

    @Override // sb.j, sb.f
    public final int b() {
        return this.I;
    }

    @Override // sb.f
    public final int i() {
        return ((Number) this.J.getValue()).intValue();
    }
}
