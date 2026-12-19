package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.samsung.android.lib.episode.EternalContract;

/* JADX INFO: loaded from: classes2.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f26029a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final mm.j f26030b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f26031c;

    public g(Context context, CoverSyncHelper coverSyncHelper, int i6, boolean z2, TaskbarUtil taskbarUtil) {
        gi.k.m(context, "context");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        com.honeyspace.ui.common.parser.a.u(i6, EternalContract.EXTRA_DEVICE_TYPE);
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f26029a = context;
        this.f26030b = gi.k.G(new r9.b(26, this));
        this.f26031c = i6 == 2 ? z2 ? new h(context, a(), taskbarUtil) : new k(context, a()) : i6 == 3 ? (coverSyncHelper.isCoverMainSyncEnabled() && ContextExtensionKt.isMainDisplay(context)) ? new e(context, a()) : ContextExtensionKt.isMainDisplay(context) ? new d(context, a()) : new b(context, a()) : new j(context, a());
    }

    public final WindowBounds a() {
        return (WindowBounds) this.f26030b.getValue();
    }
}
