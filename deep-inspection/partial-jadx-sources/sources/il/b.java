package il;

import android.content.Context;
import android.os.ParcelFileDescriptor;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import j8.f1;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b implements ih.b, LogTag {
    public static final a Companion = new a();
    private static final int FILE_OUTPUT_STREAM_SIZE = 1024;
    private static boolean restoreCoverWithMain = true;
    public Context context;
    public ParcelFileDescriptor file;
    public ih.a listener;
    private final CoroutineScope scope = CoroutineScopeKt.CoroutineScope(Dispatchers.getIO());
    private final f1 storageHelper = new f1();

    public final Context getContext() {
        Context context = this.context;
        if (context != null) {
            return context;
        }
        gi.k.Z("context");
        throw null;
    }

    public final ParcelFileDescriptor getFile() {
        ParcelFileDescriptor parcelFileDescriptor = this.file;
        if (parcelFileDescriptor != null) {
            return parcelFileDescriptor;
        }
        gi.k.Z("file");
        throw null;
    }

    public final ih.a getListener() {
        ih.a aVar = this.listener;
        if (aVar != null) {
            return aVar;
        }
        gi.k.Z("listener");
        throw null;
    }

    public final CoroutineScope getScope() {
        return this.scope;
    }

    public final f1 getStorageHelper() {
        return this.storageHelper;
    }

    public final boolean makeRestoreZipFile(String str) {
        gi.k.m(str, "path");
        File file = new File(str);
        LogTagBuildersKt.info(this, "file.statSize-" + getFile().getStatSize() + ", target.absolutePath-" + file.getAbsolutePath());
        try {
            FileInputStream fileInputStream = new FileInputStream(getFile().getFileDescriptor());
            try {
                LogTagBuildersKt.info(this, "make restore zip file");
                gi.k.d0(fileInputStream, getFile().getStatSize(), file.getAbsolutePath(), new n0.f(20, getListener()));
                k9.c.l(fileInputStream, null);
                return true;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileInputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(this, "Error occurred during make unzip file - " + e3);
            getListener().d(false);
            return false;
        }
    }

    public final void setContext(Context context) {
        gi.k.m(context, "<set-?>");
        this.context = context;
    }

    public final void setFile(ParcelFileDescriptor parcelFileDescriptor) {
        gi.k.m(parcelFileDescriptor, "<set-?>");
        this.file = parcelFileDescriptor;
    }

    public final void setListener(ih.a aVar) {
        gi.k.m(aVar, "<set-?>");
        this.listener = aVar;
    }

    public final void unzip(String str, String str2) {
        gi.k.m(str, "zipFile");
        gi.k.m(str2, "unzipLocation");
        LogTagBuildersKt.info(this, "unzip start. zipFile-".concat(str));
        try {
            FileInputStream fileInputStream = new FileInputStream(str);
            try {
                ZipInputStream zipInputStream = new ZipInputStream(fileInputStream);
                try {
                    File file = new File(str2);
                    if (!file.isDirectory()) {
                        file.mkdirs();
                    }
                    while (true) {
                        ZipEntry nextEntry = zipInputStream.getNextEntry();
                        if (nextEntry == null) {
                            LogTagBuildersKt.info(this, "unzip end");
                            k9.c.l(zipInputStream, null);
                            k9.c.l(fileInputStream, null);
                            return;
                        }
                        LogTagBuildersKt.info(this, "unzipping - " + nextEntry.getName());
                        if (nextEntry.isDirectory()) {
                            File file2 = new File(str2 + "/" + nextEntry.getName());
                            if (!file2.isDirectory()) {
                                file2.mkdirs();
                            }
                        } else {
                            FileOutputStream fileOutputStream = new FileOutputStream(str2 + "/" + nextEntry.getName());
                            try {
                                byte[] bArr = new byte[1024];
                                while (true) {
                                    int i6 = zipInputStream.read(bArr);
                                    if (i6 == -1) {
                                        break;
                                    } else {
                                        fileOutputStream.write(bArr, 0, i6);
                                    }
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        k9.c.l(zipInputStream, th);
                                        throw th2;
                                    }
                                }
                                k9.c.l(fileOutputStream, null);
                                zipInputStream.closeEntry();
                            } catch (Throwable th3) {
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    k9.c.l(fileOutputStream, th3);
                                    throw th4;
                                }
                            }
                        }
                        try {
                            throw th;
                        } catch (Throwable th5) {
                            k9.c.l(fileInputStream, th);
                            throw th5;
                        }
                    }
                } catch (Throwable th6) {
                    throw th6;
                }
            } catch (Throwable th7) {
                throw th7;
            }
        } catch (Exception e3) {
            LogTagBuildersKt.warn(this, "Error occurred during unzip - " + e3);
        }
    }
}
