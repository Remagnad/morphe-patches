package ce;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j f4553e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(j jVar) {
        super(0);
        this.f4553e = jVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        j jVar = this.f4553e;
        int iconSize = jVar.f4590j.getRecent().getValue().getIconSize();
        return new BitmapDrawable(jVar.f4587e.getResources(), Bitmap.createBitmap(iconSize, iconSize, Bitmap.Config.ARGB_8888));
    }
}
