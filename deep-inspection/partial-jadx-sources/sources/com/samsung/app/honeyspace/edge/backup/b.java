package com.samsung.app.honeyspace.edge.backup;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.DocumentsContract;
import android.util.Log;
import androidx.appcompat.widget.b3;
import com.google.gson.j;
import com.google.gson.reflect.TypeToken;
import com.honeyspace.common.utils.BnrUtils;
import com.samsung.app.honeyspace.edge.CocktailBarService;
import f.l;
import hk.i;
import hk.t;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import javax.crypto.NoSuchPaddingException;
import javax.xml.parsers.ParserConfigurationException;
import org.json.JSONArray;
import org.json.JSONObject;
import org.xml.sax.SAXException;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends Thread {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f7819e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Intent f7820h;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f7825m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList f7826n;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f7821i = null;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f7822j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f7823k = -1;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f7824l = 0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f7827o = false;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final l f7828p = new l(this);

    public b(Context context, Intent intent) {
        this.f7819e = context;
        this.f7820h = intent;
    }

    public static void a(b bVar) {
        a aVarB = a.b(bVar.f7819e);
        boolean z2 = bVar.f7827o;
        aVarB.getClass();
        if (z2 && xj.a.f25722h) {
            Context context = aVarB.f7809a;
            k9.c.G0(context, true);
            if (aVarB.f7813e || aVarB.f7814f) {
                if (i.f13887b == null) {
                    i.f13887b = new i(context);
                }
                i.f13887b.getClass();
                i.b(context);
            } else {
                if (i.f13887b == null) {
                    i.f13887b = new i(context);
                }
                i.f13887b.getClass();
                i.a(context);
            }
            ArrayList arrayList = new ArrayList();
            wk.g gVarD = wk.a.d(context);
            if (gVarD != null) {
                gVarD.f();
                ArrayList<yj.b> arrayListC = gVarD.c(1);
                String str = aVarB.f7817i;
                ArrayList arrayList2 = new ArrayList();
                if (str != null && !str.isEmpty()) {
                    String[] strArrSplit = str.split(";");
                    int length = strArrSplit.length;
                    for (int i6 = 0; i6 < length; i6++) {
                        String str2 = strArrSplit[i6];
                        for (yj.b bVar2 : arrayListC) {
                            HashMap map = aVarB.f7810b;
                            if (map.containsKey(str2)) {
                                str2 = (String) map.get(str2);
                            }
                            if (str2 != null && str2.equals(bVar2.a())) {
                                arrayList2.add(bVar2);
                                break;
                            }
                        }
                    }
                }
                arrayList = arrayList2;
            }
            wk.g gVarD2 = wk.a.d(context);
            if (gVarD2 != null) {
                gVarD2.n(2, true, arrayList);
            }
            wk.i iVarE = wk.a.e(context);
            if (iVarE != null) {
                iVarE.r(arrayList);
            }
            String str3 = aVarB.f7818j;
            if (str3 != null) {
                SharedPreferences.Editor editorEdit = context.getSharedPreferences("security_panel_shared_prefs", 0).edit();
                HashMap map2 = (HashMap) new j().b(new StringReader(str3), TypeToken.get(new TypeToken<HashMap<String, Boolean>>() { // from class: com.samsung.app.honeyspace.edge.backup.BRUtils$1
                }.getType()));
                if (map2 != null) {
                    HashMap map3 = new HashMap();
                    Iterator it = map2.entrySet().iterator();
                    while (it.hasNext()) {
                        Map.Entry entry = (Map.Entry) it.next();
                        HashMap map4 = aVarB.f7811c;
                        if (map4.containsKey(entry.getKey())) {
                            map3.put((String) map4.get(entry.getKey()), (Boolean) entry.getValue());
                            it.remove();
                        }
                    }
                    map2.putAll(map3);
                    ArrayList<yj.b> arrayListC2 = aVarB.c(1);
                    if (!arrayListC2.isEmpty()) {
                        for (yj.b bVar3 : arrayListC2) {
                            editorEdit.putBoolean(bVar3.f(), Boolean.TRUE.equals(map2.get(bVar3.f())));
                        }
                        editorEdit.commit();
                    }
                }
            }
            hk.j.m(context).commit();
            if (zn.a.u(context) == 1) {
                Intent intent = new Intent(context, (Class<?>) CocktailBarService.class);
                context.stopService(intent);
                oc.a.r().getClass();
                oc.a.C(context, "Edge.BRUtils", "startService : restore");
                context.startService(intent);
            }
        }
        bVar.b(0, 0);
    }

    public final void b(int i6, int i10) {
        Intent intent = new Intent();
        int i11 = this.f7823k;
        if (i11 == 0) {
            intent.setAction("com.samsung.android.intent.action.RESPONSE_BACKUP_EDGESCREEN_COCKTAIL_SETTING");
            intent.putExtra("EXPORT_SESSION_TIME", this.f7825m);
        } else if (i11 == 1) {
            intent.setAction("com.samsung.android.intent.action.RESPONSE_RESTORE_EDGESCREEN_COCKTAIL_SETTING");
        }
        intent.putExtra("RESULT", i6);
        intent.putExtra("ERR_CODE", i10);
        intent.putExtra("REQ_SIZE", 0);
        intent.putExtra("SOURCE", this.f7822j);
        this.f7819e.sendBroadcast(intent, "com.wssnps.permission.COM_WSSNPS");
    }

    /* JADX WARN: Code duplicated, block: B:217:0x059a A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:278:0x050b A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() throws Throwable {
        String absolutePath;
        boolean z2;
        String str;
        String str2;
        boolean z3;
        boolean zDeleteDocument;
        boolean z9;
        Throwable th2;
        Throwable th3;
        Throwable th4;
        boolean zF;
        String absolutePath2;
        File fileD;
        int i6;
        int i10;
        String string;
        b bVar = this;
        String str3 = "Edge.CocktailBarBRThread";
        Intent intent = bVar.f7820h;
        if (intent == null) {
            Log.e("Edge.CocktailBarBRThread", "intent is null");
            return;
        }
        int i11 = 0;
        if (intent.getAction().equals("com.samsung.android.intent.action.REQUEST_BACKUP_EDGESCREEN_COCKTAIL_SETTING")) {
            bVar.f7823k = 0;
        } else if (intent.getAction().equals("com.samsung.android.intent.action.REQUEST_RESTORE_EDGESCREEN_COCKTAIL_SETTING")) {
            bVar.f7823k = 1;
        }
        if (intent.getIntExtra("ACTION", 0) != 0) {
            bVar.b(1, 3);
            return;
        }
        String stringExtra = intent.getStringExtra("SAVE_PATH");
        bVar.f7821i = intent.getStringExtra("SESSION_KEY");
        bVar.f7822j = intent.getStringExtra("SOURCE");
        bVar.f7824l = intent.getIntExtra("SECURITY_LEVEL", 0);
        bVar.f7825m = intent.getStringExtra("EXPORT_SESSION_TIME");
        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
        Context context = bVar.f7819e;
        if (stringArrayListExtra == null || stringArrayListExtra.isEmpty()) {
            String stringExtra2 = intent.getStringExtra("SAVE_URIS_FILE");
            stringArrayListExtra = new ArrayList<>();
            if (stringExtra2 != null) {
                try {
                    JSONArray jSONArray = new JSONObject(uh.a.q(context, Uri.parse(stringExtra2))).getJSONArray("dataList");
                    for (int i12 = 0; i12 < jSONArray.length(); i12++) {
                        try {
                            stringArrayListExtra.add(jSONArray.getJSONObject(i12).getString("docUri"));
                        } catch (Exception e3) {
                            Log.e("Edge.BnRDocStorageAccessHelper", "getPathUris first err : %s", e3);
                        }
                    }
                } catch (Exception e10) {
                    Log.e("Edge.BnRDocStorageAccessHelper", "getPathUris second err : %s", e10);
                }
            }
        }
        ArrayList arrayList = new ArrayList();
        for (String str4 : stringArrayListExtra) {
            arrayList.add(Uri.parse(str4));
            Log.i("Edge.BnRDocStorageAccessHelper", "getPathUris " + str4);
        }
        Log.i("Edge.BnRDocStorageAccessHelper", "getPathUris " + arrayList.size());
        bVar.f7826n = arrayList;
        int i13 = bVar.f7823k;
        if (i13 == 0) {
            if (arrayList.isEmpty()) {
                StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(stringExtra);
                sbO.append(File.separator);
                absolutePath2 = sbO.toString();
            } else {
                StringBuilder sb2 = new StringBuilder();
                sb2.append(context.getDataDir().getAbsolutePath());
                String str5 = File.separator;
                sb2.append(str5);
                sb2.append("bnrTempBackup");
                sb2.append(str5);
                String string2 = sb2.toString();
                File file = new File(string2);
                if (!file.exists() && !file.mkdirs()) {
                    Log.e("Edge.BnRDocStorageAccessHelper", "Failed to make directory.");
                }
                absolutePath2 = new File(string2).getAbsolutePath();
                Log.i("Edge.CocktailBarBRThread", "backup : source : " + bVar.f7822j + ", mUris : " + bVar.f7826n);
            }
            bVar.f7827o = true;
            Log.i("Edge.CocktailBarBRThread", "Backup Cocktailbar Service");
            if (bVar.f7827o) {
                ArrayList arrayList2 = new ArrayList();
                a aVarB = a.b(context);
                aVarB.getClass();
                if (xj.a.f25729o) {
                    i11 = 2;
                } else if (xj.a.f25724j) {
                    i11 = 1;
                } else if (xj.a.f25728n) {
                    i11 = 3;
                }
                arrayList2.add(new c("INT_DEVICE", String.valueOf(i11), "INT_DEVICE"));
                arrayList2.add(new c("INT_SEP_VERSION", String.valueOf(hi.a.O()), "INT_SEP_VERSION"));
                if (xj.a.f25722h) {
                    ArrayList arrayList3 = new ArrayList();
                    Context context2 = aVarB.f7809a;
                    arrayList3.add(new c("edge_enable", Integer.toString(zn.a.u(context2)), "INT_SECURE"));
                    arrayList3.add(new c("active_edge_area", Integer.toString(k9.c.F(context2)), "INT_SYSTEM"));
                    arrayList3.add(new c("edge_handler_position_percent", Float.toString(k9.c.L(context2)), "FLOAT_SYSTEM"));
                    arrayList3.add(new c("edge_handle_size_percent", Float.toString(k9.c.M(context2)), "FLOAT_SECURE"));
                    arrayList3.add(new c("edge_handle_transparency", Integer.toString(k9.c.O(context2)), "INT_SECURE"));
                    if (hi.a.b0(context2)) {
                        arrayList3.add(new c("edge_vibration", Boolean.toString(k9.c.p0(context2)), "BOOLEAN_SHARED_PREFERENCE"));
                    }
                    arrayList3.add(new c("edge_handler_long_press", Boolean.toString(k9.c.o0(context2)), "BOOLEAN_SHARED_PREFERENCE"));
                    if (xj.a.f25719e) {
                        arrayList3.add(new c("edge_handler_color_index", Integer.toString(t.c(context2).getInt("edge_handler_color_index", 12)), "INT_SHARED_PREFERENCE"));
                        arrayList3.add(new c("edge_handler_custom_color", Integer.toString(t.a(context2)), "INT_SHARED_PREFERENCE"));
                    }
                    ArrayList<yj.b> arrayListC = aVarB.c(2);
                    if (arrayListC.isEmpty()) {
                        string = "";
                    } else {
                        StringBuilder sb3 = null;
                        for (yj.b bVar2 : arrayListC) {
                            if (sb3 == null) {
                                sb3 = new StringBuilder();
                            } else {
                                sb3.append(";");
                            }
                            String strA = bVar2.a();
                            if (strA != null) {
                                sb3.append(strA);
                            }
                        }
                        string = sb3.toString();
                    }
                    arrayList3.add(new c("enabled_panel_list", string, "PANEL_CLASS_LIST"));
                    wk.i iVarE = wk.a.e(context2);
                    ArrayList<yj.b> arrayListC2 = aVarB.c(1);
                    j jVar = new j();
                    HashMap map = new HashMap();
                    for (yj.b bVar3 : arrayListC2) {
                        String strF = bVar3.f();
                        iVarE.getClass();
                        map.put(strF, Boolean.valueOf(uh.a.M(iVarE.f25090a, bVar3.f())));
                    }
                    arrayList3.add(new c("security_panel_shared_prefs", jVar.g(map), "SECURITY_SHARED_PREFERENCE"));
                    arrayList3.add(new c("edge_handler_width", Integer.toString(k9.c.P(context2)), "INT_SHARED_PREFERENCE"));
                    arrayList2.addAll(arrayList3);
                }
                try {
                    e.h(bVar.f7821i);
                    File fileB = new f(arrayList2).b(absolutePath2);
                    if (fileB == null || fileB.length() <= 0) {
                        i10 = 1;
                        try {
                            bVar.b(1, 3);
                            Log.e("Edge.CocktailBarBRThread", "Backup file size error");
                        } catch (IOException | NoSuchAlgorithmException | NoSuchPaddingException e11) {
                            e = e11;
                            bVar.b(i10, 3);
                            Log.e("Edge.CocktailBarBRThread", e.getMessage());
                        }
                        fileD = null;
                    } else {
                        fileD = e.d(fileB, absolutePath2 + "/encrypt_cocktailbar.xml", bVar.f7824l);
                    }
                } catch (IOException | NoSuchAlgorithmException | NoSuchPaddingException e12) {
                    e = e12;
                    i10 = 1;
                }
            } else {
                fileD = null;
            }
            if (fileD != null) {
                if (bVar.f7826n.isEmpty()) {
                    i6 = 0;
                } else {
                    i6 = 0;
                    uh.a.k(context, (Uri) bVar.f7826n.get(0), fileD);
                }
                bVar.b(i6, i6);
                return;
            }
            return;
        }
        if (i13 == 1) {
            if (arrayList.isEmpty()) {
                StringBuilder sbO2 = com.honeyspace.ui.common.parser.a.o(stringExtra);
                sbO2.append(File.separator);
                absolutePath = sbO2.toString();
                z2 = true;
            } else {
                StringBuilder sb4 = new StringBuilder();
                sb4.append(context.getDataDir().getAbsolutePath());
                String str6 = File.separator;
                sb4.append(str6);
                sb4.append("bnrTempRestore");
                sb4.append(str6);
                String string3 = sb4.toString();
                File file2 = new File(string3);
                if (!file2.exists() && !file2.mkdirs()) {
                    Log.e("Edge.BnRDocStorageAccessHelper", "Failed to make directory.");
                }
                File file3 = new File(string3);
                int i14 = 0;
                Uri uri = (Uri) bVar.f7826n.get(0);
                ArrayList arrayList4 = bVar.f7826n;
                List listSubList = arrayList4.subList(1, arrayList4.size());
                long jElapsedRealtime = SystemClock.elapsedRealtime();
                String documentId = DocumentsContract.isDocumentUri(context, uri) ? DocumentsContract.getDocumentId(uri) : DocumentsContract.getTreeDocumentId(uri);
                String absolutePath3 = file3.getAbsolutePath();
                Log.i("Edge.BnRDocStorageAccessHelper", "moveUrisToDir src " + documentId + " > dst " + absolutePath3);
                Iterator it = listSubList.iterator();
                while (it.hasNext()) {
                    Uri uri2 = (Uri) it.next();
                    if (DocumentsContract.isDocumentUri(context, uri2)) {
                        String documentId2 = DocumentsContract.getDocumentId(uri2);
                        String strReplaceFirst = documentId2.replaceFirst(documentId, absolutePath3);
                        Iterator it2 = it;
                        File file4 = new File(strReplaceFirst);
                        File parentFile = file4.getParentFile();
                        if (parentFile != null && !parentFile.exists() && !parentFile.mkdirs()) {
                            Log.e("Edge.BnRDocStorageAccessHelper", "ParentFile mkdirs failed");
                        }
                        try {
                            str = documentId;
                            try {
                                InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri2);
                                str2 = absolutePath3;
                                try {
                                    FileOutputStream fileOutputStream = new FileOutputStream(file4);
                                    try {
                                        BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStreamOpenInputStream);
                                        str3 = str3;
                                        try {
                                            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                                            try {
                                                boolean zM = uh.a.m(bufferedInputStream, bufferedOutputStream);
                                                try {
                                                    bufferedOutputStream.close();
                                                    try {
                                                        bufferedInputStream.close();
                                                        try {
                                                            fileOutputStream.close();
                                                            if (inputStreamOpenInputStream != null) {
                                                                try {
                                                                    inputStreamOpenInputStream.close();
                                                                } catch (Exception e13) {
                                                                    e = e13;
                                                                    z3 = zM;
                                                                    file3 = file3;
                                                                    Log.e("Edge.BnRDocStorageAccessHelper", "cpUriToFile : " + uri2 + " , err : " + e.toString());
                                                                }
                                                            }
                                                            z3 = zM;
                                                            file3 = file3;
                                                            Log.i("Edge.BnRDocStorageAccessHelper", "cpUriToFile result : " + z3 + " srcUri : " + uri2 + ", dstFile : " + file4.getAbsolutePath() + " " + file4.length());
                                                            try {
                                                                zDeleteDocument = DocumentsContract.deleteDocument(context.getContentResolver(), uri2);
                                                            } catch (FileNotFoundException e14) {
                                                                StringBuilder sbT = android.support.v4.media.e.t("moveUrisToDir delete FileNotFoundException [", documentId2, "] , err : ");
                                                                sbT.append(e14.toString());
                                                                Log.e("Edge.BnRDocStorageAccessHelper", sbT.toString());
                                                                zDeleteDocument = false;
                                                            }
                                                            if (z3 && zDeleteDocument) {
                                                                i14++;
                                                            }
                                                            Log.i("Edge.BnRDocStorageAccessHelper", "moveUrisToDir localFile name : " + file4.getName() + ", docId[" + documentId2 + "] > localPath[" + strReplaceFirst + "], copy[" + z3 + "], del[" + zDeleteDocument + "]");
                                                            it = it2;
                                                            documentId = str;
                                                            absolutePath3 = str2;
                                                            str3 = str3;
                                                            file3 = file3;
                                                        } catch (Throwable th5) {
                                                            th2 = th5;
                                                            file3 = file3;
                                                            z9 = zM;
                                                            try {
                                                                if (inputStreamOpenInputStream != null) {
                                                                    try {
                                                                        inputStreamOpenInputStream.close();
                                                                    } catch (Throwable th6) {
                                                                        th2.addSuppressed(th6);
                                                                    }
                                                                }
                                                                throw th2;
                                                            } catch (Exception e15) {
                                                                e = e15;
                                                                z3 = z9;
                                                                Log.e("Edge.BnRDocStorageAccessHelper", "cpUriToFile : " + uri2 + " , err : " + e.toString());
                                                                Log.i("Edge.BnRDocStorageAccessHelper", "cpUriToFile result : " + z3 + " srcUri : " + uri2 + ", dstFile : " + file4.getAbsolutePath() + " " + file4.length());
                                                                zDeleteDocument = DocumentsContract.deleteDocument(context.getContentResolver(), uri2);
                                                                if (z3) {
                                                                    i14++;
                                                                }
                                                                Log.i("Edge.BnRDocStorageAccessHelper", "moveUrisToDir localFile name : " + file4.getName() + ", docId[" + documentId2 + "] > localPath[" + strReplaceFirst + "], copy[" + z3 + "], del[" + zDeleteDocument + "]");
                                                                it = it2;
                                                                documentId = str;
                                                                absolutePath3 = str2;
                                                                str3 = str3;
                                                                file3 = file3;
                                                            }
                                                        }
                                                    } catch (Throwable th7) {
                                                        th3 = th7;
                                                        file3 = file3;
                                                        z9 = zM;
                                                        try {
                                                            try {
                                                                fileOutputStream.close();
                                                            } catch (Throwable th8) {
                                                                th3.addSuppressed(th8);
                                                            }
                                                            throw th3;
                                                        } catch (Throwable th9) {
                                                            th = th9;
                                                            th2 = th;
                                                            if (inputStreamOpenInputStream != null) {
                                                                inputStreamOpenInputStream.close();
                                                            }
                                                            throw th2;
                                                        }
                                                    }
                                                } catch (Throwable th10) {
                                                    th4 = th10;
                                                    file3 = file3;
                                                    z9 = zM;
                                                    try {
                                                        try {
                                                            bufferedInputStream.close();
                                                        } catch (Throwable th11) {
                                                            th4.addSuppressed(th11);
                                                        }
                                                        throw th4;
                                                    } catch (Throwable th12) {
                                                        th = th12;
                                                        th3 = th;
                                                        fileOutputStream.close();
                                                        throw th3;
                                                    }
                                                }
                                            } catch (Throwable th13) {
                                                try {
                                                    try {
                                                        bufferedOutputStream.close();
                                                    } catch (Throwable th14) {
                                                        th13.addSuppressed(th14);
                                                    }
                                                    throw th13;
                                                } catch (Throwable th15) {
                                                    th = th15;
                                                    z9 = false;
                                                    th4 = th;
                                                    bufferedInputStream.close();
                                                    throw th4;
                                                }
                                            }
                                        } catch (Throwable th16) {
                                            th = th16;
                                        }
                                    } catch (Throwable th17) {
                                        th = th17;
                                        str3 = str3;
                                        file3 = file3;
                                        z9 = false;
                                    }
                                } catch (Throwable th18) {
                                    th = th18;
                                    str3 = str3;
                                    file3 = file3;
                                    z9 = false;
                                }
                            } catch (Exception e16) {
                                e = e16;
                                str2 = absolutePath3;
                                z3 = false;
                                Log.e("Edge.BnRDocStorageAccessHelper", "cpUriToFile : " + uri2 + " , err : " + e.toString());
                                Log.i("Edge.BnRDocStorageAccessHelper", "cpUriToFile result : " + z3 + " srcUri : " + uri2 + ", dstFile : " + file4.getAbsolutePath() + " " + file4.length());
                                zDeleteDocument = DocumentsContract.deleteDocument(context.getContentResolver(), uri2);
                                if (z3) {
                                    i14++;
                                }
                                Log.i("Edge.BnRDocStorageAccessHelper", "moveUrisToDir localFile name : " + file4.getName() + ", docId[" + documentId2 + "] > localPath[" + strReplaceFirst + "], copy[" + z3 + "], del[" + zDeleteDocument + "]");
                                it = it2;
                                documentId = str;
                                absolutePath3 = str2;
                                str3 = str3;
                                file3 = file3;
                            }
                        } catch (Exception e17) {
                            e = e17;
                            str = documentId;
                        }
                    }
                }
                StringBuilder sbF = b3.f("moveUrisToDir done [", i14, "] files moved, time[");
                sbF.append(SystemClock.elapsedRealtime() - jElapsedRealtime);
                sbF.append("]");
                Log.i("Edge.BnRDocStorageAccessHelper", sbF.toString());
                absolutePath = file3.getAbsolutePath();
                str3 = str3;
                Log.i(str3, "restore cpCount : " + i14 + "filePath : " + absolutePath);
                z2 = true;
                bVar = this;
            }
            bVar.f7827o = z2;
            Log.i(str3, "Restore Cocktailbar Service");
            try {
                e.h(bVar.f7821i);
                File fileB2 = e.b(bVar.f7824l, absolutePath, "encrypt_cocktailbar.xml", "decrypt_cocktailbar.xml");
                File fileB3 = e.b(bVar.f7824l, absolutePath, "multi_window_tray.xml", "decrypt_multi_window_tray.xml");
                zF = fileB2 != null ? a.b(context).f(fileB2, bVar.f7827o) : false;
                if (fileB3 != null) {
                    try {
                        zF = a.b(context).e(fileB3, bVar.f7827o);
                    } catch (IOException | NoSuchAlgorithmException | NoSuchPaddingException | ParserConfigurationException | SAXException e18) {
                        e = e18;
                        Log.i(str3, "restoreCocktailBarFiles exception " + e.getMessage());
                    }
                }
            } catch (IOException | NoSuchAlgorithmException | NoSuchPaddingException | ParserConfigurationException | SAXException e19) {
                e = e19;
                zF = false;
            }
            if (zF) {
                new Handler(Looper.getMainLooper()).post(new com.honeyspace.ui.common.widget.a(24, bVar));
            } else {
                bVar.b(1, 1);
            }
        }
    }
}
