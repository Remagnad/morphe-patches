package com.sec.android.app.launcher.bnr;

import android.content.Context;
import android.os.ParcelFileDescriptor;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.sec.android.app.launcher.R;
import gi.k;
import il.c;
import il.e;
import j8.k0;
import java.io.File;
import mm.d;
import q8.g;

/* JADX INFO: loaded from: classes2.dex */
public final class SCloudBnrFront extends il.b {
    private final String tag = "SCloudBnrFront";
    private final d honeySpaceComponentManager$delegate = k.G(new com.sec.android.app.launcher.bnr.a(this));
    private final c backupListener = new c(this);
    private final e restoreListener = new e(this);

    public interface a {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final g getHoneySpaceComponentManager() {
        return (g) this.honeySpaceComponentManager$delegate.getValue();
    }

    @Override // ih.b
    public void backup(Context context, ParcelFileDescriptor parcelFileDescriptor, ih.a aVar) {
        k.m(context, "context");
        k.m(parcelFileDescriptor, "file");
        k.m(aVar, "listener");
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            LogTagBuildersKt.info(this, "Not support front backup.");
            aVar.d(true);
            return;
        }
        LogTagBuildersKt.infoToFile$default(this, context, getScope(), "[onReceive]", null, 8, null);
        setContext(context);
        setListener(aVar);
        setFile(parcelFileDescriptor);
        String strJ = com.honeyspace.ui.common.parser.a.j(context.getFilesDir().getPath(), BnrUtils.SCLOUD_DIR_PATH);
        getStorageHelper().b(com.honeyspace.ui.common.parser.a.j(strJ, BnrUtils.SCLOUD_RESTORE_PATH));
        BnrUtils bnrUtils = BnrUtils.INSTANCE;
        bnrUtils.onPrepared();
        getStorageHelper().a(new File(strJ));
        new k0(context).a(strJ, this.backupListener, DisplayType.COVER);
        getStorageHelper().b(strJ);
        bnrUtils.onCompleted();
    }

    @Override // ih.b
    public String getDescription(Context context) {
        k.m(context, "context");
        String string = context.getResources().getString(R.string.app_name);
        k.l(string, "context.resources.getString(R.string.app_name)");
        return string;
    }

    @Override // ih.b
    public String getLabel(Context context) {
        k.m(context, "context");
        String string = context.getResources().getString(R.string.app_name);
        k.l(string, "context.resources.getString(R.string.app_name)");
        return string;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    @Override // ih.b
    public boolean isEnableBackup(Context context) {
        k.m(context, "context");
        return true;
    }

    @Override // ih.b
    public boolean isSupportBackup(Context context) {
        k.m(context, "context");
        return true;
    }

    @Override // ih.b
    public void restore(Context context, ParcelFileDescriptor parcelFileDescriptor, ih.a aVar) {
        k.m(context, "context");
        k.m(parcelFileDescriptor, "file");
        k.m(aVar, "listener");
        if (!Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            LogTagBuildersKt.info(this, "Not support front restore.");
            aVar.d(true);
            return;
        }
        LogTagBuildersKt.infoToFile$default(this, context, getScope(), "[onReceive]", null, 8, null);
        setContext(context);
        setListener(aVar);
        setFile(parcelFileDescriptor);
        il.b.Companion.getClass();
        il.b.restoreCoverWithMain = false;
        String strJ = com.honeyspace.ui.common.parser.a.j(context.getFilesDir().getPath(), BnrUtils.SCLOUD_DIR_PATH);
        String strJ2 = com.honeyspace.ui.common.parser.a.j(strJ, "/homescreen_front.exml");
        String strJ3 = com.honeyspace.ui.common.parser.a.j(strJ, BnrUtils.SCLOUD_RESTORE_PATH);
        getStorageHelper().b(strJ3);
        BnrUtils.INSTANCE.onPrepared();
        if (makeRestoreZipFile(strJ2)) {
            unzip(strJ2, strJ3);
            new k0(context).b(strJ3, this.restoreListener, DisplayType.COVER);
            aVar.d(true);
        }
    }
}
