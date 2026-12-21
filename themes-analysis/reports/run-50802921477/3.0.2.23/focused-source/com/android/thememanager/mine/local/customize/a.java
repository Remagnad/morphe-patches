package com.android.thememanager.mine.local.customize;

import android.R;
import android.app.Activity;
import android.app.WallpaperManager;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.BitmapDrawable;
import android.media.RingtoneManager;
import android.os.AsyncTask;
import android.text.TextUtils;
import android.util.Pair;
import androidx.core.app.w;
import com.android.thememanager.basemodule.analysis.f;
import com.android.thememanager.basemodule.resource.ResourceHelper;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.a1;
import com.android.thememanager.basemodule.utils.r2;
import com.android.thememanager.basemodule.utils.wallpaper.v;
import com.android.thememanager.basemodule.utils.wallpaper.x;
import com.android.thememanager.basemodule.utils.z2;
import com.google.firebase.sessions.settings.RemoteSettings;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.lang.ref.WeakReference;
import java.util.HashSet;
import java.util.Set;
import java.util.zip.ZipOutputStream;
import miuix.appcompat.app.u;
import miuix.appcompat.app.x0;

/* JADX INFO: loaded from: classes4.dex */
public class a extends AsyncTask<Void, Void, Integer> implements ThemeResourceConstants, com.android.thememanager.basemodule.unzip.b.InterfaceC0299b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f51527f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f51528g = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f51529h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f51530i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final String f51531j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f51532k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f51533l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f51534m = "/system/media/theme/default/lock_wallpaper";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final String f51535n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static Set<String> f51536o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static Set<String> f51537p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<Activity> f51538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private x0 f51539b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f51541d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f51540c = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Set<String> f51542e = new HashSet();

    static {
        String str = com.android.thememanager.basemodule.resource.constants.b.f40920a + "theme/.backup/";
        f51530i = str;
        f51531j = str + "wallpaper.temp";
        f51532k = str + ThemeResourceConstants.Hn;
        f51533l = str + "preview_lockscreen_0.jpg";
        f51535n = str + "backup.mtz";
        f51536o = new HashSet();
        f51537p = new HashSet();
        f51536o.add("theme");
        f51536o.add("wallpaper");
        f51536o.add("lockscreen");
        f51536o.add("ringtone");
        f51536o.add(w.K0);
        f51536o.add(f.f40015m3);
        for (String str2 : ThemeResourceConstants.Pq) {
            f51537p.add(str2);
        }
    }

    public a(Activity activity) {
        this.f51538a = new WeakReference<>(activity);
    }

    private void a(ZipOutputStream zipOutputStream, int i10, String str) throws Throwable {
        MethodRecorder.i(9799);
        String strC = z2.c(RingtoneManager.getActualDefaultRingtoneUri(com.android.thememanager.basemodule.controller.a.d().b(), i10));
        if (!TextUtils.isEmpty(strC)) {
            ResourceHelper.P0(zipOutputStream, new File(strC), str, this.f51542e);
        }
        MethodRecorder.o(9799);
    }

    private void c(ZipOutputStream zipOutputStream) throws Throwable {
        FileOutputStream fileOutputStream;
        Exception e10;
        MethodRecorder.i(9802);
        a(zipOutputStream, 1, ThemeResourceConstants.Mn);
        a(zipOutputStream, 4, ThemeResourceConstants.Qn);
        a(zipOutputStream, 2, ThemeResourceConstants.Nn);
        FileOutputStream fileOutputStream2 = null;
        try {
            Bitmap bitmap = ((BitmapDrawable) ((WallpaperManager) com.android.thememanager.basemodule.controller.a.d().b().getSystemService("wallpaper")).getDrawable()).getBitmap();
            String str = f51531j;
            fileOutputStream = new FileOutputStream(new File(str));
            try {
                try {
                    bitmap.compress(Bitmap.CompressFormat.JPEG, 100, fileOutputStream);
                    ResourceHelper.P0(zipOutputStream, new File(str), ThemeResourceConstants.Sn, this.f51542e);
                    new File(str).delete();
                } catch (Exception e11) {
                    e10 = e11;
                    e10.printStackTrace();
                }
            } catch (Throwable th) {
                th = th;
                fileOutputStream2 = fileOutputStream;
                o3.a.a(fileOutputStream2);
                MethodRecorder.o(9802);
                throw th;
            }
        } catch (Exception e12) {
            fileOutputStream = null;
            e10 = e12;
        } catch (Throwable th2) {
            th = th2;
            o3.a.a(fileOutputStream2);
            MethodRecorder.o(9802);
            throw th;
        }
        o3.a.a(fileOutputStream);
        String str2 = ThemeResourceConstants.uo;
        if (v.w().p()) {
            String strR = v.w().r();
            if (!TextUtils.isEmpty(strR)) {
                str2 = strR;
            }
        }
        ResourceHelper.P0(zipOutputStream, new File(str2), ThemeResourceConstants.Tn, this.f51542e);
        MethodRecorder.o(9802);
    }

    private boolean d(String str) throws Throwable {
        MethodRecorder.i(9809);
        if (str == null || !new File(str).exists()) {
            MethodRecorder.o(9809);
            return false;
        }
        Pair<Integer, Integer> pairE = x.e(false);
        BufferedOutputStream bufferedOutputStream = null;
        Bitmap bitmapCopy = BitmapFactory.decodeFile(str, null).copy(Bitmap.Config.ARGB_8888, true);
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(com.android.thememanager.basemodule.controller.a.d().b().getResources(), com.android.thememanager.mine.c.h.Rh0, null);
        if (bitmapCopy == null || bitmapDecodeResource == null) {
            MethodRecorder.o(9809);
            return false;
        }
        int height = bitmapCopy.getHeight();
        int width = bitmapCopy.getWidth();
        int i10 = width * 2;
        if (height > i10) {
            bitmapCopy = Bitmap.createBitmap(bitmapCopy, 0, (height / 2) - width, width, i10);
        } else if (height < i10) {
            bitmapCopy = Bitmap.createBitmap(bitmapCopy, (width / 2) - (height / 4), 0, height / 2, height);
        }
        Canvas canvas = new Canvas(bitmapCopy);
        canvas.drawBitmap(Bitmap.createScaledBitmap(bitmapDecodeResource, ((Integer) pairE.first).intValue(), ((Integer) pairE.second).intValue(), false), 0.0f, 0.0f, (Paint) null);
        canvas.save();
        canvas.restore();
        File file = new File(f51533l);
        try {
            try {
                file.createNewFile();
                BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(new FileOutputStream(file));
                try {
                    bitmapCopy.compress(Bitmap.CompressFormat.JPEG, 70, bufferedOutputStream2);
                    o3.a.a(bufferedOutputStream2);
                    MethodRecorder.o(9809);
                    return true;
                } catch (IOException e10) {
                    e = e10;
                    bufferedOutputStream = bufferedOutputStream2;
                    e.printStackTrace();
                    o3.a.a(bufferedOutputStream);
                    MethodRecorder.o(9809);
                    return false;
                } catch (Throwable th) {
                    th = th;
                    bufferedOutputStream = bufferedOutputStream2;
                    o3.a.a(bufferedOutputStream);
                    MethodRecorder.o(9809);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e11) {
            e = e11;
        }
    }

    private boolean f(String str) {
        MethodRecorder.i(9801);
        boolean zContains = f51536o.contains(str);
        MethodRecorder.o(9801);
        return zContains;
    }

    private void h(ZipOutputStream zipOutputStream) throws Throwable {
        MethodRecorder.i(9800);
        Context contextB = com.android.thememanager.basemodule.controller.a.d().b();
        String str = a1.b(contextB) + RemoteSettings.f78376i + com.android.thememanager.basemodule.resource.constants.c.Ok;
        ResourceHelper.N0(new ByteArrayInputStream(("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<theme>\n\t<title>" + contextB.getString(com.android.thememanager.mine.c.s.f50329t3) + "</title>\n\t<designer></designer>\n\t<author></author>\n\t<version>1.0</version>\n\t<platform>" + ThemeResourceConstants.Pp + "</platform>\t<screenRatio>" + ThemeResourceConstants.cs + "</screenRatio>\n</theme>").getBytes()), str);
        ResourceHelper.P0(zipOutputStream, new File(str), com.android.thememanager.basemodule.resource.constants.c.Ok, this.f51542e);
        MethodRecorder.o(9800);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void I(Resource resource) {
        MethodRecorder.i(9805);
        MethodRecorder.o(9805);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void L(Resource resource) {
        MethodRecorder.i(9806);
        synchronized (this.f51540c) {
            try {
                this.f51541d = true;
                this.f51540c.notifyAll();
            } finally {
                MethodRecorder.o(9806);
            }
        }
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void b(Resource resource, int i10, int i11) {
        MethodRecorder.i(9808);
        MethodRecorder.o(9808);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Bottom block not found for handler: all -> 0x0306 */
    /* JADX WARN: Code duplicated, block: B:168:0x0312 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:178:0x028c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:70:0x0161 A[Catch: all -> 0x008b, Exception -> 0x00ec, LOOP:1: B:68:0x015b->B:70:0x0161, LOOP_END, TryCatch #3 {Exception -> 0x00ec, blocks: (B:67:0x0145, B:68:0x015b, B:70:0x0161, B:71:0x0187, B:72:0x018f, B:74:0x0195), top: B:170:0x0145 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0195 A[Catch: all -> 0x008b, Exception -> 0x00ec, LOOP:2: B:72:0x018f->B:74:0x0195, LOOP_END, TRY_LEAVE, TryCatch #3 {Exception -> 0x00ec, blocks: (B:67:0x0145, B:68:0x015b, B:70:0x0161, B:71:0x0187, B:72:0x018f, B:74:0x0195), top: B:170:0x0145 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:70:0x0161, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:74:0x0195, please report this as an issue */
    /* JADX WARN: Not initialized variable reg: 8, insn: 0x008d: MOVE (r3 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY]), block:B:22:0x008c */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Integer doInBackground(java.lang.Void... r20) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 802
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.android.thememanager.mine.local.customize.a.doInBackground(java.lang.Void[]):java.lang.Integer");
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0299b
    public void f0(Resource resource) {
        MethodRecorder.i(9807);
        synchronized (this.f51540c) {
            try {
                this.f51541d = true;
                this.f51540c.notifyAll();
            } finally {
                MethodRecorder.o(9807);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(Integer num) {
        MethodRecorder.i(9804);
        this.f51539b.dismiss();
        Activity activity = this.f51538a.get();
        if (r2.Q(activity)) {
            if (num.intValue() == 0) {
                new u.a(activity).setMessage(com.android.thememanager.mine.c.s.f50359v3).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).create().show();
            } else if (num.intValue() == 1) {
                new u.a(activity).setMessage(com.android.thememanager.mine.c.s.f50314s3).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).create().show();
            }
        }
        MethodRecorder.o(9804);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        MethodRecorder.i(9798);
        Activity activity = this.f51538a.get();
        if (r2.Q(activity)) {
            x0 x0Var = new x0(activity);
            this.f51539b = x0Var;
            x0Var.I0(true);
            this.f51539b.e0(activity.getString(com.android.thememanager.mine.c.s.f50344u3));
            this.f51539b.setCancelable(false);
            this.f51539b.show();
        }
        MethodRecorder.o(9798);
    }
}
