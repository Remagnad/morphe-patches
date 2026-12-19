package com.sec.android.app.launcher.homepreview;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.honeyspace.ui.common.widget.e;
import gi.k;
import java.io.File;
import java.io.FileNotFoundException;

/* JADX INFO: loaded from: classes2.dex */
public final class HomeImageProvider extends ContentProvider implements LogTag {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final e f8158h = new e(1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8159e = "HomeImageProvider";

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        k.m(uri, "uri");
        return 0;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8159e;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        k.m(uri, "uri");
        return WidgetSearchProvider.MIME_TYPE_PNG;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        k.m(uri, "uri");
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return true;
    }

    @Override // android.content.ContentProvider
    public final ParcelFileDescriptor openFile(Uri uri, String str) throws FileNotFoundException {
        k.m(uri, "uri");
        k.m(str, "mode");
        Context context = getContext();
        if (context == null) {
            throw new FileNotFoundException("illegal state");
        }
        String path = uri.getPath();
        LogTagBuildersKt.info(this, "openFile() " + path);
        File cacheDir = context.getCacheDir();
        if (cacheDir == null || !cacheDir.exists()) {
            throw new FileNotFoundException("Fail to get cache directory");
        }
        String absolutePath = cacheDir.getAbsolutePath();
        if (TextUtils.isEmpty(path) || k.d("/portrait", path)) {
            absolutePath = com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreview.png");
        } else if (k.d("/landscape", path)) {
            absolutePath = com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreviewLand.png");
        } else if (k.d("/front_portrait", path)) {
            absolutePath = com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreview_Sub.png");
        } else if (k.d("/front_landscape", path)) {
            absolutePath = com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreviewLand_Sub.png");
        }
        try {
            Bitmap bitmapDecodeFile = BitmapFactory.decodeFile(absolutePath);
            if (bitmapDecodeFile != null) {
                return openPipeHelper(uri, WidgetSearchProvider.MIME_TYPE_PNG, null, bitmapDecodeFile, f8158h);
            }
            return null;
        } catch (Exception e3) {
            e3.printStackTrace();
            throw new FileNotFoundException(e3.getMessage());
        }
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        k.m(uri, "p0");
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        k.m(uri, "p0");
        return 0;
    }
}
