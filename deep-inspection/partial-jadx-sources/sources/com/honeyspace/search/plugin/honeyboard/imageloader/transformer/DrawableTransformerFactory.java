package com.honeyspace.search.plugin.honeyboard.imageloader.transformer;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import android.webkit.MimeTypeMap;
import gi.k;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public final class DrawableTransformerFactory {

    public enum SCHEME_TYPE {
        UNKNOWN,
        CONTENT_IMAGE,
        CONTENT_VIDEO,
        CONTENT_APK,
        CONTENT_UNKNOWN,
        ANDROID_RESOURCE,
        HTTP,
        DATA
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[SCHEME_TYPE.values().length];
            try {
                iArr[SCHEME_TYPE.ANDROID_RESOURCE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[SCHEME_TYPE.CONTENT_APK.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[SCHEME_TYPE.HTTP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[SCHEME_TYPE.CONTENT_VIDEO.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x001e, code lost:
    
        if (r0.equals("https") == false) goto L60;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x0028, code lost:
    
        if (r0.equals("http") == false) goto L60;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x002e, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.HTTP;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0035, code lost:
    
        if (r0.equals("file") == false) goto L60;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x0038, code lost:
    
        if (r5 != null) goto L23;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:0x003a, code lost:
    
        r5 = getType(r3, r4);
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x003f, code lost:
    
        if (r5 == null) goto L29;
     */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0045, code lost:
    
        if (r5.length() != 0) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0048, code lost:
    
        r3 = false;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x004a, code lost:
    
        r3 = true;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:0x004b, code lost:
    
        if (r3 == false) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x004f, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.CONTENT_UNKNOWN;
     */
    /* JADX WARN: Code restructure failed: missing block: B:34:0x0056, code lost:
    
        if (dn.n.F0(r5, "image/") == false) goto L37;
     */
    /* JADX WARN: Code restructure failed: missing block: B:36:0x005a, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.CONTENT_IMAGE;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0061, code lost:
    
        if (dn.n.F0(r5, "video/") == false) goto L41;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:0x0065, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.CONTENT_VIDEO;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x006c, code lost:
    
        if (dn.n.h0(r5, "application/vnd.android.package-archive", false) != false) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x0074, code lost:
    
        if (r5.equals("application/apk") == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x0079, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.CONTENT_UNKNOWN;
     */
    /* JADX WARN: Code restructure failed: missing block: B:49:0x007c, code lost:
    
        return com.honeyspace.search.plugin.honeyboard.imageloader.transformer.DrawableTransformerFactory.SCHEME_TYPE.CONTENT_APK;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0015, code lost:
    
        if (r0.equals("content") != false) goto L21;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private final SCHEME_TYPE getSchemeType(Context context, Uri uri, String str) {
        String scheme = uri.getScheme();
        if (scheme != null) {
            switch (scheme.hashCode()) {
                case -368816979:
                    if (scheme.equals("android.resource")) {
                        return SCHEME_TYPE.ANDROID_RESOURCE;
                    }
                    break;
                case 3076010:
                    if (scheme.equals("data")) {
                        return SCHEME_TYPE.DATA;
                    }
                    break;
                case 3143036:
                    break;
                case 3213448:
                    break;
                case 99617003:
                    break;
                case 951530617:
                    break;
            }
        }
        return SCHEME_TYPE.UNKNOWN;
    }

    private final String getType(Context context, Uri uri) {
        String path = uri.getPath();
        if (path == null || !k.d("file", uri.getScheme())) {
            return context.getContentResolver().getType(uri);
        }
        String fileExtensionFromUrl = MimeTypeMap.getFileExtensionFromUrl(new File(path).getName());
        String mimeTypeFromExtension = MimeTypeMap.getSingleton().getMimeTypeFromExtension(fileExtensionFromUrl);
        return (TextUtils.isEmpty(mimeTypeFromExtension) && fileExtensionFromUrl.equals("apk")) ? "application/vnd.android.package-archive" : mimeTypeFromExtension;
    }

    public final DrawableTransformer get(Context context, Uri uri, String str) {
        k.m(context, "context");
        k.m(uri, "uri");
        int i6 = WhenMappings.$EnumSwitchMapping$0[getSchemeType(context, uri, str).ordinal()];
        if (i6 == 1) {
            return new AndroidResourcesTransformer();
        }
        if (i6 == 2) {
            return new ApkFileTransformer();
        }
        if (i6 != 3) {
            return i6 != 4 ? new ImageUriTransformer() : new VideoUriTransformer();
        }
        return new HttpTransformer();
    }
}
