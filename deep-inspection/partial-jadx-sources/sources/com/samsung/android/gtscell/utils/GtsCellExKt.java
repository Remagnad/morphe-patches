package com.samsung.android.gtscell.utils;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.ThumbnailUtils;
import android.util.Base64;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.util.Arrays;
import kotlin.jvm.internal.k;
import tm.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsCellExKt {

    /* JADX INFO: renamed from: com.samsung.android.gtscell.utils.GtsCellExKt$toBase64String$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        @Override // um.c
        public final byte[] invoke(Bitmap bitmap) {
            gi.k.n(bitmap, "$this$toByteArray");
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            bitmap.compress(Bitmap.CompressFormat.WEBP, 90, byteArrayOutputStream);
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            gi.k.i(byteArray, "stream.toByteArray()");
            return byteArray;
        }
    }

    public static final String toBase64String(Bitmap bitmap, int i6) {
        byte[] bArrInvoke;
        gi.k.n(bitmap, "$this$toBase64String");
        AnonymousClass1 anonymousClass1 = AnonymousClass1.INSTANCE;
        if (bitmap.getWidth() > i6) {
            Bitmap bitmapExtractThumbnail = ThumbnailUtils.extractThumbnail(bitmap, i6, a.m0(i6 / (bitmap.getWidth() / bitmap.getHeight())));
            gi.k.i(bitmapExtractThumbnail, "thumbnail");
            bArrInvoke = anonymousClass1.invoke(bitmapExtractThumbnail);
            bitmapExtractThumbnail.recycle();
        } else {
            bArrInvoke = anonymousClass1.invoke(bitmap);
        }
        String strEncodeToString = Base64.encodeToString(bArrInvoke, 0);
        gi.k.i(strEncodeToString, "Base64.encodeToString(bytes, Base64.DEFAULT)");
        return strEncodeToString;
    }

    public static final Bitmap toBitmap(File file) {
        gi.k.n(file, "$this$toBitmap");
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            long length = file.length();
            if (length > 2147483647L) {
                throw new OutOfMemoryError("File " + file + " is too big (" + length + " bytes) to fit in memory.");
            }
            int i6 = (int) length;
            byte[] bArrCopyOf = new byte[i6];
            int i10 = i6;
            int i11 = 0;
            while (i10 > 0) {
                int i12 = fileInputStream.read(bArrCopyOf, i11, i10);
                if (i12 < 0) {
                    break;
                }
                i10 -= i12;
                i11 += i12;
            }
            if (i10 > 0) {
                bArrCopyOf = Arrays.copyOf(bArrCopyOf, i11);
                gi.k.l(bArrCopyOf, "copyOf(this, newSize)");
            } else {
                int i13 = fileInputStream.read();
                if (i13 != -1) {
                    sm.a aVar = new sm.a();
                    aVar.write(i13);
                    a.p(fileInputStream, aVar);
                    int size = aVar.size() + i6;
                    if (size < 0) {
                        throw new OutOfMemoryError("File " + file + " is too big to fit in memory.");
                    }
                    byte[] bArrN = aVar.N();
                    bArrCopyOf = Arrays.copyOf(bArrCopyOf, size);
                    gi.k.l(bArrCopyOf, "copyOf(this, newSize)");
                    System.arraycopy(bArrN, 0, bArrCopyOf, i6, aVar.size() - 0);
                }
            }
            k9.c.l(fileInputStream, null);
            try {
                return BitmapFactory.decodeByteArray(bArrCopyOf, 0, bArrCopyOf.length);
            } catch (Exception unused) {
                return null;
            }
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                k9.c.l(fileInputStream, th2);
                throw th3;
            }
        }
    }

    public static final Bitmap toBitmap(String str) {
        gi.k.n(str, "$this$toBitmap");
        byte[] bArrDecode = Base64.decode(str, 0);
        try {
            return BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
        } catch (Exception unused) {
            return null;
        }
    }
}
