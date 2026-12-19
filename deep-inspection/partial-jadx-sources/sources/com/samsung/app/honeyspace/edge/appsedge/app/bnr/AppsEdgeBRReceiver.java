package com.samsung.app.honeyspace.edge.appsedge.app.bnr;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import dagger.hilt.android.AndroidEntryPoint;
import di.b;
import di.f;
import di.g;
import di.h;
import di.l;
import di.n;
import di.o;
import di.p;
import gi.k;
import java.io.File;
import java.util.ArrayList;
import java.util.concurrent.CancellationException;
import javax.inject.Inject;
import ki.d;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import t4.c;
import wi.a;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppsEdgeBRReceiver extends c implements LogTag {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f7718u = 0;

    @Inject
    public g backupHelper;

    @Inject
    public o encryption;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7719j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Context f7720k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final CoroutineScope f7721l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Job f7722m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public String f7723n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public String f7724o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f7725p;

    @Inject
    public a preferencesHelper;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f7726q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public String f7727r;

    @Inject
    public l restoreHelper;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f7728s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final n f7729t;

    public AppsEdgeBRReceiver() {
        super(2);
        this.f7719j = "AppsEdge.AppsEdgeBRReceiver";
        this.f7721l = CoroutineScopeKt.CoroutineScope(SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null).plus(Dispatchers.getDefault()));
        this.f7725p = -1;
        this.f7728s = new ArrayList();
        this.f7729t = new n();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object b(AppsEdgeBRReceiver appsEdgeBRReceiver, String str, Continuation continuation) {
        di.a aVar;
        String absolutePath;
        appsEdgeBRReceiver.getClass();
        if (continuation instanceof di.a) {
            aVar = (di.a) continuation;
            int i6 = aVar.f8874j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                aVar.f8874j = i6 - Integer.MIN_VALUE;
            } else {
                aVar = new di.a(appsEdgeBRReceiver, continuation);
            }
        } else {
            aVar = new di.a(appsEdgeBRReceiver, continuation);
        }
        Object objC = aVar.f8872h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = aVar.f8874j;
        if (i10 == 0) {
            uh.a.l0(objC);
            ArrayList arrayList = appsEdgeBRReceiver.f7728s;
            if (arrayList.isEmpty()) {
                absolutePath = com.honeyspace.ui.common.parser.a.j(str, File.separator);
            } else {
                Context contextD = appsEdgeBRReceiver.d();
                n nVar = appsEdgeBRReceiver.f7729t;
                nVar.getClass();
                String absolutePath2 = contextD.getDataDir().getAbsolutePath();
                String str2 = File.separator;
                String str3 = absolutePath2 + str2 + "bnrTempBackup" + str2;
                nVar.d(str3);
                absolutePath = new File(str3).getAbsolutePath();
                k.l(absolutePath, "tempDir.absolutePath");
                LogTagBuildersKt.info(appsEdgeBRReceiver, "backup : source : " + appsEdgeBRReceiver.f7724o + ", mUris : " + arrayList);
            }
            aVar.f8871e = appsEdgeBRReceiver;
            aVar.f8874j = 1;
            objC = appsEdgeBRReceiver.c(absolutePath, aVar);
            if (objC != coroutine_suspended) {
            }
            return coroutine_suspended;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        appsEdgeBRReceiver = aVar.f8871e;
        uh.a.l0(objC);
        File file = (File) objC;
        coroutine_suspended = mm.n.f17980a;
        if (file != null && (!appsEdgeBRReceiver.f7728s.isEmpty())) {
            appsEdgeBRReceiver.f7729t.a(appsEdgeBRReceiver.d(), (Uri) appsEdgeBRReceiver.f7728s.get(0), file);
        }
        return coroutine_suspended;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    public final Object c(String str, Continuation continuation) {
        b bVar;
        int i6;
        AppsEdgeBRReceiver appsEdgeBRReceiver;
        ArrayList arrayList;
        String str2;
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i10 = bVar.f8880l;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.f8880l = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b(this, continuation);
            }
        } else {
            bVar = new b(this, continuation);
        }
        Object obj = bVar.f8878j;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = bVar.f8880l;
        if (i11 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "Backup AppsEdge panel");
            ArrayList arrayList2 = new ArrayList();
            g gVar = this.backupHelper;
            if (gVar == null) {
                k.Z("backupHelper");
                throw null;
            }
            bVar.f8875e = this;
            bVar.f8876h = str;
            bVar.f8877i = arrayList2;
            bVar.f8880l = 1;
            arrayList2.add(new h(0, String.valueOf(hi.a.N()), 100, 0, null, 0, 0, null, 0, 0, 2041));
            ModelFeature.Companion companion = ModelFeature.Companion;
            if (companion.isFoldModel()) {
                i6 = 2;
            } else if (companion.isTabletModel()) {
                i6 = 1;
            } else {
                i6 = d.f16552a ? 3 : 0;
            }
            arrayList2.add(new h(0, String.valueOf(i6), 200, 0, null, 0, 0, null, 0, 0, 2041));
            SettingsKey settingsKey = ki.a.f16546g;
            GlobalSettingsDataSource globalSettingsDataSource = gVar.f8893b;
            arrayList2.add(new h(0, String.valueOf(globalSettingsDataSource.get(settingsKey).getValue()), 300, 0, null, 0, 0, null, 0, 0, 2041));
            arrayList2.add(new h(0, String.valueOf(globalSettingsDataSource.get(ki.a.f16547h).getValue()), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, 0, null, 0, 0, null, 0, 0, 2041));
            arrayList2.add(new h(0, String.valueOf(globalSettingsDataSource.get(ki.a.f16545f).getValue()), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, 0, null, 0, 0, null, 0, 0, 2041));
            arrayList2.add(new h(0, String.valueOf(globalSettingsDataSource.get(ki.a.f16548i).getValue()), 500, 0, null, 0, 0, null, 0, 0, 2041));
            Object objWithContext = BuildersKt.withContext(gVar.f8894c, new f(gVar, arrayList2, null), bVar);
            if (objWithContext != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                objWithContext = mm.n.f17980a;
            }
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
            appsEdgeBRReceiver = this;
            arrayList = arrayList2;
            str2 = str;
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            arrayList = bVar.f8877i;
            str2 = bVar.f8876h;
            appsEdgeBRReceiver = bVar.f8875e;
            uh.a.l0(obj);
        }
        try {
            o oVar = appsEdgeBRReceiver.encryption;
            if (oVar == null) {
                k.Z("encryption");
                throw null;
            }
            oVar.g(appsEdgeBRReceiver.f7723n);
            File fileA = new p(arrayList).a(str2);
            if (fileA != null && fileA.length() <= 0) {
                appsEdgeBRReceiver.f(1, 3);
                LogTagBuildersKt.warn(appsEdgeBRReceiver, "Backup file size error");
                return null;
            }
            o oVar2 = appsEdgeBRReceiver.encryption;
            if (oVar2 == null) {
                k.Z("encryption");
                throw null;
            }
            File fileC = oVar2.c(fileA, str2.concat("/encrypt_appsedge.xml"), appsEdgeBRReceiver.f7726q);
            appsEdgeBRReceiver.f(0, 0);
            return fileC;
        } catch (Exception e3) {
            appsEdgeBRReceiver.f(1, 3);
            LogTagBuildersKt.errorInfo(appsEdgeBRReceiver, "backupAppsEdgeFiles exception " + e3);
            return null;
        }
    }

    public final Context d() {
        Context context = this.f7720k;
        if (context != null) {
            return context;
        }
        k.Z("context");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object e(String str, Continuation continuation) {
        di.d dVar;
        if (continuation instanceof di.d) {
            dVar = (di.d) continuation;
            int i6 = dVar.f8888j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f8888j = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new di.d(this, continuation);
            }
        } else {
            dVar = new di.d(this, continuation);
        }
        Object obj = dVar.f8886h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f8888j;
        try {
            if (i10 == 0) {
                uh.a.l0(obj);
                LogTagBuildersKt.info(this, "Restore AppsEdge panel");
                o oVar = this.encryption;
                if (oVar == null) {
                    k.Z("encryption");
                    throw null;
                }
                oVar.g(this.f7723n);
                o oVar2 = this.encryption;
                if (oVar2 == null) {
                    k.Z("encryption");
                    throw null;
                }
                File fileA = oVar2.a(this.f7726q, str);
                if (this.preferencesHelper == null) {
                    k.Z("preferencesHelper");
                    throw null;
                }
                a.a(d(), "is_first_launch", Boxing.boxBoolean(false));
                l lVar = this.restoreHelper;
                if (lVar == null) {
                    k.Z("restoreHelper");
                    throw null;
                }
                dVar.f8885e = this;
                dVar.f8888j = 1;
                if (lVar.b(fileA, dVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                this = dVar.f8885e;
                uh.a.l0(obj);
            }
            this.f(0, 0);
        } catch (Exception e3) {
            f(1, 3);
            LogTagBuildersKt.errorInfo(this, "restoreAppsEdgeFiles exception " + e3);
        }
        return mm.n.f17980a;
    }

    public final void f(int i6, int i10) {
        Intent intent = new Intent();
        int i11 = this.f7725p;
        if (i11 == 0) {
            intent.setAction("com.samsung.android.intent.action.RESPONSE_BACKUP_EDGESCREEN_APPSEDGE_SETTING");
            intent.putExtra("EXPORT_SESSION_TIME", this.f7727r);
        } else if (i11 == 1) {
            intent.setAction("com.samsung.android.intent.action.RESPONSE_RESTORE_EDGESCREEN_APPSEDGE_SETTING");
        }
        intent.putExtra("RESULT", i6);
        intent.putExtra("ERR_CODE", i10);
        intent.putExtra("REQ_SIZE", 0);
        intent.putExtra("SOURCE", this.f7724o);
        d().sendBroadcast(intent, "com.wssnps.permission.COM_WSSNPS");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7719j;
    }

    @Override // t4.c, android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        String action;
        super.onReceive(context, intent);
        LogTagBuildersKt.info(this, "onReceive");
        if (context == null) {
            return;
        }
        this.f7720k = context;
        if (intent == null || (action = intent.getAction()) == null) {
            return;
        }
        boolean z2 = false;
        if (intent.getIntExtra("ACTION", 0) != 2) {
            this.f7722m = BuildersKt__Builders_commonKt.launch$default(this.f7721l, null, null, new di.c(intent, this, action, null), 3, null);
            return;
        }
        Job job = this.f7722m;
        if (job != null && job.isActive()) {
            z2 = true;
        }
        if (z2) {
            LogTagBuildersKt.info(this, "Cancel request");
            Job job2 = this.f7722m;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
        }
    }
}
