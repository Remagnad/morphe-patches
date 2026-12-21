package com.android.thememanager.activity;

import android.accounts.Account;
import android.accounts.AccountManager;
import android.app.Activity;
import android.app.ProgressDialog;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.text.TextUtils;
import android.util.Log;
import android.widget.TextView;
import android.widget.Toast;
import androidx.lifecycle.k0;
import com.android.thememanager.R;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.resource.ResourceHelper;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.resource.model.ApplyThemeInfo;
import com.android.thememanager.basemodule.resource.model.RelatedResource;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.i2;
import com.android.thememanager.basemodule.utils.j0;
import com.android.thememanager.basemodule.utils.z0;
import com.android.thememanager.basemodule.utils.z1;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.google.firebase.sessions.settings.RemoteSettings;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.memory.tracer.scan.ScanTracer;
import com.miui.miapm.record.EventRecorder;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.ref.SoftReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;
import miui.util.DeviceUtils;

/* JADX INFO: loaded from: classes2.dex */
public class ApplyThemeForScreenshot extends Activity implements ThemeResourceConstants {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f35413g = "snapshot";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f35414h = "RestoreFromConfigurationChange";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final boolean f35415i = false;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    private static final String f35416j = "default";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final String f35417k = "theme_file_path";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f35418l = "theme_apply_flags";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f35419m = "theme_remove_flags";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f35420n = "api_called_from";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f35421o = "ver2_step";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f35422p = "ver2_step_init";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f35423q = "ver2_step_apply";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static String f35424r;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f35425a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private TextView f35426b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f35427c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f35428d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Set<String> f35429e = new HashSet();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f35430f;

    class a extends d {
        a() {
            super();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.activity.ApplyThemeForScreenshot.d, android.os.AsyncTask
        /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Integer num) {
            MethodRecorder.i(14991);
            super.onPostExecute(num);
            Intent intent = new Intent();
            intent.putExtra("init_result", num.intValue());
            ApplyThemeForScreenshot.this.setResult(-1, intent);
            ApplyThemeForScreenshot.this.finish();
            MethodRecorder.o(14991);
        }
    }

    class b extends com.android.thememanager.util.f {

        /* JADX INFO: renamed from: u, reason: collision with root package name */
        final /* synthetic */ Resource f35432u;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        b(Context context, ResourceContext resourceContext, Resource resource, ApplyThemeInfo applyThemeInfo, k0 k0Var, Resource resource2) {
            super(context, resourceContext, resource, applyThemeInfo, k0Var);
            this.f35432u = resource2;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.util.f, android.os.AsyncTask
        /* JADX INFO: renamed from: B */
        public void onPostExecute(String str) {
            long jO;
            MethodRecorder.i(15020);
            super.onPostExecute(str);
            Intent intent = new Intent();
            Bundle bundle = new Bundle();
            int localPlatform = this.f35432u.getLocalPlatform();
            if ("theme".equals(ApplyThemeForScreenshot.this.f35428d)) {
                Iterator<RelatedResource> it = this.f35432u.getSubResources().iterator();
                jO = 0;
                while (it.hasNext()) {
                    String resourceCode = it.next().getResourceCode();
                    if (!ApplyThemeForScreenshot.this.f35429e.contains(resourceCode) && z1.z(localPlatform, resourceCode)) {
                        jO |= com.android.thememanager.basemodule.utils.e.o(com.android.thememanager.basemodule.utils.e.s(resourceCode));
                    }
                }
            } else {
                jO = "lockstyle".equals(ApplyThemeForScreenshot.this.f35428d) ? 4100L : com.android.thememanager.basemodule.utils.e.o(ApplyThemeForScreenshot.this.f35428d);
            }
            bundle.putLong(a3.e.P8, jO);
            bundle.putString("path", ApplyThemeForScreenshot.this.f35427c);
            bundle.putString("title", this.f35432u.getLocalInfo().getTitle());
            bundle.putString("author", this.f35432u.getLocalInfo().getAuthor());
            bundle.putString("version", this.f35432u.getLocalInfo().getVersion());
            bundle.putString(a3.e.f360o4, String.valueOf(localPlatform));
            intent.putExtras(bundle);
            ApplyThemeForScreenshot.this.setResult(-1, intent);
            ApplyThemeForScreenshot.this.finish();
            MethodRecorder.o(15020);
        }
    }

    private static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f35434a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f35435b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private String f35436c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private String f35437d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private String f35438e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private String f35439f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private boolean f35440g;

        public c(String str) {
            if (TextUtils.isEmpty(str) || !str.startsWith("/sdcard") || !str.endsWith(".mtz")) {
                Log.d(ApplyThemeForScreenshot.f35413g, "chownMtz2Theme mtzPath error. path=" + str);
                return;
            }
            String strSubstring = str.substring(str.lastIndexOf(RemoteSettings.f78376i) + 1);
            this.f35434a = strSubstring;
            this.f35435b = strSubstring.substring(0, strSubstring.lastIndexOf(".mtz"));
            this.f35436c = str.substring(8, str.lastIndexOf(this.f35434a) - 1);
            this.f35437d = str.substring(7);
            this.f35438e = Environment.getExternalStorageDirectory() + this.f35437d;
            this.f35439f = Environment.getExternalStorageDirectory() + RemoteSettings.f78376i + this.f35436c;
            this.f35440g = true;
        }

        public String c() {
            MethodRecorder.i(14995);
            String str = this.f35434a;
            MethodRecorder.o(14995);
            return str;
        }

        public String d() {
            MethodRecorder.i(14998);
            String str = this.f35437d;
            MethodRecorder.o(14998);
            return str;
        }

        public String e() {
            MethodRecorder.i(14999);
            String str = this.f35438e;
            MethodRecorder.o(14999);
            return str;
        }

        public String f() {
            MethodRecorder.i(14997);
            String str = this.f35436c;
            MethodRecorder.o(14997);
            return str;
        }

        public String g() {
            MethodRecorder.i(ScanTracer.f102528o);
            String str = this.f35439f;
            MethodRecorder.o(ScanTracer.f102528o);
            return str;
        }

        public String h() {
            MethodRecorder.i(14996);
            String str = this.f35435b;
            MethodRecorder.o(14996);
            return str;
        }

        public boolean i() {
            MethodRecorder.i(14994);
            boolean z10 = this.f35440g;
            MethodRecorder.o(14994);
            return z10;
        }
    }

    private class d extends AsyncTask<String, Void, Integer> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final int f35441b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final int f35442c = -1;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final int f35443d = -2;

        private String a(String str) {
            MethodRecorder.i(15026);
            if (TextUtils.isEmpty(str) || !str.startsWith("/sdcard") || !str.endsWith(".mtz")) {
                Log.d(ApplyThemeForScreenshot.f35413g, "chownMtz2Theme mtzPath error. path=" + str);
                MethodRecorder.o(15026);
                return null;
            }
            try {
                String strSubstring = str.substring(str.lastIndexOf(RemoteSettings.f78376i) + 1);
                String strSubstring2 = strSubstring.substring(0, strSubstring.lastIndexOf(".mtz"));
                String strSubstring3 = str.substring(8, str.lastIndexOf(strSubstring) - 1);
                String str2 = Environment.getExternalStorageDirectory() + str.substring(7);
                Uri contentUri = MediaStore.Files.getContentUri("external");
                ContentValues contentValues = new ContentValues();
                contentValues.put("title", strSubstring2);
                contentValues.put("_display_name", strSubstring);
                contentValues.put("relative_path", strSubstring3);
                contentValues.put("_data", str2);
                contentValues.put("is_download", (Integer) 1);
                contentValues.put(com.android.thememanager.basemodule.utils.wallpaper.c0.Y, "application/octet-stream");
                contentValues.put("owner_package_name", "com.android.thememanager");
                String string = b3.a.b().getContentResolver().insert(contentUri, contentValues).toString();
                MethodRecorder.o(15026);
                return string;
            } catch (Exception e10) {
                Log.d(ApplyThemeForScreenshot.f35413g, "chownMtz2Theme filed.", e10);
                MethodRecorder.o(15026);
                return null;
            }
        }

        private void b() {
            MethodRecorder.i(15025);
            Log.d(ApplyThemeForScreenshot.f35413g, "clearThemeDataFromFile count=" + b3.a.b().getContentResolver().delete(MediaStore.Files.getContentUri("external"), "(owner_package_name LIKE 'com.android.thememanager' )", null));
            MethodRecorder.o(15025);
        }

        private boolean d(String str) {
            MethodRecorder.i(15027);
            try {
                Cursor cursorQuery = b3.a.b().getContentResolver().query(MediaStore.Files.getContentUri("external"), null, "(owner_package_name LIKE '%com.android.themamanager%' OR _display_name LIKE '" + str + "%.mtz' )", null, null);
                int count = cursorQuery.getCount();
                Log.d(ApplyThemeForScreenshot.f35413g, "mtzNameChangedAfterInsertDB. count=" + count);
                cursorQuery.close();
                boolean z10 = count > 1;
                MethodRecorder.o(15027);
                return z10;
            } catch (Exception e10) {
                Log.e(ApplyThemeForScreenshot.f35413g, "query count=" + e10);
                MethodRecorder.o(15027);
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public Integer doInBackground(String... strArr) {
            MethodRecorder.i(15024);
            if (!TextUtils.equals(ApplyThemeForScreenshot.f35422p, strArr[1])) {
                MethodRecorder.o(15024);
                return -1;
            }
            c cVar = new c(strArr[0]);
            if (!cVar.i()) {
                MethodRecorder.o(15024);
                return -1;
            }
            MediaScannerConnection.scanFile(b3.a.b(), new String[]{cVar.f35438e}, null, null);
            o3.i.C(cVar.g());
            b();
            String strA = a(strArr[0]);
            if (d(cVar.f35435b)) {
                MethodRecorder.o(15024);
                return -2;
            }
            Log.e(ApplyThemeForScreenshot.f35413g, "chownMtz2Theme success. uriString=" + strA);
            MethodRecorder.o(15024);
            return 0;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: e */
        public void onPostExecute(Integer num) {
            MethodRecorder.i(15028);
            if (num.intValue() == -2) {
                Toast.makeText(ApplyThemeForScreenshot.this, "应用错误，请更换文件名", 0).show();
            } else if (num.intValue() == -1) {
                Toast.makeText(ApplyThemeForScreenshot.this, "应用失败，路径错误", 0).show();
            } else {
                Toast.makeText(ApplyThemeForScreenshot.this, "可以按当前路径push文件了", 0).show();
            }
            MethodRecorder.o(15028);
        }

        private d() {
        }
    }

    private static final class e extends g {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Uri f35445c;

        public e(ApplyThemeForScreenshot applyThemeForScreenshot, Uri uri) {
            super(applyThemeForScreenshot);
            this.f35445c = uri;
        }

        /* JADX WARN: Code restructure failed: missing block: B:35:0x00d5, code lost:
        
            r14 = th;
         */
        /* JADX WARN: Code restructure failed: missing block: B:37:0x00d7, code lost:
        
            r14 = e;
         */
        /* JADX WARN: Code restructure failed: missing block: B:38:0x00d8, code lost:
        
            r13 = null;
         */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        private java.lang.String c(android.net.Uri r13, java.lang.String r14) throws java.lang.Throwable {
            /*
                Method dump skipped, instruction units count: 264
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.android.thememanager.activity.ApplyThemeForScreenshot.e.c(android.net.Uri, java.lang.String):java.lang.String");
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.activity.ApplyThemeForScreenshot.g, android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Resource doInBackground(String... strArr) throws Throwable {
            MethodRecorder.i(14986);
            Resource resourceDoInBackground = super.doInBackground(c(this.f35445c, strArr[0]), strArr[1]);
            MethodRecorder.o(14986);
            return resourceDoInBackground;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.activity.ApplyThemeForScreenshot.g, android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Resource resource) {
            MethodRecorder.i(14987);
            super.onPostExecute(resource);
            MethodRecorder.o(14987);
        }
    }

    private static final class f extends g {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f35446c = "/sdcard/Android/data/com.android.thememanager/files/snapshot/tmp.mtz";

        public f(ApplyThemeForScreenshot applyThemeForScreenshot) {
            super(applyThemeForScreenshot);
        }

        private boolean c(String str) {
            MethodRecorder.i(15002);
            try {
                File file = new File(f35446c);
                if (file.exists()) {
                    file.delete();
                } else {
                    File parentFile = file.getParentFile();
                    if (!parentFile.exists()) {
                        parentFile.mkdirs();
                    }
                }
                Log.d(ApplyThemeForScreenshot.f35413g, "copyMtz2ThemeFile path=" + str);
                FileInputStream fileInputStream = new FileInputStream(str);
                FileOutputStream fileOutputStream = new FileOutputStream(f35446c);
                byte[] bArr = new byte[4096];
                while (true) {
                    int i10 = fileInputStream.read(bArr);
                    if (i10 < 0) {
                        fileOutputStream.flush();
                        fileOutputStream.close();
                        fileInputStream.close();
                        MethodRecorder.o(15002);
                        return true;
                    }
                    fileOutputStream.write(bArr, 0, i10);
                }
            } catch (Exception e10) {
                Log.e(ApplyThemeForScreenshot.f35413g, "copyMtz2ThemeFile fail.", e10);
                MethodRecorder.o(15002);
                return false;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.android.thememanager.activity.ApplyThemeForScreenshot.g, android.os.AsyncTask
        /* JADX INFO: renamed from: a */
        public Resource doInBackground(String... strArr) throws Throwable {
            MethodRecorder.i(15001);
            if (!c(new c(strArr[0]).e())) {
                MethodRecorder.o(15001);
                return null;
            }
            strArr[0] = f35446c;
            Resource resourceDoInBackground = super.doInBackground(f35446c, strArr[1]);
            MethodRecorder.o(15001);
            return resourceDoInBackground;
        }
    }

    private static class g extends AsyncTask<String, Void, Resource> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private ProgressDialog f35447a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        protected final SoftReference<ApplyThemeForScreenshot> f35448b;

        public g(ApplyThemeForScreenshot applyThemeForScreenshot) {
            this.f35448b = new SoftReference<>(applyThemeForScreenshot);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a */
        public Resource doInBackground(String... strArr) throws Throwable {
            MethodRecorder.i(15022);
            ApplyThemeForScreenshot applyThemeForScreenshot = this.f35448b.get();
            if (applyThemeForScreenshot != null) {
                applyThemeForScreenshot.m();
            }
            Resource resourceJ = ApplyThemeForScreenshot.j(strArr[0], strArr[1]);
            MethodRecorder.o(15022);
            return resourceJ;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b */
        public void onPostExecute(Resource resource) {
            MethodRecorder.i(15023);
            ApplyThemeForScreenshot applyThemeForScreenshot = this.f35448b.get();
            if (applyThemeForScreenshot != null) {
                if (!applyThemeForScreenshot.isFinishing()) {
                    this.f35447a.dismiss();
                }
                if (resource == null && TextUtils.equals(applyThemeForScreenshot.f35427c, "default")) {
                    resource = applyThemeForScreenshot.g();
                }
                applyThemeForScreenshot.f(resource);
            }
            MethodRecorder.o(15023);
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            MethodRecorder.i(15021);
            ApplyThemeForScreenshot applyThemeForScreenshot = this.f35448b.get();
            if (applyThemeForScreenshot != null) {
                this.f35447a = new ProgressDialog(applyThemeForScreenshot);
                if (applyThemeForScreenshot.isFinishing()) {
                    Log.e(ApplyThemeForScreenshot.f35413g, "ApplyThemeForScreenshot: activity was finished and it shold not occur: " + applyThemeForScreenshot);
                } else {
                    this.f35447a.show();
                }
            }
            MethodRecorder.o(15021);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(Resource resource) {
        MethodRecorder.i(15016);
        if (resource == null) {
            this.f35426b.setText("解压主题包失败: themePath=" + this.f35427c);
            setResult(0);
            finish();
            MethodRecorder.o(15016);
            return;
        }
        if (isFinishing()) {
            MethodRecorder.o(15016);
        } else if (com.android.thememanager.basemodule.utils.k0.F()) {
            i2.i(R.string.apply_not_support_in_second_space, 0);
            MethodRecorder.o(15016);
        } else {
            new b(this, com.android.thememanager.basemodule.controller.a.d().f().e(this.f35428d), resource, new ApplyThemeInfo().setIgnoreCodeSet(this.f35429e).setIsFromThemeEditor(true), null, resource).executeOnExecutor(com.android.thememanager.basemodule.utils.m.e(), new Void[0]);
            MethodRecorder.o(15016);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Resource g() {
        MethodRecorder.i(15015);
        Resource resource = new Resource();
        ArrayList arrayList = new ArrayList();
        for (String str : ThemeResourceConstants.lp) {
            RelatedResource relatedResource = new RelatedResource();
            relatedResource.setResourceCode(str);
            relatedResource.setContentPath("");
            arrayList.add(relatedResource);
        }
        resource.setSubResources(arrayList);
        MethodRecorder.o(15015);
        return resource;
    }

    private long h(String str, long j10) {
        MethodRecorder.i(15014);
        long longExtra = getIntent().getLongExtra(str, j10);
        if (longExtra == j10) {
            longExtra = z0.m(getIntent().getStringExtra(str), Long.valueOf(j10)).longValue();
        }
        MethodRecorder.o(15014);
        return longExtra;
    }

    private void i() {
        MethodRecorder.i(15010);
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.setType("*/*");
        intent.addCategory("android.intent.category.OPENABLE");
        startActivityForResult(intent, 1);
        i2.i(R.string.editor_apply_toast, 1);
        MethodRecorder.o(15010);
    }

    public static Resource j(String str, String str2) throws Throwable {
        MethodRecorder.i(15017);
        try {
            String str3 = File.separator;
            if (!str2.endsWith(str3)) {
                str2 = str2 + str3;
            }
            o3.i.E(str2);
            new File(str2).mkdirs();
            ResourceHelper.K0(str, str2, null);
            Resource resource = new Resource();
            com.android.thememanager.basemodule.unzip.a aVar = new com.android.thememanager.basemodule.unzip.a(new File(str2 + com.android.thememanager.basemodule.resource.constants.c.Ok));
            resource.setLocalPlatform(aVar.f());
            resource.getLocalInfo().setVersion(aVar.j());
            resource.getLocalInfo().setAuthors(aVar.a());
            resource.getLocalInfo().setDesigners(aVar.c());
            resource.getLocalInfo().setTitles(aVar.i());
            resource.getLocalInfo().setDescriptions(aVar.b());
            j0.s(resource);
            k(str2);
            Map<String, String> mapG = com.android.thememanager.basemodule.utils.e.g();
            ArrayList arrayList = new ArrayList();
            for (String str4 : mapG.keySet()) {
                File file = new File(str2, str4);
                if (file.isFile()) {
                    RelatedResource relatedResource = new RelatedResource();
                    relatedResource.setResourceCode(mapG.get(str4));
                    relatedResource.setContentPath(file.getAbsolutePath());
                    arrayList.add(relatedResource);
                }
            }
            for (File file2 : new File(str2).listFiles()) {
                if (file2.isFile()) {
                    Iterator<RelatedResource> it = arrayList.iterator();
                    do {
                        if (!it.hasNext()) {
                            RelatedResource relatedResource2 = new RelatedResource();
                            relatedResource2.setResourceCode(file2.getName());
                            relatedResource2.setContentPath(file2.getAbsolutePath());
                            arrayList.add(relatedResource2);
                            break;
                        }
                    } while (!new File(it.next().getContentPath()).getAbsolutePath().equals(file2.getAbsolutePath()));
                }
            }
            resource.setSubResources(arrayList);
            MethodRecorder.o(15017);
            return resource;
        } catch (Exception e10) {
            e10.printStackTrace();
            MethodRecorder.o(15017);
            return null;
        }
    }

    public static void k(String str) {
        MethodRecorder.i(15018);
        if (new File(str, z1.f42709f).exists()) {
            new File(str, z1.f42709f).renameTo(new File(str, "com.miui.home"));
        }
        File file = new File(str, ThemeResourceConstants.Wn);
        if (!file.exists()) {
            for (String str2 : ThemeResourceConstants.oo) {
                File file2 = new File(str, str2);
                if (file2.exists()) {
                    file.delete();
                    file2.renameTo(file);
                    break;
                }
            }
        }
        File file3 = new File(str, ThemeResourceConstants.Yn);
        if (!file3.exists()) {
            for (String str3 : ThemeResourceConstants.po) {
                File file4 = new File(str, str3);
                if (file4.exists()) {
                    file3.delete();
                    file4.renameTo(file3);
                    break;
                }
            }
        }
        MethodRecorder.o(15018);
    }

    private static String l(String str, String str2) {
        MethodRecorder.i(15013);
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            MethodRecorder.o(15013);
            return null;
        }
        char[] charArray = str.toCharArray();
        char[] charArray2 = (str2 + "#").toCharArray();
        StringBuilder sb2 = new StringBuilder();
        int i10 = 0;
        int i11 = 0;
        while (sb2.length() < 32) {
            sb2.append((char) (charArray2[i10 % charArray2.length] ^ charArray[i11 % charArray.length]));
            i10++;
            i11++;
        }
        String string = sb2.toString();
        MethodRecorder.o(15013);
        return string;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void m() {
        MethodRecorder.i(15019);
        Account[] accountsByType = AccountManager.get(this).getAccountsByType("com.xiaomi");
        String str = (accountsByType == null || accountsByType.length <= 0) ? "none" : accountsByType[0].name;
        String deviceId = DeviceUtils.getDeviceId(this);
        String str2 = TextUtils.isEmpty(deviceId) ? "none" : deviceId;
        HashMap map = new HashMap();
        map.put("apply_directly_api_called_from", this.f35430f);
        String strJ = ResourceHelper.J(this.f35427c);
        if (!TextUtils.isEmpty(strJ)) {
            map.put("apply_theme_hash", strJ);
            map.put("user_account", l(strJ, str));
            map.put("user_imei", l(strJ, str2));
            map.put("user_device", Build.DEVICE);
            map.put("user_version", Build.VERSION.RELEASE + "_" + Build.VERSION.INCREMENTAL);
            com.android.thememanager.basemodule.analysis.b.q("Apply.Directly.Api", map);
        }
        j4.b.h(com.android.thememanager.basemodule.analysis.f.A0, "item_id", com.android.thememanager.basemodule.analysis.f.f40094v5, FirebaseAnalytics.b.f75896p, com.android.thememanager.basemodule.analysis.f.f40103w5 + strJ);
        MethodRecorder.o(15019);
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i10, int i11, Intent intent) {
        Uri data;
        MethodRecorder.i(15011);
        super.onActivityResult(i10, i11, intent);
        if (intent != null && (data = intent.getData()) != null) {
            new e(this, data).executeOnExecutor(com.android.thememanager.basemodule.utils.m.e(), getCacheDir().getAbsolutePath() + RemoteSettings.f78376i, this.f35425a);
        }
        MethodRecorder.o(15011);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
        MethodRecorder.i(15009);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
        super.onCreate(bundle);
        if (bundle != null && bundle.getBoolean(f35414h, false)) {
            Log.i(f35413g, "Applying config change: finish");
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
            MethodRecorder.o(15009);
            return;
        }
        this.f35425a = getCacheDir().getAbsolutePath() + "tmp_unzip_folder/";
        this.f35427c = getIntent().getStringExtra(f35417k);
        long jH = h(f35418l, -1L);
        long jH2 = h(f35419m, -1L);
        long j10 = ~(jH | jH2);
        String strA = com.android.thememanager.basemodule.utils.e.a(z1.w(jH));
        this.f35428d = strA;
        if (TextUtils.isEmpty(strA)) {
            Log.i(f35413g, "undefine resourceCode, Going to finish");
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
            MethodRecorder.o(15009);
            return;
        }
        this.f35429e.clear();
        if ("theme".equals(this.f35428d)) {
            for (String str : ThemeResourceConstants.lp) {
                if ((com.android.thememanager.basemodule.utils.e.o(str) & j10) != 0) {
                    this.f35429e.add(str);
                }
            }
        }
        TextView textView = new TextView(this);
        this.f35426b = textView;
        textView.setGravity(17);
        this.f35426b.setTextSize(30.0f);
        this.f35426b.setText(com.android.thememanager.basemodule.utils.z.m(R.string.editor_apply_message) + "\n\n" + this.f35427c);
        setContentView(this.f35426b);
        String stringExtra = getIntent().getStringExtra(f35420n);
        this.f35430f = stringExtra;
        if (TextUtils.isEmpty(stringExtra)) {
            this.f35426b.setText("没有设置来源!");
            finish();
            LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
            MethodRecorder.o(15009);
            return;
        }
        String stringExtra2 = getIntent().getStringExtra(f35421o);
        Log.i(f35413g, "ThemeManger.ApplyThemeForScreenshot: themePath=" + this.f35427c + " ver2_step=" + stringExtra2 + " applyFlags=0x" + Long.toHexString(jH) + " removeFlags=0x" + Long.toHexString(jH2));
        if (TextUtils.equals(f35422p, stringExtra2)) {
            new a().executeOnExecutor(com.android.thememanager.basemodule.utils.m.e(), this.f35427c, stringExtra2);
        } else if (TextUtils.equals(f35423q, stringExtra2)) {
            new f(this).executeOnExecutor(com.android.thememanager.basemodule.utils.m.e(), this.f35427c, this.f35425a);
        } else if (new File(this.f35427c).canRead()) {
            new g(this).executeOnExecutor(com.android.thememanager.basemodule.utils.m.e(), this.f35427c, this.f35425a);
        } else {
            i();
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/activity/ApplyThemeForScreenshot", "onCreate");
        MethodRecorder.o(15009);
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        MethodRecorder.i(15012);
        super.onSaveInstanceState(bundle);
        bundle.putBoolean(f35414h, isFinishing());
        MethodRecorder.o(15012);
    }
}
