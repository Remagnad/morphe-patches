package il;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SCloudBnrFront;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements j8.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrFront f14568a;

    public c(SCloudBnrFront sCloudBnrFront) {
        this.f14568a = sCloudBnrFront;
    }

    @Override // j8.i
    public final void a(BnrUtils.BnrResult bnrResult, boolean z2) {
        gi.k.m(bnrResult, "result");
        String strL = android.support.v4.media.e.l("Backup complete - ", bnrResult.getResult());
        SCloudBnrFront sCloudBnrFront = this.f14568a;
        LogTagBuildersKt.info(sCloudBnrFront, strL);
        if (bnrResult.getResult() != 0) {
            sCloudBnrFront.getListener().d(false);
            return;
        }
        try {
            String str = sCloudBnrFront.getContext().getFilesDir().getPath() + "/BackupRestore/homescreen_front.exml";
            gi.k.l(str, "StringBuilder()\n        …T_BACKUP_EXML).toString()");
            FileOutputStream fileOutputStream = new FileOutputStream(sCloudBnrFront.getFile().getFileDescriptor());
            try {
                LogTagBuildersKt.info(sCloudBnrFront, "backup file write");
                long fileLength = bnrResult.getFileLength();
                n0.f fVar = new n0.f(21, sCloudBnrFront);
                File file = new File(str);
                if (!file.exists()) {
                    throw new IOException();
                }
                gi.k.c0(new FileInputStream(file), fileLength, fileOutputStream, fVar);
                k9.c.l(fileOutputStream, null);
                sCloudBnrFront.getListener().d(true);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(sCloudBnrFront, "Error occurred during backup write - " + e3);
            sCloudBnrFront.getListener().d(false);
        }
    }
}
