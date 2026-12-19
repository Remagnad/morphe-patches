package w9;

import android.graphics.Bitmap;
import android.util.Log;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class e extends androidx.collection.e {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ f f24945f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar) {
        super(31457280);
        this.f24945f = fVar;
    }

    @Override // androidx.collection.e
    public final void a(boolean z2, Object obj, Object obj2, Object obj3) {
        String str = (String) obj;
        k.m(str, "key");
        k.m((Bitmap) obj2, "oldValue");
        Log.d(this.f24945f.f24946a, "MEMCHECK entryRemoved : key = " + str + ", evicted = " + z2);
    }

    @Override // androidx.collection.e
    public final int e(Object obj, Object obj2) {
        Bitmap bitmap = (Bitmap) obj2;
        k.m((String) obj, "key");
        k.m(bitmap, "value");
        return bitmap.getByteCount();
    }
}
