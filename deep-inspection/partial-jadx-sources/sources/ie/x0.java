package ie;

import android.content.Context;
import com.honeyspace.common.log.LogTag;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14517e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final v0 f14518h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f14519i;

    public x0(Context context, f fVar) {
        gi.k.m(context, "context");
        this.f14517e = context;
        this.f14518h = fVar;
        this.f14519i = "TaskDragController";
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14519i;
    }
}
