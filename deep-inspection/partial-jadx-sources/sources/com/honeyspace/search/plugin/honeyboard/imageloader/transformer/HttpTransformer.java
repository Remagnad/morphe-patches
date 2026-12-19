package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Rect;
import android.net.Uri;
import android.util.Log;
import gi.k;
import java.io.BufferedInputStream;
import java.io.IOException;
import java.net.URL;
import java.net.URLConnection;
import k9.c;

/* JADX INFO: loaded from: classes.dex */
public final class HttpTransformer extends BitmapTransformer {
    private final String TAG = "HttpTransformer";

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public String getTAG() {
        return this.TAG;
    }

    @Override // com.honeyspace.search.plugin.honeyboard.imageloader.transformer.BitmapTransformer
    public Bitmap transformerBitmap(Context context, Uri uri, int i6, int i10, Rect rect) {
        k.m(context, "context");
        k.m(uri, "uri");
        try {
            URLConnection uRLConnectionOpenConnection = new URL(uri.toString()).openConnection();
            uRLConnectionOpenConnection.connect();
            BufferedInputStream bufferedInputStream = new BufferedInputStream(uRLConnectionOpenConnection.getInputStream());
            try {
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(bufferedInputStream);
                c.l(bufferedInputStream, null);
                return bitmapDecodeStream;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(bufferedInputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException e3) {
            Log.i(getTAG(), "IOException : " + e3);
            return null;
        }
    }
}
