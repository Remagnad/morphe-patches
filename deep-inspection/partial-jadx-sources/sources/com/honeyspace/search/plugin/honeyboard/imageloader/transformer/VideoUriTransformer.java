package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.util.Log;
import gi.k;
import k9.c;

/* JADX INFO: loaded from: classes.dex */
public final class VideoUriTransformer extends BitmapTransformer {
    private final String TAG = "VideoUriTransformer";

    /* JADX WARN: Code duplicated, block: B:20:0x0054  */
    private final String getFilePathFromUri(Context context, Uri uri) {
        String string;
        try {
            if (k.d("file", uri.getScheme())) {
                return uri.getPath();
            }
        } catch (Exception unused) {
            Log.i(getTAG(), "fail to get file path: " + uri);
        }
        String str = null;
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
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        c.l(cursorQuery, th2);
                        throw th3;
                    }
                }
            } else {
                string = null;
            }
            try {
                c.l(cursorQuery, null);
                return string;
            } catch (Exception unused2) {
                str = string;
                Log.i(getTAG(), "fail to get file path: " + uri);
                return str;
            }
        } catch (Exception unused3) {
        }
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public String getTAG() {
        return this.TAG;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public Bitmap transformerBitmap(Context context, Uri uri, int i6, int i10, Rect rect) {
        k.m(context, "context");
        k.m(uri, "uri");
        String filePathFromUri = getFilePathFromUri(context, uri);
        if (filePathFromUri == null || filePathFromUri.length() == 0) {
            return null;
        }
        return ThumbnailUtils.createVideoThumbnail(filePathFromUri, 1);
    }
}
