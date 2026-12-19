package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.util.TaskbarUtil;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends k {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final TaskbarUtil f26032t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f26033u;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Context context, WindowBounds windowBounds, TaskbarUtil taskbarUtil) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f26032t = taskbarUtil;
        this.f26033u = gi.k.G(new i1.a(this, context, 17));
    }

    @Override // yb.f
    public final int a() {
        return ((Number) this.f26033u.getValue()).intValue();
    }
}
