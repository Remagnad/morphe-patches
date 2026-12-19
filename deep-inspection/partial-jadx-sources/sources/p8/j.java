package p8;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.plugin.HPlugInAutoBackup;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.database.field.DisplayType;
import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.model.BackupLayout;
import j8.f1;
import java.util.HashMap;
import java.util.function.Consumer;

/* JADX INFO: loaded from: classes.dex */
public final class j implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f19793e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f19794h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.a f19795i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HPlugInAutoBackup f19796j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f19797k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f f19798l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final f f19799m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f19800n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final g f19801o;

    /* JADX WARN: Type inference failed for: r2v3, types: [p8.f] */
    /* JADX WARN: Type inference failed for: r2v4, types: [p8.f] */
    public j(Context context, HashMap map, s sVar, q8.g gVar, HPlugInAutoBackup hPlugInAutoBackup, HoneyGeneratedComponentManager honeyGeneratedComponentManager) {
        gi.k.m(context, "context");
        gi.k.m(map, "pluginMap");
        gi.k.m(hPlugInAutoBackup, "autoBackup");
        gi.k.m(honeyGeneratedComponentManager, "generatedComponentManager");
        this.f19793e = context;
        this.f19794h = map;
        this.f19795i = sVar;
        this.f19796j = hPlugInAutoBackup;
        this.f19797k = "BackupAndRestoreConsumer";
        hPlugInAutoBackup.setBackupCallback(new h(this));
        final int i6 = 0;
        this.f19798l = new Consumer(this) { // from class: p8.f

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f19774b;

            {
                this.f19774b = this;
            }

            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                int i10 = i6;
                j jVar = this.f19774b;
                switch (i10) {
                    case 0:
                        gi.k.m(jVar, "this$0");
                        LogTagBuildersKt.info(jVar, "BackupAndRestore permission");
                        break;
                    default:
                        BackupLayout.BackupLayoutInfo backupLayoutInfo = (BackupLayout.BackupLayoutInfo) obj;
                        gi.k.m(jVar, "this$0");
                        LogTagBuildersKt.info(jVar, "BackupLayoutInfo : " + backupLayoutInfo.mIsEnabled + ", " + backupLayoutInfo.mFrequency + ", " + backupLayoutInfo.mPath);
                        boolean z2 = backupLayoutInfo.mIsEnabled;
                        HPlugInAutoBackup hPlugInAutoBackup2 = jVar.f19796j;
                        hPlugInAutoBackup2.setEnabled(z2);
                        String str = backupLayoutInfo.mPath;
                        gi.k.l(str, "it.mPath");
                        hPlugInAutoBackup2.setPath(str);
                        int i11 = backupLayoutInfo.mFrequency;
                        if (i11 != -1) {
                            hPlugInAutoBackup2.setFrequency(i11);
                            hPlugInAutoBackup2.save();
                        }
                        if (backupLayoutInfo.mIsEnabled && backupLayoutInfo.mFrequency == -1) {
                            String str2 = backupLayoutInfo.mPath;
                            gi.k.l(str2, "it.mPath");
                            jVar.a(str2);
                            break;
                        }
                        break;
                }
            }
        };
        final int i10 = 1;
        this.f19799m = new Consumer(this) { // from class: p8.f

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ j f19774b;

            {
                this.f19774b = this;
            }

            @Override // java.util.function.Consumer
            public final void accept(Object obj) {
                int i11 = i10;
                j jVar = this.f19774b;
                switch (i11) {
                    case 0:
                        gi.k.m(jVar, "this$0");
                        LogTagBuildersKt.info(jVar, "BackupAndRestore permission");
                        break;
                    default:
                        BackupLayout.BackupLayoutInfo backupLayoutInfo = (BackupLayout.BackupLayoutInfo) obj;
                        gi.k.m(jVar, "this$0");
                        LogTagBuildersKt.info(jVar, "BackupLayoutInfo : " + backupLayoutInfo.mIsEnabled + ", " + backupLayoutInfo.mFrequency + ", " + backupLayoutInfo.mPath);
                        boolean z2 = backupLayoutInfo.mIsEnabled;
                        HPlugInAutoBackup hPlugInAutoBackup2 = jVar.f19796j;
                        hPlugInAutoBackup2.setEnabled(z2);
                        String str = backupLayoutInfo.mPath;
                        gi.k.l(str, "it.mPath");
                        hPlugInAutoBackup2.setPath(str);
                        int i12 = backupLayoutInfo.mFrequency;
                        if (i12 != -1) {
                            hPlugInAutoBackup2.setFrequency(i12);
                            hPlugInAutoBackup2.save();
                        }
                        if (backupLayoutInfo.mIsEnabled && backupLayoutInfo.mFrequency == -1) {
                            String str2 = backupLayoutInfo.mPath;
                            gi.k.l(str2, "it.mPath");
                            jVar.a(str2);
                            break;
                        }
                        break;
                }
            }
        };
        this.f19801o = new g(this, honeyGeneratedComponentManager, i6, gVar);
    }

    public final void a(String str) {
        x xVar = (x) this.f19794h.get(4);
        if (xVar != null) {
            Plugin plugin = xVar.f19899b;
            BackupLayout backupLayout = plugin instanceof BackupLayout ? (BackupLayout) plugin : null;
            if (backupLayout != null) {
                f1 f1Var = new f1();
                String str2 = str + BnrUtils.BACKUP_PREVIEW;
                f1Var.e(str);
                f1Var.e(str2);
                this.f19800n = System.currentTimeMillis();
                DisplayType displayType = DisplayType.MAIN;
                Context context = this.f19793e;
                j8.h hVar = new j8.h(context, str, BnrUtils.AUTO_BACKUP_SOURCE);
                hVar.f14983q = this.f19800n;
                j8.j0 j0Var = j8.j0.f15012i;
                hVar.b(displayType, j0Var);
                if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
                    DisplayType displayType2 = DisplayType.COVER;
                    j8.h hVar2 = new j8.h(context, str, BnrUtils.AUTO_BACKUP_SOURCE);
                    hVar2.f14983q = this.f19800n;
                    hVar2.b(displayType2, j0Var);
                }
                Uri uri = Uri.parse(BnrUtils.MAKE_PREVIEW_URI);
                gi.k.l(uri, "parse(BnrUtils.MAKE_PREVIEW_URI)");
                Bundle bundle = new Bundle();
                bundle.putString(BnrUtils.FILE_PATH, str2);
                bundle.putLong(BnrUtils.BACKUP_TIME, this.f19800n);
                context.getContentResolver().call(uri, BnrUtils.METHOD_MAKE_PREVIEW, (String) null, bundle);
                backupLayout.backupComplete();
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f19797k;
    }
}
