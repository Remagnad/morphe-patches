package il;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.sec.android.app.launcher.bnr.SCloudBnrMain;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements j8.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ SCloudBnrMain f14572a;

    public g(SCloudBnrMain sCloudBnrMain) {
        this.f14572a = sCloudBnrMain;
    }

    @Override // j8.i
    public final void a(BnrUtils.BnrResult bnrResult, boolean z2) {
        gi.k.m(bnrResult, "result");
        String strL = android.support.v4.media.e.l("Backup complete - ", bnrResult.getResult());
        SCloudBnrMain sCloudBnrMain = this.f14572a;
        LogTagBuildersKt.info(sCloudBnrMain, strL);
        if (bnrResult.getResult() != 0) {
            sCloudBnrMain.getListener().d(false);
            return;
        }
        try {
            String str = sCloudBnrMain.getContext().getFilesDir().getPath() + "/BackupRestore/homescreen.exml";
            gi.k.l(str, "StringBuilder()\n        …REEN_BNR_EXML).toString()");
            FileOutputStream fileOutputStream = new FileOutputStream(sCloudBnrMain.getFile().getFileDescriptor());
            try {
                LogTagBuildersKt.info(sCloudBnrMain, "backup file write");
                long fileLength = bnrResult.getFileLength();
                n0.f fVar = new n0.f(22, sCloudBnrMain);
                File file = new File(str);
                if (!file.exists()) {
                    throw new IOException();
                }
                gi.k.c0(new FileInputStream(file), fileLength, fileOutputStream, fVar);
                k9.c.l(fileOutputStream, null);
                sCloudBnrMain.getListener().d(true);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileOutputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.warn(sCloudBnrMain, "Error occurred during backup write - " + e3);
            sCloudBnrMain.getListener().d(false);
        }
    }
}
