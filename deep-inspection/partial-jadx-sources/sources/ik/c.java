package ik;

import android.graphics.Bitmap;
import android.util.Log;
import java.lang.ref.SoftReference;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SoftReference {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ String f14562a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Bitmap bitmap, String str) {
        super(bitmap);
        this.f14562a = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.lang.ref.Reference
    public final void clear() {
        Bitmap bitmap = (Bitmap) get();
        if (bitmap != null && !bitmap.isRecycled()) {
            bitmap.recycle();
            Log.i("Edge.ImageLruCache", "MEMCHECK bitmap recycled : key = " + this.f14562a);
        }
        super.clear();
    }
}
