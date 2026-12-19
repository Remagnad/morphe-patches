package di;

import android.content.Context;
import android.net.Uri;
import android.provider.DocumentsContract;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.transition.data.AppTransitionParams;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements LogTag {
    /* JADX WARN: Multi-variable type inference failed */
    public final int a(Context context, Uri uri, File file) {
        IOException e3;
        boolean zB;
        FileNotFoundException e10;
        int i6;
        gi.k.m(uri, "dstUri");
        if (file.isDirectory()) {
            String name = file.getName();
            gi.k.l(name, "srcFile.name");
            Uri uriE = e(context, uri, name, "vnd.android.document/directory");
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                return 0;
            }
            int iA = 0;
            for (File file2 : fileArrListFiles) {
                gi.k.l(file2, "subFiles");
                gi.k.j(uriE);
                iA += a(context, uriE, file2);
            }
            return iA;
        }
        String name2 = file.getName();
        gi.k.l(name2, "srcFile.name");
        Uri uriE2 = e(context, uri, name2, "");
        if (uriE2 == null) {
            return 0;
        }
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(context.getContentResolver().openOutputStream(uriE2));
            try {
                zB = b(file, bufferedOutputStream);
                try {
                    k9.c.l(bufferedOutputStream, null);
                    i6 = zB;
                } catch (FileNotFoundException e11) {
                    e10 = e11;
                    LogTagBuildersKt.warn(this, "copyFileToFileUri src[" + file + "], dst[" + uriE2 + "], err : " + e10);
                    i6 = zB;
                } catch (IOException e12) {
                    e3 = e12;
                    String message = e3.getMessage();
                    gi.k.j(message);
                    LogTagBuildersKt.warn(this, message);
                    i6 = zB;
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(bufferedOutputStream, th2);
                    throw th3;
                }
            }
        } catch (FileNotFoundException e13) {
            e10 = e13;
            zB = false;
        } catch (IOException e14) {
            e3 = e14;
            zB = false;
        }
        return 0 + i6;
    }

    public final boolean b(File file, BufferedOutputStream bufferedOutputStream) {
        boolean zC = false;
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                try {
                    zC = c(bufferedInputStream, bufferedOutputStream);
                    k9.c.l(bufferedOutputStream, null);
                    k9.c.l(bufferedInputStream, null);
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(bufferedOutputStream, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    k9.c.l(bufferedInputStream, th4);
                    throw th5;
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(this, "cpFileBufferedIO : " + file.getName() + ", err : " + e3);
        }
        LogTagBuildersKt.info(this, "cpFileBufferedIO result: " + zC + ", srcFile : " + file.getAbsolutePath() + " " + file.length());
        return zC;
    }

    public final boolean c(BufferedInputStream bufferedInputStream, BufferedOutputStream bufferedOutputStream) {
        try {
            byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM];
            long j10 = 0;
            while (true) {
                long j11 = j10;
                do {
                    int i6 = bufferedInputStream.read(bArr);
                    if (i6 == -1) {
                        return true;
                    }
                    bufferedOutputStream.write(bArr, 0, i6);
                    j11 += (long) i6;
                } while (j11 - j10 < QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING);
                j10 = j11;
            }
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "cpStream : " + e3);
            return false;
        }
    }

    public final void d(String str) {
        gi.k.m(str, "path");
        File file = new File(str);
        if (file.exists() || file.mkdirs()) {
            return;
        }
        LogTagBuildersKt.warn(this, "Failed to make directory.");
    }

    public final Uri e(Context context, Uri uri, String str, String str2) {
        Uri uriCreateDocument;
        try {
            uriCreateDocument = DocumentsContract.createDocument(context.getContentResolver(), uri, str2, str);
        } catch (FileNotFoundException e3) {
            LogTagBuildersKt.warn(this, "createFile err : " + e3);
            uriCreateDocument = null;
        }
        LogTagBuildersKt.info(this, "createFile: " + str + ", Document Uri: " + uri + ", Creat directory Uri: " + uriCreateDocument);
        return uriCreateDocument;
    }

    public final String f(Context context, Uri uri) {
        String strG = "";
        try {
            InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
            try {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamOpenInputStream);
                try {
                    strG = g(bufferedInputStream);
                    k9.c.l(bufferedInputStream, null);
                    k9.c.l(inputStreamOpenInputStream, null);
                    LogTagBuildersKt.info(this, "getDataFromUri result : " + ((Object) strG) + " srcUri : " + uri);
                    return strG;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        k9.c.l(bufferedInputStream, th2);
                        throw th3;
                    }
                }
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    k9.c.l(inputStreamOpenInputStream, th4);
                    throw th5;
                }
            }
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "getDataFromUri : " + uri + ", err : " + e3);
        }
    }

    public final String g(BufferedInputStream bufferedInputStream) {
        StringBuilder sb2;
        Throwable th2;
        StringBuilder sb3 = null;
        try {
            InputStreamReader inputStreamReader = new InputStreamReader(bufferedInputStream, StandardCharsets.UTF_8);
            try {
                BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                try {
                    try {
                        char[] cArr = new char[ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION];
                        sb2 = null;
                        while (true) {
                            try {
                                int i6 = bufferedReader.read(cArr);
                                if (i6 <= 0) {
                                    break;
                                }
                                if (sb2 == null) {
                                    sb2 = new StringBuilder(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
                                }
                                sb2.append(cArr, 0, i6);
                            } catch (Throwable th3) {
                                th2 = th3;
                                try {
                                    throw th2;
                                } catch (Throwable th4) {
                                    k9.c.l(bufferedReader, th2);
                                    throw th4;
                                }
                            }
                        }
                        k9.c.l(bufferedReader, null);
                        try {
                            k9.c.l(inputStreamReader, null);
                        } catch (IOException e3) {
                            e = e3;
                            LogTagBuildersKt.warn(this, "getStreamData , Exception : %s" + e);
                        }
                        return sb2 == null ? "" : String.valueOf(sb2);
                    } catch (Throwable th5) {
                        sb2 = null;
                        th2 = th5;
                    }
                } catch (Throwable th6) {
                    th = th6;
                    sb3 = sb2;
                    try {
                        throw th;
                    } catch (Throwable th7) {
                        k9.c.l(inputStreamReader, th);
                        throw th7;
                    }
                }
            } catch (Throwable th8) {
                th = th8;
            }
        } catch (IOException e10) {
            e = e10;
            sb2 = sb3;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "AppsEdge.BnRDocStorageAccessHelper";
    }
}
