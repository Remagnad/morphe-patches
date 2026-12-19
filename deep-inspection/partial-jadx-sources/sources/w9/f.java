package w9;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import com.samsung.android.graphics.spr.SemPathRenderingDrawable;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f24946a = "ImageLruCache";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f24947b = new e(this);

    @Inject
    public f() {
    }

    public static String a(Context context, String str) {
        return context.getResources().getConfiguration().uiMode + "_" + str;
    }

    public static String b(Uri uri, String str) {
        k.m(uri, "uri");
        return uri + " mimeType=" + str;
    }

    public final void c(Context context, String str, Drawable drawable) {
        Bitmap bitmap;
        int intrinsicHeight;
        int width;
        int density;
        int i6;
        Bitmap bitmapCreateBitmap;
        if (str != null) {
            String strA = a(context, str);
            if (drawable != null) {
                if (drawable instanceof BitmapDrawable) {
                    bitmap = ((BitmapDrawable) drawable).getBitmap();
                } else {
                    bitmap = drawable instanceof SemPathRenderingDrawable ? ((SemPathRenderingDrawable) drawable).getBitmap() : null;
                }
                if (bitmap != null) {
                    width = bitmap.getWidth();
                    intrinsicHeight = bitmap.getHeight();
                    density = bitmap.getDensity();
                } else {
                    int intrinsicWidth = drawable.getIntrinsicWidth() > 0 ? drawable.getIntrinsicWidth() : 1;
                    intrinsicHeight = drawable.getIntrinsicHeight() > 0 ? drawable.getIntrinsicHeight() : 1;
                    width = intrinsicWidth;
                    density = -1;
                }
                int i10 = 256;
                if (width > 256 || intrinsicHeight > 256) {
                    float f10 = 256;
                    if (width < intrinsicHeight) {
                        i10 = (int) ((width / intrinsicHeight) * f10);
                        i6 = 256;
                    } else {
                        i6 = (int) ((intrinsicHeight / width) * f10);
                    }
                    bitmapCreateBitmap = Bitmap.createBitmap(i10, i6, Bitmap.Config.ARGB_8888);
                    k.l(bitmapCreateBitmap, "createBitmap(newWidth, n… Bitmap.Config.ARGB_8888)");
                } else {
                    bitmapCreateBitmap = Bitmap.createBitmap(width, intrinsicHeight, Bitmap.Config.ARGB_8888);
                    k.l(bitmapCreateBitmap, "createBitmap(width, heig… Bitmap.Config.ARGB_8888)");
                }
                if (density > 0) {
                    bitmapCreateBitmap.setDensity(density);
                }
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                drawable.draw(canvas);
            }
        }
    }
}
