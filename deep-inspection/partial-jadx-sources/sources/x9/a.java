package x9;

import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.ImageDecoder;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.util.Log;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import kotlin.jvm.internal.k;
import kotlin.jvm.internal.x;
import kotlin.jvm.internal.z;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b f25247e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f25248h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Uri f25249i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ x f25250j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ x f25251k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ z f25252l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar, Context context, Uri uri, x xVar, x xVar2, z zVar) {
        super(0);
        this.f25247e = bVar;
        this.f25248h = context;
        this.f25249i = uri;
        this.f25250j = xVar;
        this.f25251k = xVar2;
        this.f25252l = zVar;
    }

    /* JADX WARN: Code duplicated, block: B:132:0x0203  */
    /* JADX WARN: Code duplicated, block: B:142:0x0222  */
    /* JADX WARN: Code duplicated, block: B:145:0x0227  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        String str;
        String string;
        String path;
        Bitmap bitmapDecodeStream;
        int i6;
        int iA;
        int i10 = this.f25250j.f16617e;
        int i11 = this.f25251k.f16617e;
        Rect rect = (Rect) this.f25252l.f16619e;
        d dVar = (d) this.f25247e;
        int i12 = dVar.f25253e;
        Context context = this.f25248h;
        Uri uri = this.f25249i;
        switch (i12) {
            case 0:
                gi.k.m(context, "context");
                gi.k.m(uri, "uri");
                try {
                    URLConnection uRLConnectionOpenConnection = new URL(uri.toString()).openConnection();
                    uRLConnectionOpenConnection.connect();
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(uRLConnectionOpenConnection.getInputStream());
                    try {
                        bitmapDecodeStream = BitmapFactory.decodeStream(bufferedInputStream);
                        k9.c.l(bufferedInputStream, null);
                        return bitmapDecodeStream;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(bufferedInputStream, th2);
                            throw th3;
                        }
                    }
                } catch (IOException e3) {
                    LogTagBuildersKt.info(dVar, "IOException : " + e3);
                    break;
                }
                break;
            case 1:
                gi.k.m(context, "context");
                gi.k.m(uri, "uri");
                BitmapFactory.Options options = new BitmapFactory.Options();
                try {
                    InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                    if (inputStreamOpenInputStream != null) {
                        try {
                            options.inJustDecodeBounds = true;
                            BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                            k9.c.l(inputStreamOpenInputStream, null);
                        } catch (Throwable th4) {
                            try {
                                throw th4;
                            } catch (Throwable th5) {
                                k9.c.l(inputStreamOpenInputStream, th4);
                                throw th5;
                            }
                        }
                    }
                } catch (Exception unused) {
                    Log.d("ImageUriTransformer", "transformerBitmap : decode error");
                }
                int i13 = options.outWidth;
                if (i13 > i10 || options.outHeight > i11) {
                    int i14 = options.outHeight;
                    if (i13 > i10 || i14 > i11) {
                        i6 = 1;
                        while (i13 >= i10 && i14 >= i11) {
                            i13 /= 2;
                            i14 /= 2;
                            i6 *= 2;
                        }
                    } else {
                        i6 = 1;
                    }
                    options.inSampleSize = i6;
                }
                try {
                    InputStream inputStreamOpenInputStream2 = context.getContentResolver().openInputStream(uri);
                    if (inputStreamOpenInputStream2 == null) {
                        try {
                            Drawable drawableDecodeDrawable = ImageDecoder.decodeDrawable(ImageDecoder.createSource(context.getContentResolver(), uri), new com.honeyspace.search.plugin.honeyboard.imageloader.transformer.a(rect, i10, i11, 1));
                            bitmapDecodeStream = drawableDecodeDrawable instanceof BitmapDrawable ? ((BitmapDrawable) drawableDecodeDrawable).getBitmap() : null;
                        } catch (Exception unused2) {
                            LogTagBuildersKt.debug(dVar, "getBitmapByDecoder: crop error");
                        }
                        if (bitmapDecodeStream == null) {
                            try {
                                InputStream inputStreamOpenInputStream3 = context.getContentResolver().openInputStream(uri);
                                if (inputStreamOpenInputStream3 != null) {
                                    try {
                                        Drawable drawableCreateFromStream = Drawable.createFromStream(inputStreamOpenInputStream3, uri.getLastPathSegment());
                                        if (drawableCreateFromStream instanceof BitmapDrawable) {
                                            bitmapDecodeStream = ((BitmapDrawable) drawableCreateFromStream).getBitmap();
                                            k9.c.l(inputStreamOpenInputStream3, null);
                                        } else {
                                            k9.c.l(inputStreamOpenInputStream3, null);
                                        }
                                    } catch (Throwable th6) {
                                        try {
                                            throw th6;
                                        } catch (Throwable th7) {
                                            k9.c.l(inputStreamOpenInputStream3, th6);
                                            throw th7;
                                        }
                                    }
                                    Log.d("ImageUriTransformer", "transformerBitmap: create error");
                                }
                            } catch (Exception unused3) {
                                Log.d("ImageUriTransformer", "transformerBitmap: create error");
                            }
                            str = null;
                            return str;
                        }
                        break;
                    } else {
                        try {
                            options.inJustDecodeBounds = false;
                            bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpenInputStream2, null, options);
                            if (bitmapDecodeStream != null && rect != null) {
                                int iWidth = rect.width();
                                int iHeight = rect.height();
                                int width = bitmapDecodeStream.getWidth();
                                int height = bitmapDecodeStream.getHeight();
                                if (height <= width) {
                                    iWidth = height > iHeight ? iHeight : height;
                                } else if (width <= iWidth) {
                                    iWidth = width;
                                }
                                int i15 = width >> 1;
                                int i16 = iWidth >> 1;
                                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmapDecodeStream, i15 - i16, (height >> 1) - i16, iWidth, iWidth);
                                if (!gi.k.d(bitmapDecodeStream, bitmapCreateBitmap)) {
                                    bitmapDecodeStream.recycle();
                                }
                                gi.k.l(bitmapCreateBitmap, "newBitmap");
                                bitmapDecodeStream = bitmapCreateBitmap;
                            }
                            if (bitmapDecodeStream != null && (iA = dVar.a(context, uri)) > 0) {
                                Matrix matrix = new Matrix();
                                matrix.postRotate(iA);
                                Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(bitmapDecodeStream, 0, 0, bitmapDecodeStream.getWidth(), bitmapDecodeStream.getHeight(), matrix, true);
                                gi.k.l(bitmapCreateBitmap2, "createBitmap(bitmap, 0, …map.height, matrix, true)");
                                if (!gi.k.d(bitmapCreateBitmap2, bitmapDecodeStream)) {
                                    bitmapDecodeStream.recycle();
                                }
                                bitmapDecodeStream = bitmapCreateBitmap2;
                            }
                            k9.c.l(inputStreamOpenInputStream2, null);
                            break;
                        } catch (Throwable th8) {
                            try {
                                throw th8;
                            } catch (Throwable th9) {
                                k9.c.l(inputStreamOpenInputStream2, th8);
                                throw th9;
                            }
                        }
                    }
                } catch (Exception unused4) {
                    Log.d("ImageUriTransformer", "transformerBitmap: transform error");
                }
                return bitmapDecodeStream;
            default:
                gi.k.m(context, "context");
                gi.k.m(uri, "uri");
                try {
                    if (gi.k.d("file", uri.getScheme())) {
                        path = uri.getPath();
                        str = null;
                    } else {
                        try {
                            str = null;
                            try {
                                Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{"_data"}, null, null, null);
                                if (cursorQuery != null) {
                                    try {
                                        if (cursorQuery.getCount() > 0) {
                                            int columnIndexOrThrow = cursorQuery.getColumnIndexOrThrow("_data");
                                            cursorQuery.moveToFirst();
                                            string = cursorQuery.getString(columnIndexOrThrow);
                                        } else {
                                            string = null;
                                        }
                                        break;
                                    } catch (Throwable th10) {
                                        try {
                                            throw th10;
                                        } catch (Throwable th11) {
                                            k9.c.l(cursorQuery, th10);
                                            throw th11;
                                        }
                                    }
                                } else {
                                    string = null;
                                }
                                try {
                                    k9.c.l(cursorQuery, null);
                                } catch (Exception unused5) {
                                    LogTagBuildersKt.info(dVar, "fail to get file path: " + uri);
                                }
                            } catch (Exception unused6) {
                                string = str;
                                LogTagBuildersKt.info(dVar, "fail to get file path: " + uri);
                                path = string;
                                if (!(path != null || path.length() == 0)) {
                                    return ThumbnailUtils.createVideoThumbnail(path, 1);
                                }
                                return str;
                            }
                        } catch (Exception unused7) {
                            str = null;
                        }
                        path = string;
                    }
                    break;
                } catch (Exception unused8) {
                    LogTagBuildersKt.info(dVar, "fail to get file path: " + uri);
                }
                if (!(path != null || path.length() == 0)) {
                    return ThumbnailUtils.createVideoThumbnail(path, 1);
                }
                return str;
        }
    }
}
