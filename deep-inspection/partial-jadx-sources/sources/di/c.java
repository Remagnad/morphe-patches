package di;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.SystemClock;
import android.provider.DocumentsContract;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Pattern;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import org.json.JSONArray;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f8881e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Intent f8882h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeBRReceiver f8883i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ String f8884j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Intent intent, AppsEdgeBRReceiver appsEdgeBRReceiver, String str, Continuation continuation) {
        super(2, continuation);
        this.f8882h = intent;
        this.f8883i = appsEdgeBRReceiver;
        this.f8884j = str;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f8882h, this.f8883i, this.f8884j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:148:0x0370 A[ADDED_TO_REGION] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object obj2;
        mm.n nVar;
        String absolutePath;
        AppsEdgeBRReceiver appsEdgeBRReceiver;
        mm.n nVar2;
        AppsEdgeBRReceiver appsEdgeBRReceiver2;
        boolean z2;
        boolean zDeleteDocument;
        boolean z3;
        Throwable th2;
        Throwable th3;
        Throwable th4;
        c cVar = this;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = cVar.f8881e;
        mm.n nVar3 = mm.n.f17980a;
        if (i6 == 0) {
            uh.a.l0(obj);
            Intent intent = cVar.f8882h;
            int intExtra = intent.getIntExtra("ACTION", 0);
            String stringExtra = intent.getStringExtra("SAVE_PATH");
            if (stringExtra == null) {
                return nVar3;
            }
            String stringExtra2 = intent.getStringExtra("SESSION_KEY");
            AppsEdgeBRReceiver appsEdgeBRReceiver3 = cVar.f8883i;
            appsEdgeBRReceiver3.f7723n = stringExtra2;
            appsEdgeBRReceiver3.f7724o = intent.getStringExtra("SOURCE");
            appsEdgeBRReceiver3.f7726q = intent.getIntExtra("SECURITY_LEVEL", 0);
            appsEdgeBRReceiver3.f7727r = intent.getStringExtra("EXPORT_SESSION_TIME");
            Context contextD = appsEdgeBRReceiver3.d();
            n nVar4 = appsEdgeBRReceiver3.f7729t;
            nVar4.getClass();
            ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
            if (stringArrayListExtra == null || stringArrayListExtra.isEmpty()) {
                String stringExtra3 = intent.getStringExtra("SAVE_URIS_FILE");
                stringArrayListExtra = new ArrayList<>();
                if (stringExtra3 != null) {
                    try {
                        Uri uri = Uri.parse(stringExtra3);
                        gi.k.l(uri, "parse(uriString)");
                        JSONArray jSONArray = new JSONObject(nVar4.f(contextD, uri)).getJSONArray("dataList");
                        int length = jSONArray.length();
                        for (int i10 = 0; i10 < length; i10++) {
                            try {
                                String string = jSONArray.getJSONObject(i10).getString("docUri");
                                gi.k.l(string, "jsonArray.getJSONObject(i).getString(JTAG_DOC_URI)");
                                stringArrayListExtra.add(string);
                            } catch (Exception e3) {
                                LogTagBuildersKt.warn(nVar4, "getPathUris first err : " + e3);
                            }
                        }
                    } catch (Exception e10) {
                        LogTagBuildersKt.warn(nVar4, "getPathUris second err : " + e10);
                    }
                }
            }
            ArrayList arrayList = new ArrayList();
            for (String str : stringArrayListExtra) {
                Uri uri2 = Uri.parse(str);
                gi.k.l(uri2, "parse(uriString)");
                arrayList.add(uri2);
                LogTagBuildersKt.warn(nVar4, "getPathUris " + str);
            }
            LogTagBuildersKt.info(nVar4, "getPathUris " + arrayList.size());
            ArrayList arrayList2 = appsEdgeBRReceiver3.f7728s;
            arrayList2.addAll(arrayList);
            String str2 = File.separator;
            String strJ = com.honeyspace.ui.common.parser.a.j(stringExtra, str2);
            String str3 = cVar.f8884j;
            if (dn.n.k0(str3, "com.samsung.android.intent.action.REQUEST_BACKUP_EDGESCREEN_APPSEDGE_SETTING", true)) {
                appsEdgeBRReceiver3.f7725p = 0;
                if (intExtra == 0) {
                    cVar.f8881e = 1;
                    if (AppsEdgeBRReceiver.b(appsEdgeBRReceiver3, strJ, cVar) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                } else {
                    appsEdgeBRReceiver3.f(1, 3);
                }
            } else if (dn.n.k0(str3, "com.samsung.android.intent.action.REQUEST_RESTORE_EDGESCREEN_APPSEDGE_SETTING", true)) {
                appsEdgeBRReceiver3.f7725p = 1;
                if (intExtra != 0) {
                    appsEdgeBRReceiver3.f(1, 3);
                    return nVar3;
                }
                cVar.f8881e = 2;
                if (arrayList2.isEmpty()) {
                    absolutePath = com.honeyspace.ui.common.parser.a.j(strJ, str2);
                    obj2 = coroutine_suspended;
                    nVar = nVar3;
                    appsEdgeBRReceiver = appsEdgeBRReceiver3;
                } else {
                    Context contextD2 = appsEdgeBRReceiver3.d();
                    nVar4.getClass();
                    String str4 = contextD2.getDataDir().getAbsolutePath() + str2 + "bnrTempRestore" + str2;
                    nVar4.d(str4);
                    File file = new File(str4);
                    Context contextD3 = appsEdgeBRReceiver3.d();
                    Uri uri3 = (Uri) arrayList2.get(0);
                    List listSubList = arrayList2.subList(1, arrayList2.size());
                    gi.k.m(uri3, "baseUri");
                    gi.k.m(listSubList, "srcUris");
                    long jElapsedRealtime = SystemClock.elapsedRealtime();
                    String documentId = DocumentsContract.isDocumentUri(contextD3, uri3) ? DocumentsContract.getDocumentId(uri3) : DocumentsContract.getTreeDocumentId(uri3);
                    String absolutePath2 = file.getAbsolutePath();
                    LogTagBuildersKt.info(nVar4, "moveUrisToDir src " + documentId + " > dst " + absolutePath2);
                    Iterator it = listSubList.iterator();
                    int i11 = 0;
                    while (it.hasNext()) {
                        Uri uri4 = (Uri) it.next();
                        if (DocumentsContract.isDocumentUri(contextD3, uri4)) {
                            String documentId2 = DocumentsContract.getDocumentId(uri4);
                            gi.k.l(documentId2, "docId");
                            gi.k.l(documentId, "baseDocId");
                            Pattern patternCompile = Pattern.compile(documentId);
                            gi.k.l(patternCompile, "compile(pattern)");
                            gi.k.l(absolutePath2, "baseDir");
                            String strReplaceFirst = patternCompile.matcher(documentId2).replaceFirst(absolutePath2);
                            gi.k.l(strReplaceFirst, "nativePattern.matcher(in…replaceFirst(replacement)");
                            File file2 = new File(strReplaceFirst);
                            File parentFile = file2.getParentFile();
                            if (parentFile != null && !parentFile.exists() && !parentFile.mkdirs()) {
                                LogTagBuildersKt.warn(nVar4, "ParentFile mkdirs failed");
                            }
                            gi.k.m(uri4, "srcUri");
                            try {
                                nVar2 = nVar3;
                                try {
                                    InputStream inputStreamOpenInputStream = contextD3.getContentResolver().openInputStream(uri4);
                                    coroutine_suspended = coroutine_suspended;
                                    try {
                                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                                        try {
                                            BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamOpenInputStream);
                                            appsEdgeBRReceiver2 = appsEdgeBRReceiver3;
                                            try {
                                                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                                                try {
                                                    boolean zC = nVar4.c(bufferedInputStream, bufferedOutputStream);
                                                    try {
                                                        k9.c.l(bufferedOutputStream, null);
                                                        try {
                                                            k9.c.l(bufferedInputStream, null);
                                                            try {
                                                                k9.c.l(fileOutputStream, null);
                                                                try {
                                                                    k9.c.l(inputStreamOpenInputStream, null);
                                                                    z2 = zC;
                                                                    file = file;
                                                                } catch (Exception e11) {
                                                                    e = e11;
                                                                    z2 = zC;
                                                                    file = file;
                                                                    LogTagBuildersKt.warn(nVar4, "cpUriToFile : " + uri4 + " , err : " + e);
                                                                }
                                                                LogTagBuildersKt.info(nVar4, "cpUriToFile result : " + z2 + ", srcUri : " + uri4 + ", dstFile : " + file2.getAbsolutePath() + " " + file2.length());
                                                                try {
                                                                    zDeleteDocument = DocumentsContract.deleteDocument(contextD3.getContentResolver(), uri4);
                                                                } catch (FileNotFoundException e12) {
                                                                    LogTagBuildersKt.warn(nVar4, "moveUrisToDir delete FileNotFoundException [" + documentId2 + "] , err : " + e12);
                                                                    zDeleteDocument = false;
                                                                }
                                                                if (z2 && zDeleteDocument) {
                                                                    i11++;
                                                                }
                                                                StringBuilder sbM = i4.e.m("moveUrisToDir localFile name : ", file2.getName(), ", docId[", documentId2, "] > localPath[");
                                                                sbM.append(strReplaceFirst);
                                                                sbM.append("], copy[");
                                                                sbM.append(z2);
                                                                sbM.append("], del[");
                                                                sbM.append(zDeleteDocument);
                                                                sbM.append("]");
                                                                LogTagBuildersKt.info(nVar4, sbM.toString());
                                                            } catch (Throwable th5) {
                                                                th2 = th5;
                                                                z3 = zC;
                                                                file = file;
                                                                try {
                                                                    throw th2;
                                                                } catch (Throwable th6) {
                                                                    try {
                                                                        k9.c.l(inputStreamOpenInputStream, th2);
                                                                        throw th6;
                                                                    } catch (Exception e13) {
                                                                        e = e13;
                                                                        z2 = z3;
                                                                        LogTagBuildersKt.warn(nVar4, "cpUriToFile : " + uri4 + " , err : " + e);
                                                                        LogTagBuildersKt.info(nVar4, "cpUriToFile result : " + z2 + ", srcUri : " + uri4 + ", dstFile : " + file2.getAbsolutePath() + " " + file2.length());
                                                                        zDeleteDocument = DocumentsContract.deleteDocument(contextD3.getContentResolver(), uri4);
                                                                        if (z2) {
                                                                            i11++;
                                                                        }
                                                                        StringBuilder sbM2 = i4.e.m("moveUrisToDir localFile name : ", file2.getName(), ", docId[", documentId2, "] > localPath[");
                                                                        sbM2.append(strReplaceFirst);
                                                                        sbM2.append("], copy[");
                                                                        sbM2.append(z2);
                                                                        sbM2.append("], del[");
                                                                        sbM2.append(zDeleteDocument);
                                                                        sbM2.append("]");
                                                                        LogTagBuildersKt.info(nVar4, sbM2.toString());
                                                                        it = it;
                                                                        documentId = documentId;
                                                                        absolutePath2 = absolutePath2;
                                                                        nVar3 = nVar2;
                                                                        coroutine_suspended = coroutine_suspended;
                                                                        appsEdgeBRReceiver3 = appsEdgeBRReceiver2;
                                                                        file = file;
                                                                    }
                                                                }
                                                            }
                                                        } catch (Throwable th7) {
                                                            th3 = th7;
                                                            z3 = zC;
                                                            file = file;
                                                            try {
                                                                throw th3;
                                                            } catch (Throwable th8) {
                                                                try {
                                                                    k9.c.l(fileOutputStream, th3);
                                                                    throw th8;
                                                                } catch (Throwable th9) {
                                                                    th = th9;
                                                                    th2 = th;
                                                                    throw th2;
                                                                }
                                                            }
                                                        }
                                                    } catch (Throwable th10) {
                                                        th = th10;
                                                        z3 = zC;
                                                        file = file;
                                                        th4 = th;
                                                        try {
                                                            throw th4;
                                                        } catch (Throwable th11) {
                                                            try {
                                                                k9.c.l(bufferedInputStream, th4);
                                                                throw th11;
                                                            } catch (Throwable th12) {
                                                                th = th12;
                                                                th3 = th;
                                                                throw th3;
                                                            }
                                                        }
                                                    }
                                                } catch (Throwable th13) {
                                                    try {
                                                        throw th13;
                                                    } catch (Throwable th14) {
                                                        try {
                                                            k9.c.l(bufferedOutputStream, th13);
                                                            throw th14;
                                                        } catch (Throwable th15) {
                                                            th = th15;
                                                            z3 = false;
                                                            th4 = th;
                                                            throw th4;
                                                        }
                                                    }
                                                }
                                            } catch (Throwable th16) {
                                                th = th16;
                                            }
                                        } catch (Throwable th17) {
                                            th = th17;
                                            file = file;
                                            appsEdgeBRReceiver2 = appsEdgeBRReceiver3;
                                            z3 = false;
                                        }
                                    } catch (Throwable th18) {
                                        th = th18;
                                        file = file;
                                        appsEdgeBRReceiver2 = appsEdgeBRReceiver3;
                                        z3 = false;
                                    }
                                } catch (Exception e14) {
                                    e = e14;
                                    file = file;
                                    appsEdgeBRReceiver2 = appsEdgeBRReceiver3;
                                    z2 = false;
                                    LogTagBuildersKt.warn(nVar4, "cpUriToFile : " + uri4 + " , err : " + e);
                                    LogTagBuildersKt.info(nVar4, "cpUriToFile result : " + z2 + ", srcUri : " + uri4 + ", dstFile : " + file2.getAbsolutePath() + " " + file2.length());
                                    zDeleteDocument = DocumentsContract.deleteDocument(contextD3.getContentResolver(), uri4);
                                    if (z2) {
                                        i11++;
                                    }
                                    StringBuilder sbM3 = i4.e.m("moveUrisToDir localFile name : ", file2.getName(), ", docId[", documentId2, "] > localPath[");
                                    sbM3.append(strReplaceFirst);
                                    sbM3.append("], copy[");
                                    sbM3.append(z2);
                                    sbM3.append("], del[");
                                    sbM3.append(zDeleteDocument);
                                    sbM3.append("]");
                                    LogTagBuildersKt.info(nVar4, sbM3.toString());
                                    it = it;
                                    documentId = documentId;
                                    absolutePath2 = absolutePath2;
                                    nVar3 = nVar2;
                                    coroutine_suspended = coroutine_suspended;
                                    appsEdgeBRReceiver3 = appsEdgeBRReceiver2;
                                    file = file;
                                }
                            } catch (Exception e15) {
                                e = e15;
                                nVar2 = nVar3;
                            }
                        } else {
                            coroutine_suspended = coroutine_suspended;
                            nVar2 = nVar3;
                            file = file;
                            appsEdgeBRReceiver2 = appsEdgeBRReceiver3;
                        }
                        it = it;
                        documentId = documentId;
                        absolutePath2 = absolutePath2;
                        nVar3 = nVar2;
                        coroutine_suspended = coroutine_suspended;
                        appsEdgeBRReceiver3 = appsEdgeBRReceiver2;
                        file = file;
                    }
                    obj2 = coroutine_suspended;
                    nVar = nVar3;
                    LogTagBuildersKt.info(nVar4, "moveUrisToDir done [" + i11 + "] files moved, time[" + (SystemClock.elapsedRealtime() - jElapsedRealtime) + "]");
                    absolutePath = file.getAbsolutePath();
                    gi.k.l(absolutePath, "tempDir.absolutePath");
                    appsEdgeBRReceiver = appsEdgeBRReceiver3;
                    LogTagBuildersKt.info(appsEdgeBRReceiver, "restore cpCount : " + i11 + "filePath : " + absolutePath);
                    cVar = this;
                }
                Object objE = appsEdgeBRReceiver.e(absolutePath, cVar);
                if (objE != IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                    objE = nVar;
                }
                Object obj3 = obj2;
                return objE == obj3 ? obj3 : nVar;
            }
        } else {
            if (i6 != 1 && i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar3;
    }
}
