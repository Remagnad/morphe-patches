package x9;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.media.ExifInterface;
import android.net.Uri;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.ui.common.trace.TraceUtils;
import gi.k;
import java.io.InputStream;
import kotlin.jvm.internal.x;
import kotlin.jvm.internal.z;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements c, LogTag {
    public final int a(Context context, Uri uri) {
        int i6 = 0;
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                try {
                    int attributeInt = new ExifInterface(inputStreamOpenInputStream).getAttributeInt("Orientation", 1);
                    if (attributeInt == 3) {
                        i6 = GestureMotionDetector.DEGREE_180;
                    } else if (attributeInt == 6) {
                        i6 = 90;
                    } else if (attributeInt == 8) {
                        i6 = 270;
                    }
                    k9.c.l(inputStreamOpenInputStream, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(inputStreamOpenInputStream, th2);
                        throw th3;
                    }
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.debug(this, "getOrientation: " + e3.getMessage());
        }
        return i6;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "BitmapTransformer";
    }

    @Override // x9.c
    public final BitmapDrawable transformer(Context context, Uri uri) {
        int height;
        Rect rect;
        int i6;
        k.m(context, "context");
        k.m(uri, "uri");
        BitmapFactory.Options options = new BitmapFactory.Options();
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            if (inputStreamOpenInputStream != null) {
                try {
                    options.inJustDecodeBounds = true;
                    BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                    k9.c.l(inputStreamOpenInputStream, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(inputStreamOpenInputStream, th2);
                        throw th3;
                    }
                }
            }
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "sample size error: " + uri.getAuthority());
        }
        int i10 = options.outWidth;
        int i11 = options.outHeight;
        x xVar = new x();
        xVar.f16617e = i10;
        x xVar2 = new x();
        xVar2.f16617e = i11;
        z zVar = new z();
        int width = 1000;
        if (i10 > 0 && i11 > 0) {
            if (!(i11 / i10 > 8 || i10 / i11 > 8)) {
                rect = null;
            } else if (i11 > i10) {
                Integer numValueOf = Integer.valueOf(Math.min(i10, 1000));
                int i12 = i11 >> 1;
                rect = new Rect(0, i12 - numValueOf.intValue(), numValueOf.intValue(), numValueOf.intValue() + i12);
            } else {
                Integer numValueOf2 = Integer.valueOf(Math.min(i11, 1000));
                int i13 = i10 >> 1;
                rect = new Rect(i13 - numValueOf2.intValue(), 0, numValueOf2.intValue() + i13, numValueOf2.intValue());
            }
            zVar.f16619e = rect;
            if (i10 > 1000 || i11 > 1000) {
                int i14 = i10;
                int i15 = i11;
                i6 = 1;
                while (i14 >= 1000 && i15 >= 1000) {
                    i14 /= 2;
                    i15 /= 2;
                    i6 *= 2;
                }
            } else {
                i6 = 1;
            }
            xVar.f16617e = i10 / i6;
            xVar2.f16617e = i11 / i6;
        }
        Bitmap bitmap = (Bitmap) TraceUtils.INSTANCE.setTag("transformerBitmap", new a(this, context, uri, xVar, xVar2, zVar));
        if (bitmap == null) {
            return null;
        }
        if (bitmap.getWidth() > 1000 || bitmap.getHeight() > 1000) {
            if (bitmap.getWidth() > bitmap.getHeight()) {
                height = (bitmap.getHeight() * 1000) / bitmap.getWidth();
            } else {
                width = (bitmap.getWidth() * 1000) / bitmap.getHeight();
                height = 1000;
            }
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, width, height, true);
            if (bitmapCreateScaledBitmap != null && !k.d(bitmapCreateScaledBitmap, bitmap)) {
                bitmap.recycle();
            }
            bitmap = bitmapCreateScaledBitmap;
        }
        return new BitmapDrawable(context.getResources(), bitmap);
    }
}
