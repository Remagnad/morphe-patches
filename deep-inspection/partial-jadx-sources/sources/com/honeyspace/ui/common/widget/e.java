package com.honeyspace.ui.common.widget;

import android.content.ContentProvider;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.os.ParcelFileDescriptor;
import com.sec.android.app.launcher.homepreview.HomeImageProvider;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class e implements ContentProvider.PipeDataWriter {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6584a;

    public /* synthetic */ e(int i6) {
        this.f6584a = i6;
    }

    @Override // android.content.ContentProvider.PipeDataWriter
    public final void writeDataToPipe(ParcelFileDescriptor parcelFileDescriptor, Uri uri, String str, Bundle bundle, Object obj) {
        switch (this.f6584a) {
            case 0:
                WidgetSearchProvider.bitmapWriter$lambda$1(parcelFileDescriptor, uri, str, bundle, (Bitmap) obj);
                return;
            default:
                Bitmap bitmap = (Bitmap) obj;
                e eVar = HomeImageProvider.f8158h;
                ParcelFileDescriptor.AutoCloseOutputStream autoCloseOutputStream = new ParcelFileDescriptor.AutoCloseOutputStream(parcelFileDescriptor);
                if (bitmap != null) {
                    try {
                        bitmap.compress(Bitmap.CompressFormat.PNG, 100, autoCloseOutputStream);
                        break;
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            k9.c.l(autoCloseOutputStream, th2);
                            throw th3;
                        }
                    }
                }
                k9.c.l(autoCloseOutputStream, null);
                return;
        }
    }
}
