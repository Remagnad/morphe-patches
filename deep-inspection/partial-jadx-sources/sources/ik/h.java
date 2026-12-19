package ik;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapRegionDecoder;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import androidx.appcompat.widget.b3;
import com.honeyspace.common.constants.ParserConstants;
import f.o;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class h implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f14567a;

    public h(Uri uri) {
        this.f14567a = uri;
    }

    public static int a(BitmapFactory.Options options) {
        int i6 = options.outHeight;
        int i10 = options.outWidth;
        int i11 = 1;
        while (i10 >= 500 && i6 >= 500) {
            i10 /= 2;
            i6 /= 2;
            i11 *= 2;
        }
        return i11;
    }

    public static Bitmap b(Context context, String str) {
        PackageInfo packageArchiveInfo = context.getPackageManager().getPackageArchiveInfo(str, 1);
        if (packageArchiveInfo == null) {
            return null;
        }
        try {
            ApplicationInfo applicationInfo = packageArchiveInfo.applicationInfo;
            applicationInfo.sourceDir = str;
            applicationInfo.publicSourceDir = str;
            Drawable drawableLoadIcon = applicationInfo.icon != 0 ? applicationInfo.loadIcon(context.getPackageManager()) : null;
            if (drawableLoadIcon == null) {
                return null;
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(128, 128, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            drawableLoadIcon.setBounds(0, 0, 127, 127);
            drawableLoadIcon.draw(canvas);
            return bitmapCreateBitmap;
        } catch (Exception e3) {
            e3.printStackTrace();
            return null;
        } catch (OutOfMemoryError e10) {
            e10.printStackTrace();
            return null;
        }
    }

    public static Bitmap c(InputStream inputStream, BitmapFactory.Options options) {
        Rect rect;
        BitmapRegionDecoder bitmapRegionDecoderNewInstance;
        int i6 = options.outWidth;
        int i10 = options.outHeight;
        if (i10 > i6) {
            int iMin = Math.min(i6, 500);
            int i11 = i10 >> 1;
            rect = new Rect(0, i11 - iMin, iMin, i11 + iMin);
        } else {
            int iMin2 = Math.min(i10, 500);
            int i12 = i6 >> 1;
            rect = new Rect(i12 - iMin2, 0, i12 + iMin2, iMin2);
        }
        try {
            bitmapRegionDecoderNewInstance = BitmapRegionDecoder.newInstance(inputStream, false);
        } catch (IOException e3) {
            e3.printStackTrace();
            bitmapRegionDecoderNewInstance = null;
        }
        if (bitmapRegionDecoderNewInstance != null) {
            return bitmapRegionDecoderNewInstance.decodeRegion(rect, null);
        }
        return null;
    }

    public static int e(Context context, Uri uri) {
        int i6 = -1;
        try {
            if (uri.toString().startsWith("content://media/")) {
                Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{ParserConstants.ATTR_ORIENTATION}, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.getCount() == 1) {
                            cursorQuery.moveToFirst();
                            i6 = cursorQuery.getInt(0);
                        }
                    } catch (Throwable th2) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            }
        } catch (SQLiteException unused) {
        }
        return i6;
    }

    public static Bitmap f(Bitmap bitmap) {
        try {
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(bitmap, 500, 500, true);
            if (bitmapCreateScaledBitmap == null) {
                return bitmapCreateScaledBitmap;
            }
            bitmap.recycle();
            return bitmapCreateScaledBitmap;
        } catch (Exception unused) {
            return null;
        }
    }

    public static o g(Context context, Uri uri) throws FileNotFoundException {
        int identifier;
        String authority = uri.getAuthority();
        if (TextUtils.isEmpty(authority)) {
            throw new FileNotFoundException(b3.e("No authority: ", uri));
        }
        try {
            Resources resourcesForApplication = context.getPackageManager().getResourcesForApplication(authority);
            List<String> pathSegments = uri.getPathSegments();
            if (pathSegments == null) {
                throw new FileNotFoundException(b3.e("No path: ", uri));
            }
            int size = pathSegments.size();
            if (size == 1) {
                try {
                    identifier = Integer.parseInt(pathSegments.get(0));
                } catch (NumberFormatException unused) {
                    throw new FileNotFoundException(b3.e("Single path segment is not a resource ID: ", uri));
                }
            } else {
                if (size != 2) {
                    throw new FileNotFoundException(b3.e("More than two path segments: ", uri));
                }
                Log.e("Edge.UriLoaderIcon", "1 : " + pathSegments.get(1) + ", 2 : " + pathSegments.get(0) + ", authority : " + authority);
                identifier = resourcesForApplication.getIdentifier(pathSegments.get(1), pathSegments.get(0), authority);
            }
            if (identifier == 0) {
                throw new FileNotFoundException(b3.e("No resource found for: ", uri));
            }
            o oVar = new o((Object) null);
            oVar.f10082h = resourcesForApplication;
            oVar.f10081e = identifier;
            return oVar;
        } catch (PackageManager.NameNotFoundException unused2) {
            throw new FileNotFoundException(b3.e("No package found for authority: ", uri));
        }
    }

    public static boolean h(BitmapFactory.Options options) {
        int i6 = options.outWidth;
        int i10 = options.outHeight;
        return i10 / i6 > 5 || i6 / i10 > 5;
    }

    public static Bitmap i(Uri uri, Bitmap bitmap, int i6) {
        if (uri == null || i6 <= 0) {
            return bitmap;
        }
        Matrix matrix = new Matrix();
        matrix.postRotate(i6);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
        bitmap.recycle();
        return bitmapCreateBitmap;
    }

    public final String d(Context context, Uri uri) {
        Uri uri2 = this.f14567a;
        String[] strArr = {"_data"};
        try {
            if ("file".equals(uri.getScheme())) {
                return uri.getPath();
            }
        } catch (Exception unused) {
            Log.i("Edge.UriLoaderIcon", "fail to get file path: " + uri2);
        }
        String string = null;
        try {
            Cursor cursorQuery = context.getContentResolver().query(uri, strArr, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.getCount() > 0) {
                        int columnIndexOrThrow = cursorQuery.getColumnIndexOrThrow("_data");
                        cursorQuery.moveToFirst();
                        string = cursorQuery.getString(columnIndexOrThrow);
                    }
                } catch (Throwable th2) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th3) {
                        th2.addSuppressed(th3);
                    }
                    throw th2;
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        } catch (Exception unused2) {
            Log.i("Edge.UriLoaderIcon", "fail to get file path: " + uri2);
        }
        return string;
    }

    /* JADX WARN: Code duplicated, block: B:104:0x01ba  */
    /* JADX WARN: Code duplicated, block: B:108:0x01c5 A[Catch: Exception -> 0x01da, SecurityException -> 0x01e0, NullPointerException -> 0x01e6, FileNotFoundException -> 0x01ec, OutOfMemoryError -> 0x01f2, all -> 0x0209, TryCatch #19 {all -> 0x0209, blocks: (B:54:0x0122, B:55:0x012c, B:65:0x013d, B:67:0x014f, B:69:0x0155, B:131:0x0200, B:134:0x0205, B:74:0x0161, B:76:0x0167, B:80:0x017d, B:95:0x019a, B:97:0x01a2, B:106:0x01bd, B:108:0x01c5, B:111:0x01cf, B:113:0x01d5, B:110:0x01cb, B:159:0x022e, B:163:0x0248, B:167:0x0262, B:171:0x027c, B:126:0x01f8, B:98:0x01a7, B:100:0x01af, B:102:0x01b5, B:64:0x013a), top: B:196:0x0118 }] */
    /* JADX WARN: Code duplicated, block: B:110:0x01cb A[Catch: Exception -> 0x01da, SecurityException -> 0x01e0, NullPointerException -> 0x01e6, FileNotFoundException -> 0x01ec, OutOfMemoryError -> 0x01f2, all -> 0x0209, TryCatch #19 {all -> 0x0209, blocks: (B:54:0x0122, B:55:0x012c, B:65:0x013d, B:67:0x014f, B:69:0x0155, B:131:0x0200, B:134:0x0205, B:74:0x0161, B:76:0x0167, B:80:0x017d, B:95:0x019a, B:97:0x01a2, B:106:0x01bd, B:108:0x01c5, B:111:0x01cf, B:113:0x01d5, B:110:0x01cb, B:159:0x022e, B:163:0x0248, B:167:0x0262, B:171:0x027c, B:126:0x01f8, B:98:0x01a7, B:100:0x01af, B:102:0x01b5, B:64:0x013a), top: B:196:0x0118 }] */
    /* JADX WARN: Code duplicated, block: B:113:0x01d5 A[Catch: Exception -> 0x01da, SecurityException -> 0x01e0, NullPointerException -> 0x01e6, FileNotFoundException -> 0x01ec, OutOfMemoryError -> 0x01f2, all -> 0x0209, TRY_LEAVE, TryCatch #19 {all -> 0x0209, blocks: (B:54:0x0122, B:55:0x012c, B:65:0x013d, B:67:0x014f, B:69:0x0155, B:131:0x0200, B:134:0x0205, B:74:0x0161, B:76:0x0167, B:80:0x017d, B:95:0x019a, B:97:0x01a2, B:106:0x01bd, B:108:0x01c5, B:111:0x01cf, B:113:0x01d5, B:110:0x01cb, B:159:0x022e, B:163:0x0248, B:167:0x0262, B:171:0x027c, B:126:0x01f8, B:98:0x01a7, B:100:0x01af, B:102:0x01b5, B:64:0x013a), top: B:196:0x0118 }] */
    /* JADX WARN: Code duplicated, block: B:161:0x0245  */
    /* JADX WARN: Code duplicated, block: B:165:0x025f  */
    /* JADX WARN: Code duplicated, block: B:169:0x0279  */
    /* JADX WARN: Code duplicated, block: B:176:0x0299  */
    /* JADX WARN: Code duplicated, block: B:192:0x0200 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:197:0x02a5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:202:0x0219 A[EXC_TOP_SPLITTER, PHI: r2 r3
      0x0219: PHI (r2v9 java.io.InputStream) = 
      (r2v5 java.io.InputStream)
      (r2v6 java.io.InputStream)
      (r2v7 java.io.InputStream)
      (r2v8 java.io.InputStream)
      (r2v13 java.io.InputStream)
     binds: [B:172:0x0291, B:161:0x0245, B:165:0x025f, B:169:0x0279, B:143:0x0217] A[DONT_GENERATE, DONT_INLINE]
      0x0219: PHI (r3v9 ??) = (r3v5 ??), (r3v6 ??), (r3v7 ??), (r3v8 ??), (r3v38 ??) binds: [B:172:0x0291, B:161:0x0245, B:165:0x025f, B:169:0x0279, B:143:0x0217] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:207:0x01bd A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:216:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:22:0x005c  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v29, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r12v41, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r12v42, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r12v43 */
    /* JADX WARN: Type inference failed for: r12v44 */
    /* JADX WARN: Type inference failed for: r12v45, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r12v50 */
    /* JADX WARN: Type inference failed for: r12v51 */
    /* JADX WARN: Type inference failed for: r12v68 */
    /* JADX WARN: Type inference failed for: r12v69 */
    /* JADX WARN: Type inference failed for: r12v70 */
    /* JADX WARN: Type inference failed for: r12v71 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v12 */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v14 */
    /* JADX WARN: Type inference failed for: r3v15, types: [android.graphics.BitmapFactory$Options] */
    /* JADX WARN: Type inference failed for: r3v16 */
    /* JADX WARN: Type inference failed for: r3v17 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19, types: [android.graphics.Bitmap] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v23 */
    /* JADX WARN: Type inference failed for: r3v25 */
    /* JADX WARN: Type inference failed for: r3v27 */
    /* JADX WARN: Type inference failed for: r3v29 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v33 */
    /* JADX WARN: Type inference failed for: r3v34 */
    /* JADX WARN: Type inference failed for: r3v35 */
    /* JADX WARN: Type inference failed for: r3v36 */
    /* JADX WARN: Type inference failed for: r3v37 */
    /* JADX WARN: Type inference failed for: r3v38 */
    /* JADX WARN: Type inference failed for: r3v39 */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v40 */
    /* JADX WARN: Type inference failed for: r3v41 */
    /* JADX WARN: Type inference failed for: r3v42 */
    /* JADX WARN: Type inference failed for: r3v43 */
    /* JADX WARN: Type inference failed for: r3v44 */
    /* JADX WARN: Type inference failed for: r3v45 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r3v6 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    /* JADX WARN: Type inference failed for: r9v0 */
    /* JADX WARN: Type inference failed for: r9v1, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r9v2 */
    @Override // ik.f
    public final Drawable getDrawable(Context context) throws Throwable {
        int i6;
        InputStream inputStreamOpenInputStream;
        ?? options;
        ?? r10;
        ?? I;
        int iE;
        int height;
        Uri uri = this.f14567a;
        if (uri == null) {
            i6 = 1;
        } else if ("content".equals(uri.getScheme())) {
            i6 = 2;
        } else if ("file".equals(uri.getScheme())) {
            i6 = 3;
        } else if ("android.resource".equals(uri.getScheme())) {
            i6 = 4;
        } else if ("http".equals(uri.getScheme()) || "https".equals(uri.getScheme())) {
            i6 = 5;
        } else if ("data".equals(uri.getScheme())) {
            i6 = 6;
        } else {
            i6 = 1;
        }
        int iG = b3.g(i6);
        ?? r11 = 0;
        Drawable drawableCreateFromStream = null;
        if (iG != 1 && iG != 2) {
            if (iG == 3) {
                try {
                    o oVarG = g(context, uri);
                    return ((Resources) oVarG.f10082h).getDrawable(oVarG.f10081e);
                } catch (Resources.NotFoundException e3) {
                    e3.printStackTrace();
                    return null;
                } catch (FileNotFoundException e10) {
                    Log.e("Edge.UriLoaderIcon", "Cannot found file uri : " + uri, e10);
                    return null;
                } catch (Exception e11) {
                    Log.e("Edge.UriLoaderIcon", "Unable to open content: " + uri, e11);
                    return null;
                }
            }
            if (iG != 4) {
                if (iG != 5) {
                    return null;
                }
                try {
                    ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(Base64.decode(uri.toString().replaceFirst("data://", ""), 0));
                    drawableCreateFromStream = Drawable.createFromStream(byteArrayInputStream, "dataImage");
                    byteArrayInputStream.close();
                    return drawableCreateFromStream;
                } catch (IOException e12) {
                    Log.e("Edge.UriLoaderIcon", e12.getMessage());
                    return drawableCreateFromStream;
                }
            }
            try {
                URLConnection uRLConnectionOpenConnection = new URL(uri.toString()).openConnection();
                uRLConnectionOpenConnection.connect();
                BufferedInputStream bufferedInputStream = new BufferedInputStream(uRLConnectionOpenConnection.getInputStream());
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(bufferedInputStream);
                bufferedInputStream.close();
                if (bitmapDecodeStream != null) {
                    return new BitmapDrawable(context.getResources(), bitmapDecodeStream);
                }
                return null;
            } catch (IOException e13) {
                Log.e("Edge.UriLoaderIcon", e13.getMessage());
                return null;
            }
        }
        try {
            try {
                inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                if (inputStreamOpenInputStream != null) {
                    try {
                        try {
                            options = new BitmapFactory.Options();
                            ((BitmapFactory.Options) options).inJustDecodeBounds = true;
                            BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (IOException e14) {
                                e14.printStackTrace();
                            }
                            inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
                            ((BitmapFactory.Options) options).inSampleSize = a(options);
                            ((BitmapFactory.Options) options).inJustDecodeBounds = false;
                            try {
                                if (inputStreamOpenInputStream != null) {
                                    try {
                                        if (!h(options)) {
                                            options = BitmapFactory.decodeStream(inputStreamOpenInputStream, null, options);
                                            if (options == 0) {
                                                try {
                                                    try {
                                                        String strD = d(context, uri);
                                                        String type = context.getContentResolver().getType(uri);
                                                        if (TextUtils.isEmpty(type) && strD != null && strD.endsWith(".apk")) {
                                                            type = "application/apk";
                                                        }
                                                        if (strD == null || type == null) {
                                                            I = options;
                                                        } else if (type.startsWith("video/")) {
                                                            I = ThumbnailUtils.createVideoThumbnail(strD, 1);
                                                        } else if (type.contains("application/vnd.android.package-archive") || type.equals("application/apk")) {
                                                            I = b(context, strD);
                                                        } else {
                                                            I = options;
                                                        }
                                                        if (I != 0) {
                                                            try {
                                                                if (I.getWidth() <= 1000) {
                                                                    height = I.getHeight();
                                                                    I = I;
                                                                    if (height > 1000) {
                                                                        I = f(I);
                                                                    }
                                                                } else {
                                                                    I = f(I);
                                                                }
                                                                iE = e(context, uri);
                                                                if (iE >= 0) {
                                                                    I = i(uri, I, iE);
                                                                }
                                                            } catch (FileNotFoundException e15) {
                                                                options = I;
                                                                e = e15;
                                                                Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                                if (inputStreamOpenInputStream != null) {
                                                                    try {
                                                                        inputStreamOpenInputStream.close();
                                                                    } catch (IOException e16) {
                                                                        e16.printStackTrace();
                                                                    }
                                                                }
                                                                if (options != 0) {
                                                                    return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                                }
                                                                return null;
                                                            } catch (NullPointerException e17) {
                                                                options = I;
                                                                e = e17;
                                                                Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                                if (inputStreamOpenInputStream != null) {
                                                                    inputStreamOpenInputStream.close();
                                                                }
                                                                if (options != 0) {
                                                                    return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                                }
                                                                return null;
                                                            } catch (SecurityException e18) {
                                                                options = I;
                                                                e = e18;
                                                                Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                                if (inputStreamOpenInputStream != null) {
                                                                    inputStreamOpenInputStream.close();
                                                                }
                                                                if (options != 0) {
                                                                    return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                                }
                                                                return null;
                                                            } catch (Exception e19) {
                                                                options = I;
                                                                e = e19;
                                                                Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                                if (inputStreamOpenInputStream != null) {
                                                                    inputStreamOpenInputStream.close();
                                                                }
                                                                if (options != 0) {
                                                                    return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                                }
                                                                return null;
                                                            } catch (OutOfMemoryError e20) {
                                                                r10 = I;
                                                                e = e20;
                                                                e.printStackTrace();
                                                                options = r10;
                                                            }
                                                        }
                                                    } catch (OutOfMemoryError e21) {
                                                        e = e21;
                                                        r10 = options;
                                                        e.printStackTrace();
                                                        options = r10;
                                                        if (inputStreamOpenInputStream != null) {
                                                            try {
                                                                inputStreamOpenInputStream.close();
                                                            } catch (IOException e22) {
                                                                e22.printStackTrace();
                                                            }
                                                        }
                                                        if (inputStreamOpenInputStream != null) {
                                                            inputStreamOpenInputStream.close();
                                                        }
                                                        if (options != 0) {
                                                            return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                        }
                                                        return null;
                                                    }
                                                } catch (NullPointerException e23) {
                                                    e = e23;
                                                    options = options;
                                                    Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                    if (inputStreamOpenInputStream != null) {
                                                        inputStreamOpenInputStream.close();
                                                    }
                                                    if (options != 0) {
                                                        return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                    }
                                                    return null;
                                                } catch (SecurityException e24) {
                                                    e = e24;
                                                    options = options;
                                                    Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                    if (inputStreamOpenInputStream != null) {
                                                        inputStreamOpenInputStream.close();
                                                    }
                                                    if (options != 0) {
                                                        return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                    }
                                                    return null;
                                                } catch (Exception e25) {
                                                    e = e25;
                                                    options = options;
                                                    Log.i("Edge.UriLoaderIcon", "fail to get drawable: " + uri + ", " + e);
                                                    if (inputStreamOpenInputStream != null) {
                                                        inputStreamOpenInputStream.close();
                                                    }
                                                    if (options != 0) {
                                                        return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                                    }
                                                    return null;
                                                }
                                            } else {
                                                I = options;
                                                if (I != 0) {
                                                    if (I.getWidth() <= 1000) {
                                                        height = I.getHeight();
                                                        I = I;
                                                        if (height > 1000) {
                                                            I = f(I);
                                                        }
                                                    } else {
                                                        I = f(I);
                                                    }
                                                    iE = e(context, uri);
                                                    if (iE >= 0) {
                                                        I = i(uri, I, iE);
                                                    }
                                                }
                                            }
                                            if (options != 0) {
                                                return new BitmapDrawable(context.getResources(), (Bitmap) options);
                                            }
                                            return null;
                                        }
                                        I = c(inputStreamOpenInputStream, options);
                                    } catch (OutOfMemoryError e26) {
                                        e = e26;
                                        r10 = 0;
                                    }
                                } else {
                                    I = 0;
                                }
                                options = I;
                                if (inputStreamOpenInputStream != null) {
                                    inputStreamOpenInputStream.close();
                                }
                            } catch (FileNotFoundException e27) {
                                e = e27;
                                options = options;
                            }
                        } catch (FileNotFoundException e28) {
                            e = e28;
                            options = 0;
                        }
                    } catch (NullPointerException e29) {
                        e = e29;
                        options = 0;
                    } catch (SecurityException e30) {
                        e = e30;
                        options = 0;
                    } catch (Exception e31) {
                        e = e31;
                        options = 0;
                    }
                } else {
                    options = 0;
                }
                if (inputStreamOpenInputStream != null) {
                    inputStreamOpenInputStream.close();
                }
            } catch (Throwable th2) {
                th = th2;
                r11 = 3;
                if (r11 != 0) {
                    try {
                        r11.close();
                    } catch (IOException e32) {
                        e32.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (FileNotFoundException e33) {
            e = e33;
            inputStreamOpenInputStream = null;
            options = 0;
        } catch (NullPointerException e34) {
            e = e34;
            inputStreamOpenInputStream = null;
            options = 0;
        } catch (SecurityException e35) {
            e = e35;
            inputStreamOpenInputStream = null;
            options = 0;
        } catch (Exception e36) {
            e = e36;
            inputStreamOpenInputStream = null;
            options = 0;
        } catch (Throwable th3) {
            th = th3;
            if (r11 != 0) {
                r11.close();
            }
            throw th;
        }
        if (options != 0) {
            return new BitmapDrawable(context.getResources(), (Bitmap) options);
        }
        return null;
    }

    @Override // ik.f
    public final String getUid() {
        StringBuilder sb2 = new StringBuilder();
        Uri uri = this.f14567a;
        return com.honeyspace.ui.common.parser.a.m(sb2, uri != null ? uri.toString() : null, null);
    }

    public final String toString() {
        return "UriLoaderIcon{uri=" + this.f14567a + '}';
    }
}
