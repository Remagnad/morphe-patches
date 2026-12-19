package w8;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Looper;
import android.os.ParcelFileDescriptor;
import android.os.SystemClock;
import android.provider.DocumentsContract;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.Fragment;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.utils.BnrUtils;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import com.samsung.context.sdk.samsunganalytics.BuildConfig;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import dagger.hilt.android.components.FragmentComponent;
import dagger.hilt.android.components.ViewComponent;
import dagger.hilt.android.internal.builders.FragmentComponentBuilder;
import dagger.hilt.android.internal.builders.ViewComponentBuilder;
import dagger.internal.Preconditions;
import f3.l0;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.coroutines.Continuation;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.channels.Channel;
import kotlinx.coroutines.channels.ChannelKt;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ClosedSendChannelException;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class h0 implements j.b, FragmentComponentBuilder, ViewComponentBuilder, yl.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static h0 f24859e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f24860a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f24861b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f24862c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f24863d;

    public /* synthetic */ h0(gl.t tVar, gl.k kVar, gl.i iVar) {
        this.f24860a = tVar;
        this.f24861b = kVar;
        this.f24862c = iVar;
    }

    public static void e(Bundle bundle, String str) {
        ParcelFileDescriptor parcelFileDescriptorOpen;
        try {
            parcelFileDescriptorOpen = ParcelFileDescriptor.open(new File(str), 268435456);
            xn.s.m("Zipping logs is completed");
            xn.s.m("Zipped file size : " + parcelFileDescriptorOpen.getStatSize());
        } catch (Exception e3) {
            xn.s.o(e3.getMessage());
            parcelFileDescriptorOpen = null;
        }
        bundle.putParcelable("fileDescriptor", parcelFileDescriptorOpen);
    }

    public static String h(Context context, String str) throws Exception {
        if (TextUtils.isEmpty(str)) {
            xn.s.j0("No Log Path, You have to set LogPath to report logs");
            throw new IOException("Not found");
        }
        try {
            String str2 = context.getFilesDir().getAbsolutePath() + "/zip";
            new File(str2).mkdir();
            String str3 = str2 + "/" + (System.currentTimeMillis() + ".zip");
            uh.a.s0(str, str3);
            return str3;
        } catch (Exception e3) {
            xn.s.j0("Zipping failure");
            xn.s.j0("Exception : " + e3.getMessage());
            throw e3;
        }
    }

    public static boolean n(Context context, h0.e eVar, android.support.v4.media.u uVar, Bundle bundle) {
        try {
            if (eVar == null) {
                xn.s.j0("No Configuration");
                xn.s.j0("You have to set DiagMonConfiguration");
                return false;
            }
            Bundle bundleW = w(eVar, uVar);
            if (bundleW == null) {
                xn.s.j0("No EventObject");
                return false;
            }
            if (!gi.k.E(bundle)) {
                xn.s.j0("Invalid SR object");
                return false;
            }
            if (!gi.k.E(bundleW)) {
                xn.s.j0("Invalid ER object");
                return false;
            }
            xn.s.M("Valid SR, ER object");
            xn.s.M("Report your logs");
            xn.s.M("networkMode : " + bundle.getBoolean("wifiOnly", true));
            bundleW.putBoolean("wifiOnly", bundle.getBoolean("wifiOnly", true));
            String strH = h(context, (String) uVar.f624a);
            e(bundleW, strH);
            bm.a.c(context.getContentResolver().call(bm.a.f3906b, "event_report", "eventReport", bundleW));
            if (!strH.isEmpty()) {
                z(strH);
            }
            return true;
        } catch (NullPointerException | Exception unused) {
            return false;
        }
    }

    public static Bundle w(h0.e eVar, android.support.v4.media.u uVar) {
        Bundle bundle = new Bundle();
        try {
            bundle.putString("serviceId", (String) eVar.f12593d);
            bundle.putString("serviceVersion", (String) eVar.f12594e);
            bundle.putString("serviceDefinedKey", (String) uVar.f626c);
            bundle.putString("errorCode", (String) uVar.f627d);
            bundle.putString("errorDesc", (String) uVar.f628e);
            bundle.putString("relayClientVersion", (String) uVar.f629f);
            bundle.putString("relayClientType", (String) uVar.f630g);
            Object obj = uVar.f631h;
            String strValueOf = "";
            bundle.putString("extension", ((JSONObject) obj) == null ? "" : ((JSONObject) obj).toString());
            bundle.putString(Preferences.PREFS_KEY_DID, (String) eVar.f12596g);
            bundle.putString("serviceAgreeType", eVar.g());
            try {
                strValueOf = String.valueOf(BuildConfig.VERSION_CODE);
            } catch (Exception unused) {
            }
            bundle.putString("sdkVersion", strValueOf);
            bundle.putString("sdkType", "S");
            JSONObject jSONObject = new JSONObject();
            try {
                jSONObject.put("VM", android.support.v4.media.u.c());
                jSONObject.put("NATIVE", android.support.v4.media.u.b());
                xn.s.m(jSONObject.toString());
            } catch (JSONException unused2) {
            }
            bundle.putString("memory", jSONObject.toString());
            bundle.putString("storage", android.support.v4.media.u.a().toString());
            xn.s.m("Generated EventObject");
            return bundle;
        } catch (Exception unused3) {
            return null;
        }
    }

    public static void z(String str) {
        File file = new File(str);
        if (file.exists()) {
            if (file.delete()) {
                xn.s.m("Removed zipFile : ".concat(str));
            } else {
                xn.s.m("Couldn't removed zipFile : ".concat(str));
            }
        }
    }

    public final void A() {
        this.f24861b = null;
        this.f24862c = null;
        this.f24863d = null;
    }

    public final void B() {
        try {
            String str = (String) ((h0.e) this.f24861b).f12593d;
            String str2 = bm.a.f3905a;
            ContentResolver contentResolver = ((Context) this.f24860a).getContentResolver();
            contentResolver.call(Uri.parse(PeopleProviderUtils.PEOPLE_PROVIDER_SCHEME + ("com.sec.android.log." + str)), "update_path", (String) ((android.support.v4.media.u) this.f24863d).f624a, (Bundle) null);
        } catch (Exception e3) {
            xn.s.j0("fail to send log path: " + e3.getMessage());
        }
    }

    @Override // j.b
    public final void a(j.c cVar) {
        ((ActionMode.Callback) this.f24860a).onDestroyActionMode(p(cVar));
    }

    @Override // j.b
    public final boolean b(j.c cVar, MenuItem menuItem) {
        return ((ActionMode.Callback) this.f24860a).onActionItemClicked(p(cVar), new k.t((Context) this.f24861b, (t0.b) menuItem));
    }

    @Override // dagger.hilt.android.internal.builders.FragmentComponentBuilder
    public final FragmentComponent build() {
        Preconditions.checkBuilderRequirement((Fragment) this.f24863d, Fragment.class);
        return new gl.l((gl.t) this.f24860a, (gl.k) this.f24861b, (gl.i) this.f24862c);
    }

    @Override // j.b
    public final boolean c(j.c cVar, k.l lVar) {
        return ((ActionMode.Callback) this.f24860a).onCreateActionMode(p(cVar), r(lVar));
    }

    @Override // j.b
    public final boolean d(j.c cVar, k.l lVar) {
        return ((ActionMode.Callback) this.f24860a).onPrepareActionMode(p(cVar), r(lVar));
    }

    public final void f(int[] iArr, ValueAnimator valueAnimator) {
        oc.a aVar = new oc.a(iArr, valueAnimator);
        valueAnimator.addListener((Animator.AnimatorListener) this.f24863d);
        ((ArrayList) this.f24860a).add(aVar);
    }

    @Override // dagger.hilt.android.internal.builders.FragmentComponentBuilder
    public final FragmentComponentBuilder fragment(Fragment fragment) {
        this.f24863d = (Fragment) Preconditions.checkNotNull(fragment);
        return this;
    }

    public final void g(fm.s sVar) {
        if (sVar == null) {
            return;
        }
        if (Thread.currentThread() == Looper.getMainLooper().getThread()) {
            ((fm.i) this.f24860a).execute(new android.support.v4.media.j(14, this, sVar));
            return;
        }
        sVar.cancel(true);
        nn.x xVar = sVar.f11321j;
        if (xVar != null) {
            xVar.a();
        }
    }

    /* JADX WARN: Code duplicated, block: B:85:0x01e9  */
    /* JADX WARN: Type inference failed for: r0v26 */
    /* JADX WARN: Type inference failed for: r0v30, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r0v47 */
    public final void i(Intent intent, File file) throws Throwable {
        boolean z2;
        boolean z3;
        ?? r10;
        boolean z9;
        ArrayList arrayListT = t(intent);
        if (arrayListT.isEmpty()) {
            throw new IllegalArgumentException("copy can not find srcUris");
        }
        if (arrayListT.size() < 2) {
            throw new IllegalArgumentException("copyUrisToDir unexpected srcUris : " + arrayListT);
        }
        if (file.exists() && file.isFile()) {
            throw new IllegalArgumentException("copyUrisToDir is already exist as file dstDir : " + file);
        }
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        int i6 = 0;
        Uri uri = (Uri) arrayListT.get(0);
        List listSubList = arrayListT.subList(1, arrayListT.size());
        String documentId = DocumentsContract.isDocumentUri((Context) this.f24861b, uri) ? DocumentsContract.getDocumentId(uri) : DocumentsContract.getTreeDocumentId(uri);
        String absolutePath = file.getAbsolutePath();
        Log.i((String) this.f24860a, String.format(Locale.ENGLISH, "copyUrisToDir src[%s] > dst[%s], needDelSrc[%s]", documentId, absolutePath, Boolean.FALSE));
        Iterator it = listSubList.iterator();
        while (it.hasNext()) {
            Uri uri2 = (Uri) it.next();
            if (DocumentsContract.isDocumentUri((Context) this.f24861b, uri2)) {
                File file2 = new File(DocumentsContract.getDocumentId(uri2).replaceFirst(documentId, absolutePath));
                long jElapsedRealtime2 = SystemClock.elapsedRealtime();
                if (file2.exists() && file2.isDirectory()) {
                    throw new IllegalArgumentException("copyUriToFile is already exist as directory dstDir : " + file2);
                }
                if (!DocumentsContract.isDocumentUri((Context) this.f24861b, uri2)) {
                    throw new IllegalArgumentException(b3.e("copyUriToFile srcUri is not a DocumentUri : ", uri2));
                }
                File parentFile = file2.getParentFile();
                if (!parentFile.exists()) {
                    parentFile.mkdirs();
                }
                zh.a aVar = (zh.a) this.f24863d;
                aVar.getClass();
                try {
                    BufferedInputStream bufferedInputStream = new BufferedInputStream(((ContentResolver) aVar.f26392i).openInputStream(uri2));
                    try {
                        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(file2));
                        try {
                            aVar.f(bufferedInputStream, bufferedOutputStream);
                            try {
                                bufferedOutputStream.close();
                                try {
                                    bufferedInputStream.close();
                                    r10 = 1;
                                    absolutePath = absolutePath;
                                } catch (Exception e3) {
                                    e = e3;
                                    z3 = true;
                                    absolutePath = absolutePath;
                                    try {
                                        Log.w((String) aVar.f26391h, String.format("cpUriToFile srcUri[%s], dstFile[%s]", uri2, file2), e);
                                        if (!z3 && file2.length() <= 0) {
                                            file2.delete();
                                            Log.w((String) aVar.f26391h, String.format(Locale.ENGLISH, "cpUriToFile seems not a files srcUri[%s]", uri2));
                                        }
                                        r10 = z3;
                                    } catch (Throwable th2) {
                                        th = th2;
                                        z2 = z3;
                                        if (!z2 && file2.length() <= 0) {
                                            file2.delete();
                                            Log.w((String) aVar.f26391h, String.format(Locale.ENGLISH, "cpUriToFile seems not a files srcUri[%s]", uri2));
                                        }
                                        throw th;
                                    }
                                } catch (Throwable th3) {
                                    th = th3;
                                    z2 = true;
                                    if (!z2) {
                                        file2.delete();
                                        Log.w((String) aVar.f26391h, String.format(Locale.ENGLISH, "cpUriToFile seems not a files srcUri[%s]", uri2));
                                    }
                                    throw th;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                z9 = true;
                                absolutePath = absolutePath;
                                Throwable th5 = th;
                                try {
                                    bufferedInputStream.close();
                                } catch (Throwable th6) {
                                    try {
                                        th5.addSuppressed(th6);
                                    } catch (Exception e10) {
                                        e = e10;
                                        z3 = z9;
                                        Log.w((String) aVar.f26391h, String.format("cpUriToFile srcUri[%s], dstFile[%s]", uri2, file2), e);
                                        if (!z3) {
                                            file2.delete();
                                            Log.w((String) aVar.f26391h, String.format(Locale.ENGLISH, "cpUriToFile seems not a files srcUri[%s]", uri2));
                                        }
                                        r10 = z3;
                                        String str = (String) aVar.f26391h;
                                        Locale locale = Locale.ENGLISH;
                                        Log.v(str, String.format(locale, "cpUriToFile result[%s], srcUri[%s], dstFile[%s][%s]", Boolean.valueOf((boolean) r10), uri2, file2, Long.valueOf(file2.length())));
                                        Log.i((String) this.f24860a, String.format(locale, "copyUriToFile file srcUri[%s] > dstFile[%s], copyRes[%b], delRes[%b], time[%d]", uri2, file2, Boolean.valueOf((boolean) r10), Boolean.FALSE, Long.valueOf(SystemClock.elapsedRealtime() - jElapsedRealtime2)));
                                        i6 += r10;
                                        absolutePath = absolutePath;
                                        it = it;
                                    } catch (Throwable th7) {
                                        th = th7;
                                        z2 = z9;
                                        if (!z2) {
                                            file2.delete();
                                            Log.w((String) aVar.f26391h, String.format(Locale.ENGLISH, "cpUriToFile seems not a files srcUri[%s]", uri2));
                                        }
                                        throw th;
                                    }
                                }
                                throw th5;
                            }
                        } catch (Throwable th8) {
                            try {
                                try {
                                    bufferedOutputStream.close();
                                } catch (Throwable th9) {
                                    th8.addSuppressed(th9);
                                }
                                throw th8;
                            } catch (Throwable th10) {
                                th = th10;
                                z9 = false;
                                Throwable th11 = th;
                                bufferedInputStream.close();
                                throw th11;
                            }
                        }
                    } catch (Throwable th12) {
                        th = th12;
                    }
                } catch (Exception e11) {
                    e = e11;
                    absolutePath = absolutePath;
                    z3 = false;
                } catch (Throwable th13) {
                    th = th13;
                    z2 = false;
                }
                String str2 = (String) aVar.f26391h;
                Locale locale2 = Locale.ENGLISH;
                Log.v(str2, String.format(locale2, "cpUriToFile result[%s], srcUri[%s], dstFile[%s][%s]", Boolean.valueOf((boolean) r10), uri2, file2, Long.valueOf(file2.length())));
                Log.i((String) this.f24860a, String.format(locale2, "copyUriToFile file srcUri[%s] > dstFile[%s], copyRes[%b], delRes[%b], time[%d]", uri2, file2, Boolean.valueOf((boolean) r10), Boolean.FALSE, Long.valueOf(SystemClock.elapsedRealtime() - jElapsedRealtime2)));
                i6 += r10;
            } else {
                absolutePath = absolutePath;
                it = it;
            }
            absolutePath = absolutePath;
            it = it;
        }
        Log.i((String) this.f24860a, String.format(Locale.ENGLISH, "copyUrisToDir done copied[%d], deleted[%d], time[%d]", Integer.valueOf(i6), 0, Long.valueOf(SystemClock.elapsedRealtime() - jElapsedRealtime)));
    }

    public final int j(Uri uri, File file) throws IOException {
        if (file == null || !file.exists()) {
            throw new IllegalArgumentException("copy invalid srcFile : " + file);
        }
        if (uri == null) {
            throw new IllegalArgumentException(b3.e("copy invalid dstDirUri : ", uri));
        }
        if (file.isDirectory()) {
            Uri uriK = k(uri, file.getName(), "vnd.android.document/directory");
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null) {
                return 0;
            }
            int iJ = 0;
            for (File file2 : fileArrListFiles) {
                iJ += j(uriK, file2);
            }
            return iJ;
        }
        Uri uriK2 = k(uri, file.getName(), null);
        if (!file.exists() || !file.isFile()) {
            throw new IllegalArgumentException("copyFileToFileUri not exist or not a File srcFile : " + file);
        }
        if (uriK2 == null) {
            throw new IllegalArgumentException(b3.e("copyFileToFileUri invalid dstFileUri : ", uriK2));
        }
        try {
            BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(((ContentResolver) this.f24862c).openOutputStream(uriK2));
            try {
                boolean zE = ((zh.a) this.f24863d).e(file, bufferedOutputStream);
                bufferedOutputStream.close();
                Log.i((String) this.f24860a, String.format(Locale.ENGLISH, "copyFileToFileUri src[%s], dst[%s], needDelSrc[%b], delRes[%b]", file, uriK2, Boolean.FALSE, false));
                return 0 + (zE ? 1 : 0);
            } catch (Throwable th2) {
                try {
                    bufferedOutputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (IOException e3) {
            String str = String.format(Locale.ENGLISH, "copyFileToFileUri src[%s], dst[%s]", file, uriK2);
            Log.w((String) this.f24860a, str, e3);
            throw new IOException(str, e3);
        }
    }

    public final Uri k(Uri uri, String str, String str2) {
        Uri uriCreateDocument;
        try {
            uriCreateDocument = DocumentsContract.createDocument((ContentResolver) this.f24862c, uri, str2, str);
        } catch (Exception e3) {
            Log.e((String) this.f24860a, "createFile : " + str, e3);
            uriCreateDocument = null;
        }
        Log.i((String) this.f24860a, String.format("createFile : %s, Document Uri : %s, Created directory Uri : %s", str, uri, uriCreateDocument));
        return uriCreateDocument;
    }

    public final void l(Object obj, ArrayList arrayList, HashSet hashSet) {
        if (arrayList.contains(obj)) {
            return;
        }
        if (hashSet.contains(obj)) {
            throw new RuntimeException("This graph contains cyclic dependencies");
        }
        hashSet.add(obj);
        ArrayList arrayList2 = (ArrayList) ((androidx.collection.k) this.f24861b).get(obj);
        if (arrayList2 != null) {
            int size = arrayList2.size();
            for (int i6 = 0; i6 < size; i6++) {
                l(arrayList2.get(i6), arrayList, hashSet);
            }
        }
        hashSet.remove(obj);
        arrayList.add(obj);
    }

    public final boolean m(Context context, h0.e eVar, android.support.v4.media.u uVar) {
        boolean z2;
        try {
            if (!gi.k.D(eVar)) {
                xn.s.j0("Invalid DiagMonConfiguration");
                return false;
            }
            if (TextUtils.isEmpty((String) uVar.f627d)) {
                xn.s.j0("No Result code - you have to set");
                z2 = false;
            } else {
                z2 = true;
            }
            if (!z2) {
                xn.s.j0("Invalid EventBuilder");
                return false;
            }
            xn.s.m("Valid EventBuilder");
            B();
            context.sendBroadcast(x(context, eVar, uVar));
            xn.s.m("Report your logs");
            return true;
        } catch (NullPointerException | Exception unused) {
            return false;
        }
    }

    public final void o(String str, r6.c cVar) {
        synchronized (this.f24861b) {
            fm.s sVar = (fm.s) this.f24863d;
            if (fm.s.f11311n >= 0) {
                str = Uri.parse(str).buildUpon().appendQueryParameter("lr_rtt", String.valueOf(fm.s.f11311n)).build().toString();
                fm.s.f11311n = -1L;
            }
            fm.s sVar2 = new fm.s(str, null, cVar, false);
            this.f24863d = sVar2;
            sVar2.executeOnExecutor((fm.i) this.f24860a, new Void[0]);
            g(sVar);
        }
    }

    @Override // yl.b
    public final int onFinish() {
        return 0;
    }

    public final j.h p(j.c cVar) {
        int size = ((ArrayList) this.f24862c).size();
        for (int i6 = 0; i6 < size; i6++) {
            j.h hVar = (j.h) ((ArrayList) this.f24862c).get(i6);
            if (hVar != null && hVar.f14659b == cVar) {
                return hVar;
            }
        }
        j.h hVar2 = new j.h((Context) this.f24861b, cVar);
        ((ArrayList) this.f24862c).add(hVar2);
        return hVar2;
    }

    public final Object q(Continuation continuation) {
        l0 l0VarY = l0.Y(0, "SELECT * FROM space");
        return gi.k.v((f3.d0) this.f24860a, new CancellationSignal(), new g0(this, l0VarY, 0), continuation);
    }

    public final Menu r(k.l lVar) {
        Menu menu = (Menu) ((androidx.collection.k) this.f24863d).get(lVar);
        if (menu != null) {
            return menu;
        }
        k.c0 c0Var = new k.c0((Context) this.f24861b, lVar);
        ((androidx.collection.k) this.f24863d).put(lVar, c0Var);
        return c0Var;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0035 A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:22:0x003b A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:24:0x0045 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x0047  */
    /* JADX WARN: Code duplicated, block: B:27:0x004a A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:28:0x0055 A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x006a A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:30:0x0080 A[Catch: Exception -> 0x008b, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:32:0x0087 A[Catch: Exception -> 0x008b, TRY_LEAVE, TryCatch #0 {Exception -> 0x008b, blocks: (B:3:0x0002, B:6:0x0009, B:20:0x0035, B:22:0x003b, B:27:0x004a, B:32:0x0087, B:28:0x0055, B:29:0x006a, B:30:0x0080, B:9:0x001a, B:12:0x0026, B:15:0x002d), top: B:37:0x0002 }] */
    /* JADX WARN: Code duplicated, block: B:38:? A[RETURN, SYNTHETIC] */
    @Override // yl.b
    public final void run() {
        File[] fileArrListFiles;
        boolean z2;
        int iA;
        try {
            if (bm.a.b()) {
                return;
            }
            String str = (String) ((android.support.v4.media.u) this.f24863d).f624a;
            boolean zM = false;
            if (!TextUtils.isEmpty(str)) {
                File file = new File(str);
                if (file.isDirectory() && (fileArrListFiles = file.listFiles()) != null && fileArrListFiles.length >= 1) {
                    z2 = true;
                }
                if (!z2) {
                    xn.s.j0("You have to properly set LogPath");
                    return;
                }
                iA = bm.a.a((Context) this.f24860a);
                if (iA != 0) {
                    xn.s.j0("not installed");
                } else if (iA != 1) {
                    xn.s.m("LEGACY DMA");
                    zM = m((Context) this.f24860a, (h0.e) this.f24861b, (android.support.v4.media.u) this.f24863d);
                } else if (iA != 2) {
                    xn.s.j0("Exceptional case");
                    xn.s.j0("customEventReport is aborted");
                } else {
                    zM = n((Context) this.f24860a, (h0.e) this.f24861b, (android.support.v4.media.u) this.f24863d, (Bundle) this.f24862c);
                }
                if (zM) {
                }
                xn.s.j0("failed to customEventReport");
            }
            z2 = false;
            if (!z2) {
                xn.s.j0("You have to properly set LogPath");
                return;
            }
            iA = bm.a.a((Context) this.f24860a);
            if (iA != 0) {
                xn.s.j0("not installed");
            } else if (iA != 1) {
                xn.s.m("LEGACY DMA");
                zM = m((Context) this.f24860a, (h0.e) this.f24861b, (android.support.v4.media.u) this.f24863d);
            } else if (iA != 2) {
                xn.s.j0("Exceptional case");
                xn.s.j0("customEventReport is aborted");
            } else {
                zM = n((Context) this.f24860a, (h0.e) this.f24861b, (android.support.v4.media.u) this.f24863d, (Bundle) this.f24862c);
            }
            if (zM) {
                xn.s.j0("failed to customEventReport");
            }
        } catch (Exception e3) {
            xn.s.j0("failed to customEventReport" + e3);
        }
    }

    public final String s() {
        return (String) this.f24860a;
    }

    public final ArrayList t(Intent intent) {
        String stringExtra;
        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra(BnrUtils.KEY_SAVE_PATH_URIS);
        if ((stringArrayListExtra == null || stringArrayListExtra.isEmpty()) && (stringExtra = intent.getStringExtra("SAVE_URIS_FILE")) != null) {
            stringArrayListExtra = new ArrayList<>();
            try {
                JSONArray jSONArray = new JSONObject(((zh.a) this.f24863d).g(Uri.parse(stringExtra))).getJSONArray("dataList");
                for (int i6 = 0; i6 < jSONArray.length(); i6++) {
                    try {
                        stringArrayListExtra.add(jSONArray.getJSONObject(i6).getString("docUri"));
                    } catch (Exception e3) {
                        Log.e((String) this.f24860a, "getPathUris", e3);
                    }
                }
            } catch (Exception e10) {
                Log.e((String) this.f24860a, "getPathUris", e10);
            }
        }
        if (stringArrayListExtra == null || stringArrayListExtra.isEmpty()) {
            throw new IllegalArgumentException("getPathUris can't find uri info");
        }
        ArrayList arrayList = new ArrayList(stringArrayListExtra.size());
        for (String str : stringArrayListExtra) {
            arrayList.add(Uri.parse(str));
            Log.v((String) this.f24860a, String.format("getPathUris [%s]", str));
        }
        Log.i((String) this.f24860a, String.format("getPathUris [%d]", Integer.valueOf(arrayList.size())));
        return arrayList;
    }

    public final String u() {
        ArrayList arrayList = new ArrayList();
        if (!TextUtils.isEmpty((String) this.f24863d)) {
            arrayList.add((String) this.f24863d);
        }
        arrayList.add(((String) this.f24862c) + Uri.encode("chromecast"));
        return com.honeyspace.ui.common.parser.a.j((String) this.f24861b, TextUtils.join(ItemKt.OLD_DELIMITER_USER_ID, arrayList));
    }

    public final boolean v(String str) {
        Object obj = this.f24861b;
        if (((String) obj) == null) {
            this.f24861b = str;
            return false;
        }
        if (str.equals((String) obj)) {
            return true;
        }
        Object obj2 = this.f24862c;
        if (((String) obj2) == null) {
            this.f24862c = str;
            return false;
        }
        if (str.equals((String) obj2)) {
            return true;
        }
        if (((HashSet) this.f24863d) == null) {
            HashSet hashSet = new HashSet(16);
            this.f24863d = hashSet;
            hashSet.add((String) this.f24861b);
            ((HashSet) this.f24863d).add((String) this.f24862c);
        }
        return !((HashSet) this.f24863d).add(str);
    }

    @Override // dagger.hilt.android.internal.builders.ViewComponentBuilder
    public final ViewComponentBuilder view(View view) {
        this.f24863d = (View) Preconditions.checkNotNull(view);
        return this;
    }

    public final Intent x(Context context, h0.e eVar, android.support.v4.media.u uVar) {
        String strValueOf;
        JSONObject jSONObject = new JSONObject();
        Intent intent = context.getApplicationInfo().uid == 1000 ? new Intent("com.sec.android.diagmonagent.intent.REPORT_ERROR_V2") : new Intent("com.sec.android.diagmonagent.intent.REPORT_ERROR_APP");
        Bundle bundle = new Bundle();
        intent.addFlags(32);
        bundle.putBundle("DiagMon", new Bundle());
        bundle.getBundle("DiagMon").putBundle("CFailLogUpload", new Bundle());
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").putString("ServiceID", (String) eVar.f12593d);
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").putBundle("Ext", new Bundle());
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("ClientV", k9.a.O(context));
        if (!TextUtils.isEmpty((String) uVar.f630g)) {
            bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("RelayClient", (String) uVar.f630g);
        }
        if (!TextUtils.isEmpty((String) uVar.f629f)) {
            bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("RelayClientV", (String) uVar.f629f);
        }
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("UiMode", "0");
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("ResultCode", (String) uVar.f627d);
        if (!TextUtils.isEmpty((String) uVar.f626c)) {
            bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("EventID", (String) uVar.f626c);
        }
        try {
            jSONObject.put("SasdkV", "6.05.062");
            String str = bm.a.f3905a;
            try {
                strValueOf = String.valueOf(BuildConfig.VERSION_CODE);
            } catch (Exception unused) {
                strValueOf = "";
            }
            jSONObject.put("SdkV", strValueOf);
            jSONObject.put("TrackingID", (String) eVar.f12597h);
            jSONObject.put("Description", (String) uVar.f628e);
        } catch (JSONException e3) {
            xn.s.o(e3.getMessage());
        }
        bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("Description", jSONObject.toString());
        if (((Bundle) this.f24862c).getBoolean("wifiOnly", true)) {
            bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("WifiOnlyFeature", "1");
        } else {
            bundle.getBundle("DiagMon").getBundle("CFailLogUpload").getBundle("Ext").putString("WifiOnlyFeature", "0");
        }
        intent.putExtra("uploadMO", bundle);
        intent.setFlags(32);
        xn.s.M("EventObject is generated");
        return intent;
    }

    public final void y(g1.p pVar) throws Throwable {
        Object objMo204trySendJP2dKIU = ((Channel) this.f24862c).mo204trySendJP2dKIU(pVar);
        if (objMo204trySendJP2dKIU instanceof ChannelResult.Closed) {
            Throwable thM213exceptionOrNullimpl = ChannelResult.m213exceptionOrNullimpl(objMo204trySendJP2dKIU);
            if (thM213exceptionOrNullimpl != null) {
                throw thM213exceptionOrNullimpl;
            }
            throw new ClosedSendChannelException("Channel was closed normally");
        }
        if (!ChannelResult.m219isSuccessimpl(objMo204trySendJP2dKIU)) {
            throw new IllegalStateException("Check failed.".toString());
        }
        if (((AtomicInteger) this.f24863d).getAndIncrement() == 0) {
            BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f24860a, null, null, new g1.m(this, null), 3, null);
        }
    }

    public /* synthetic */ h0(Object obj, Object obj2, Object obj3, Object obj4) {
        this.f24860a = obj;
        this.f24861b = obj2;
        this.f24862c = obj3;
        this.f24863d = obj4;
    }

    public h0(CoroutineScope coroutineScope, androidx.compose.ui.platform.e eVar, g1.s sVar) {
        g1.r rVar = g1.r.f11522h;
        this.f24860a = coroutineScope;
        this.f24861b = sVar;
        this.f24862c = ChannelKt.Channel$default(Integer.MAX_VALUE, null, null, 6, null);
        int i6 = 0;
        this.f24863d = new AtomicInteger(0);
        Job job = (Job) ((CoroutineScope) this.f24860a).getCoroutineContext().get(Job.Key);
        if (job == null) {
            return;
        }
        job.invokeOnCompletion(new g1.l(eVar, this, i6, rVar));
    }

    @Override // dagger.hilt.android.internal.builders.ViewComponentBuilder
    /* JADX INFO: renamed from: build, reason: collision with other method in class */
    public final ViewComponent mo262build() {
        Preconditions.checkBuilderRequirement((View) this.f24863d, View.class);
        return new gl.u();
    }

    public h0(MutableLiveData mutableLiveData, MutableLiveData mutableLiveData2, String str) {
        this.f24860a = mutableLiveData;
        this.f24861b = mutableLiveData2;
        this.f24862c = str;
        this.f24863d = new MutableLiveData("");
    }

    public h0(String str, String str2) {
        gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.f24860a = str;
        this.f24861b = "https://www.google.com/search?";
        this.f24862c = "q=";
        this.f24863d = str2;
    }

    public h0(int i6) {
        if (i6 == 4) {
            this.f24860a = new e0.f(10, 1);
            this.f24861b = new androidx.collection.k();
            this.f24862c = new ArrayList();
            this.f24863d = new HashSet();
            return;
        }
        int i10 = 8;
        if (i6 == 8) {
            this.f24860a = new androidx.collection.b();
            this.f24861b = new SparseArray();
            this.f24862c = new androidx.collection.d();
            this.f24863d = new androidx.collection.b();
            return;
        }
        if (i6 == 11) {
            this.f24860a = new ArrayList();
            this.f24861b = null;
            this.f24862c = null;
            this.f24863d = new androidx.appcompat.widget.e(i10, this);
            return;
        }
        if (i6 == 22) {
            this.f24860a = new fm.i();
            this.f24861b = new Object();
        } else if (i6 != 23) {
            this.f24860a = new e0.f(256, 0);
            this.f24861b = new e0.f(256, 0);
            this.f24862c = new e0.f(256, 0);
            this.f24863d = new e0.i[32];
        }
    }

    public h0(Object obj) {
        this.f24860a = obj;
    }

    public h0(f3.d0 d0Var) {
        this.f24860a = d0Var;
        this.f24861b = new e(this, d0Var, 2);
        this.f24862c = new e0(d0Var, 0);
        this.f24863d = new e0(d0Var, 1);
    }

    public h0(h0.e eVar, Bundle bundle, android.support.v4.media.u uVar) {
        this.f24860a = (Context) eVar.f12592c;
        this.f24861b = eVar;
        this.f24862c = bundle;
        this.f24863d = uVar;
    }

    public h0(Context context) {
        this.f24861b = context;
        this.f24862c = context.getContentResolver();
        this.f24860a = k9.c.t0().concat(h0.class.getSimpleName());
        this.f24863d = new zh.a((ContentResolver) this.f24862c);
        Log.i((String) this.f24860a, String.format(Locale.ENGLISH, "FileShareHelper versionName[%s], versionCode[%d]", "20220525_01", 4));
    }

    public h0(Context context, fm.b bVar, fm.h hVar) {
        this.f24860a = new h0[b3.i(3).length];
        this.f24863d = context.getApplicationContext();
        this.f24861b = bVar;
        this.f24862c = hVar;
        for (int i6 : b3.i(3)) {
            ((h0[]) this.f24860a)[b3.g(i6)] = new h0(22);
        }
    }

    public h0(Typeface typeface, k1.b bVar) {
        int i6;
        int i10;
        this.f24863d = typeface;
        this.f24860a = bVar;
        this.f24862c = new androidx.emoji2.text.t(1024);
        k1.b bVar2 = (k1.b) this.f24860a;
        int iA = bVar2.a(6);
        if (iA != 0) {
            int i11 = iA + bVar2.f16021a;
            i6 = bVar2.f16022b.getInt(bVar2.f16022b.getInt(i11) + i11);
        } else {
            i6 = 0;
        }
        this.f24861b = new char[i6 * 2];
        k1.b bVar3 = (k1.b) this.f24860a;
        int iA2 = bVar3.a(6);
        if (iA2 != 0) {
            int i12 = iA2 + bVar3.f16021a;
            i10 = bVar3.f16022b.getInt(bVar3.f16022b.getInt(i12) + i12);
        } else {
            i10 = 0;
        }
        for (int i13 = 0; i13 < i10; i13++) {
            androidx.emoji2.text.o oVar = new androidx.emoji2.text.o(this, i13);
            k1.a aVarC = oVar.c();
            int iA3 = aVarC.a(4);
            Character.toChars(iA3 != 0 ? aVarC.f16022b.getInt(iA3 + aVarC.f16021a) : 0, (char[]) this.f24861b, i13 * 2);
            k9.a.i(oVar.b() > 0, "invalid metadata codepoint length");
            ((androidx.emoji2.text.t) this.f24862c).a(oVar, 0, oVar.b() - 1);
        }
    }

    public h0(Context context, ActionMode.Callback callback) {
        this.f24861b = context;
        this.f24860a = callback;
        this.f24862c = new ArrayList();
        this.f24863d = new androidx.collection.k();
    }
}
