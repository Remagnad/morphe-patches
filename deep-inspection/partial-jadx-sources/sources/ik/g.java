package ik;

import android.content.Context;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final yj.b f14566a;

    public g(yj.b bVar) {
        this.f14566a = bVar;
    }

    @Override // ik.f
    public final Drawable getDrawable(Context context) {
        yj.b bVar = this.f14566a;
        return new BitmapDrawable(context.getResources(), hi.a.w(context, bVar.f26150h, bVar.f26153k, bVar.f26154l, bVar.f26152j));
    }

    @Override // ik.f
    public final String getUid() {
        return this.f14566a.a();
    }

    public final String toString() {
        return "PanelInfoLoaderIcon{" + this.f14566a.a();
    }
}
