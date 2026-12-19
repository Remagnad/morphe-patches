package pe;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTag;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f19988e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Task f19989h;

    public g(Context context, Task task) {
        this.f19988e = context;
        this.f19989h = task;
    }

    public final Context a() {
        return this.f19988e;
    }

    public final Task b() {
        return this.f19989h;
    }

    public abstract String c();

    public boolean d() {
        return true;
    }

    public boolean e() {
        return false;
    }

    public boolean f() {
        return true;
    }

    public abstract void g();
}
