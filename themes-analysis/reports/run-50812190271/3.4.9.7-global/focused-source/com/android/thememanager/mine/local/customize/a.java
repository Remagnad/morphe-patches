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
import androidx.core.app.y;
import com.android.thememanager.basemodule.analysis.i;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.model.ResourceResolver;
import com.android.thememanager.basemodule.resource.constants.f;
import com.android.thememanager.basemodule.resource.e;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.a3;
import com.android.thememanager.basemodule.utils.a4;
import com.android.thememanager.basemodule.utils.o;
import com.android.thememanager.basemodule.utils.s3;
import com.android.thememanager.basemodule.utils.u1;
import com.android.thememanager.basemodule.utils.wallpaper.a0;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.BufferedOutputStream;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectOutputStream;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;
import java.util.zip.ZipOutputStream;
import miui.drm.DrmManager;
import miuix.appcompat.app.d2;
import miuix.appcompat.app.u;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes8.dex */
public class a extends AsyncTask<Void, Void, Integer> implements f, com.android.thememanager.basemodule.unzip.b.InterfaceC0468b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final int f71286f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final int f71287g = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final int f71288h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f71289i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final String f71290j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String f71291k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final String f71292l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final String f71293m = "/system/media/theme/default/lock_wallpaper";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final String f71294n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static Set<String> f71295o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static Set<String> f71296p;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private WeakReference<Activity> f71297a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private d2 f71298b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f71300d;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f71299c = new byte[0];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Set<String> f71301e = new HashSet();

    static {
        String str = com.android.thememanager.basemodule.resource.constants.b.f59304a + "theme/.backup/";
        f71289i = str;
        f71290j = str + "wallpaper.temp";
        f71291k = str + f.xy;
        f71292l = str + "preview_lockscreen_0.jpg";
        f71294n = str + "backup.mtz";
        f71295o = new HashSet();
        f71296p = new HashSet();
        f71295o.add("theme");
        f71295o.add("wallpaper");
        f71295o.add("lockscreen");
        f71295o.add("ringtone");
        f71295o.add(y.K0);
        f71295o.add(i.f58339n3);
        for (String str2 : f.KB) {
            f71296p.add(str2);
        }
    }

    public a(Activity activity) {
        this.f71297a = new WeakReference<>(activity);
    }

    private void a(ZipOutputStream zipOutputStream, int i10, String str) throws Throwable {
        MethodRecorder.i(12369);
        String strC = a4.c(RingtoneManager.getActualDefaultRingtoneUri(com.android.thememanager.basemodule.controller.a.e().c(), i10));
        if (!TextUtils.isEmpty(strC)) {
            e.P0(zipOutputStream, new File(strC), str, this.f71301e);
        }
        MethodRecorder.o(12369);
    }

    private void c(ZipOutputStream zipOutputStream) throws Throwable {
        FileOutputStream fileOutputStream;
        Exception e10;
        MethodRecorder.i(12372);
        a(zipOutputStream, 1, f.Dy);
        a(zipOutputStream, 4, f.Fy);
        a(zipOutputStream, 2, f.Ey);
        FileOutputStream fileOutputStream2 = null;
        try {
            Bitmap bitmap = ((BitmapDrawable) ((WallpaperManager) com.android.thememanager.basemodule.controller.a.e().c().getSystemService("wallpaper")).getDrawable()).getBitmap();
            String str = f71290j;
            fileOutputStream = new FileOutputStream(new File(str));
            try {
                try {
                    bitmap.compress(Bitmap.CompressFormat.JPEG, 100, fileOutputStream);
                    e.P0(zipOutputStream, new File(str), f.Hy, this.f71301e);
                    new File(str).delete();
                } catch (Exception e11) {
                    e10 = e11;
                    e10.printStackTrace();
                }
            } catch (Throwable th) {
                th = th;
                fileOutputStream2 = fileOutputStream;
                z3.a.a(fileOutputStream2);
                MethodRecorder.o(12372);
                throw th;
            }
        } catch (Exception e12) {
            fileOutputStream = null;
            e10 = e12;
        } catch (Throwable th2) {
            th = th2;
            z3.a.a(fileOutputStream2);
            MethodRecorder.o(12372);
            throw th;
        }
        z3.a.a(fileOutputStream);
        String str2 = f.hz;
        if (com.android.thememanager.basemodule.utils.wallpaper.y.w().p()) {
            String strR = com.android.thememanager.basemodule.utils.wallpaper.y.w().r();
            if (!TextUtils.isEmpty(strR)) {
                str2 = strR;
            }
        }
        e.P0(zipOutputStream, new File(str2), f.Iy, this.f71301e);
        MethodRecorder.o(12372);
    }

    private boolean d(String str) throws Throwable {
        MethodRecorder.i(12379);
        if (str == null || !new File(str).exists()) {
            MethodRecorder.o(12379);
            return false;
        }
        Pair<Integer, Integer> pairF = a0.f(false);
        BufferedOutputStream bufferedOutputStream = null;
        Bitmap bitmapCopy = BitmapFactory.decodeFile(str, null).copy(Bitmap.Config.ARGB_8888, true);
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(com.android.thememanager.basemodule.controller.a.e().c().getResources(), com.android.thememanager.mine.c.h.qj0, null);
        if (bitmapCopy == null || bitmapDecodeResource == null) {
            MethodRecorder.o(12379);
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
        canvas.drawBitmap(Bitmap.createScaledBitmap(bitmapDecodeResource, ((Integer) pairF.first).intValue(), ((Integer) pairF.second).intValue(), false), 0.0f, 0.0f, (Paint) null);
        canvas.save();
        canvas.restore();
        File file = new File(f71292l);
        try {
            try {
                file.createNewFile();
                BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(new FileOutputStream(file));
                try {
                    bitmapCopy.compress(Bitmap.CompressFormat.JPEG, 70, bufferedOutputStream2);
                    z3.a.a(bufferedOutputStream2);
                    MethodRecorder.o(12379);
                    return true;
                } catch (IOException e10) {
                    e = e10;
                    bufferedOutputStream = bufferedOutputStream2;
                    e.printStackTrace();
                    z3.a.a(bufferedOutputStream);
                    MethodRecorder.o(12379);
                    return false;
                } catch (Throwable th) {
                    th = th;
                    bufferedOutputStream = bufferedOutputStream2;
                    z3.a.a(bufferedOutputStream);
                    MethodRecorder.o(12379);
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
        MethodRecorder.i(12371);
        boolean zContains = f71295o.contains(str);
        MethodRecorder.o(12371);
        return zContains;
    }

    private void h(ZipOutputStream zipOutputStream) throws Throwable {
        MethodRecorder.i(12370);
        Context contextC = com.android.thememanager.basemodule.controller.a.e().c();
        String str = u1.b(contextC) + com.google.firebase.sessions.settings.c.f109305i + "description.xml";
        e.N0(new ByteArrayInputStream(("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<theme>\n\t<title>" + contextC.getString(com.android.thememanager.mine.c.s.f70026y5) + "</title>\n\t<designer></designer>\n\t<author></author>\n\t<version>1.0</version>\n\t<platform>" + f.GA + "</platform>\t<screenRatio>" + f.ZC + "</screenRatio>\n</theme>").getBytes()), str);
        e.P0(zipOutputStream, new File(str), "description.xml", this.f71301e);
        MethodRecorder.o(12370);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void Z(Resource resource) {
        MethodRecorder.i(12375);
        MethodRecorder.o(12375);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void b(Resource resource, int i10, int i11) {
        MethodRecorder.i(12378);
        MethodRecorder.o(12378);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Code duplicated, block: B:148:0x02e5  */
    /* JADX WARN: Code duplicated, block: B:177:0x0331 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:181:0x02b0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:193:0x02a5 A[EXC_TOP_SPLITTER, PHI: r9 r16 r17 r21
      0x02a5: PHI (r9v2 java.util.zip.ZipOutputStream) = (r9v3 java.util.zip.ZipOutputStream), (r9v4 java.util.zip.ZipOutputStream) binds: [B:144:0x02d0, B:127:0x0298] A[DONT_GENERATE, DONT_INLINE]
      0x02a5: PHI (r16v2 java.lang.Integer) = (r16v4 java.lang.Integer), (r16v7 java.lang.Integer) binds: [B:144:0x02d0, B:127:0x0298] A[DONT_GENERATE, DONT_INLINE]
      0x02a5: PHI (r17v1 int) = (r17v3 int), (r17v5 int) binds: [B:144:0x02d0, B:127:0x0298] A[DONT_GENERATE, DONT_INLINE]
      0x02a5: PHI (r21v4 int) = (r21v6 int), (r21v14 int) binds: [B:144:0x02d0, B:127:0x0298] A[DONT_GENERATE, DONT_INLINE], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:80:0x017a A[Catch: Exception -> 0x0100, all -> 0x013a, LOOP:1: B:78:0x0174->B:80:0x017a, LOOP_END, TryCatch #12 {Exception -> 0x0100, blocks: (B:77:0x015e, B:78:0x0174, B:80:0x017a, B:81:0x01a0, B:82:0x01a8, B:84:0x01ae), top: B:197:0x015e }] */
    /* JADX WARN: Code duplicated, block: B:84:0x01ae A[Catch: Exception -> 0x0100, all -> 0x013a, LOOP:2: B:82:0x01a8->B:84:0x01ae, LOOP_END, TRY_LEAVE, TryCatch #12 {Exception -> 0x0100, blocks: (B:77:0x015e, B:78:0x0174, B:80:0x017a, B:81:0x01a0, B:82:0x01a8, B:84:0x01ae), top: B:197:0x015e }] */
    /* JADX WARN: Instruction removed from duplicated block: B:80:0x017a, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:84:0x01ae, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v10, types: [java.io.ObjectOutputStream] */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v13, types: [java.io.ObjectOutputStream] */
    /* JADX WARN: Type inference failed for: r3v14, types: [java.io.ObjectOutputStream] */
    /* JADX WARN: Type inference failed for: r3v20 */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v7 */
    /* JADX WARN: Type inference failed for: r3v8 */
    /* JADX WARN: Type inference failed for: r3v9 */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public Integer doInBackground(Void... voidArr) throws Throwable {
        int i10;
        Throwable th;
        Integer num;
        int i11;
        ZipOutputStream zipOutputStream;
        Activity activity;
        Throwable th2;
        ?? r10;
        ?? objectOutputStream;
        n3.f fVar;
        Iterator<String> it;
        Iterator<String> it2;
        int i12 = 12373;
        MethodRecorder.i(12373);
        ZipOutputStream zipOutputStream2 = null;
        num = null;
        Integer num2 = null;
        if (isCancelled()) {
            MethodRecorder.o(12373);
            return null;
        }
        String str = f71294n;
        File file = new File(str);
        miuix.core.util.f.j(file.getParentFile(), 511, -1, -1);
        ResourceContext resourceContextA = com.android.thememanager.basemodule.controller.a.e().g().a();
        int i13 = 0;
        try {
            zipOutputStream = new ZipOutputStream(new BufferedOutputStream(new FileOutputStream(file)));
            try {
                try {
                    zipOutputStream.setMethod(0);
                    h(zipOutputStream);
                    Set<String> setO = a3.o();
                    HashMap map = new HashMap();
                    e.P0(zipOutputStream, new File(f.Cz), com.android.thememanager.basemodule.resource.constants.c.Wu, this.f71301e);
                    String strU = a3.u("theme");
                    if (!TextUtils.isEmpty(strU)) {
                        try {
                            File file2 = new File(strU);
                            if (file2.exists() && !DrmManager.isPermanentRights(file2)) {
                                try {
                                    zipOutputStream.close();
                                } catch (IOException e10) {
                                    e10.printStackTrace();
                                }
                                MethodRecorder.o(12373);
                                return 1;
                            }
                            map.put("theme", strU);
                        } catch (Throwable th3) {
                            th = th3;
                            i10 = 12373;
                            zipOutputStream2 = zipOutputStream;
                            if (zipOutputStream2 != null) {
                                try {
                                    zipOutputStream2.close();
                                } catch (IOException e11) {
                                    e11.printStackTrace();
                                }
                            }
                            MethodRecorder.o(i10);
                            throw th;
                        }
                    }
                    for (String str2 : setO) {
                        if (!f(str2)) {
                            String strK = o.k(str2);
                            String strU2 = a3.u(str2);
                            a3.s(str2);
                            i10 = i12;
                            try {
                                try {
                                    String strP = a3.p(str2);
                                    num = num2;
                                    try {
                                        String strR = a3.r(str2);
                                        if (TextUtils.isEmpty(strK)) {
                                            i12 = i10;
                                            num2 = num;
                                        } else {
                                            i11 = i13;
                                            try {
                                                File file3 = new File(strK);
                                                if (file3.exists()) {
                                                    if (f71296p.contains(str2)) {
                                                        e.P0(zipOutputStream, file3, o.f(str2), this.f71301e);
                                                        fVar = new n3.f();
                                                        if (!TextUtils.isEmpty(strR) && strR.endsWith(com.android.thememanager.basemodule.resource.constants.c.kv)) {
                                                            try {
                                                                ResourceResolver resourceResolver = new ResourceResolver(fVar.a(new File(strR)), resourceContextA);
                                                                it = resourceResolver.getBuildInPreviews().iterator();
                                                                while (it.hasNext()) {
                                                                    File file4 = new File(it.next());
                                                                    e.P0(zipOutputStream, file4, "preview/" + file4.getName(), this.f71301e);
                                                                }
                                                                it2 = resourceResolver.getBuildInThumbnails().iterator();
                                                                while (it2.hasNext()) {
                                                                    File file5 = new File(it2.next());
                                                                    e.P0(zipOutputStream, file5, "preview/" + file5.getName(), this.f71301e);
                                                                }
                                                            } catch (Exception unused) {
                                                            }
                                                        }
                                                    } else if (!TextUtils.isEmpty(strU2) && !TextUtils.isEmpty(strP)) {
                                                        File file6 = new File(strU2);
                                                        if (file6.exists() && strP.equals(e.K(strK))) {
                                                            if (!DrmManager.isPermanentRights(file6)) {
                                                                try {
                                                                    zipOutputStream.close();
                                                                } catch (IOException e12) {
                                                                    e12.printStackTrace();
                                                                }
                                                                MethodRecorder.o(i10);
                                                                return 1;
                                                            }
                                                            if (!strU2.equals(strU)) {
                                                                map.put(str2, strU2);
                                                            }
                                                            e.P0(zipOutputStream, file3, o.f(str2), this.f71301e);
                                                            fVar = new n3.f();
                                                            if (!TextUtils.isEmpty(strR)) {
                                                                ResourceResolver resourceResolver2 = new ResourceResolver(fVar.a(new File(strR)), resourceContextA);
                                                                it = resourceResolver2.getBuildInPreviews().iterator();
                                                                while (it.hasNext()) {
                                                                    File file7 = new File(it.next());
                                                                    e.P0(zipOutputStream, file7, "preview/" + file7.getName(), this.f71301e);
                                                                }
                                                                it2 = resourceResolver2.getBuildInThumbnails().iterator();
                                                                while (it2.hasNext()) {
                                                                    File file8 = new File(it2.next());
                                                                    e.P0(zipOutputStream, file8, "preview/" + file8.getName(), this.f71301e);
                                                                }
                                                            }
                                                        }
                                                    }
                                                    i12 = i10;
                                                    num2 = num;
                                                    i13 = i11;
                                                } else {
                                                    i12 = i10;
                                                    num2 = num;
                                                    i13 = i11;
                                                }
                                            } catch (Exception e13) {
                                                e = e13;
                                                e.printStackTrace();
                                                if (zipOutputStream != null) {
                                                    zipOutputStream.close();
                                                }
                                                Resource resource = new Resource();
                                                resource.setDownloadPath(str);
                                                activity = this.f71297a.get();
                                                if (activity != null) {
                                                }
                                                cancel(true);
                                                MethodRecorder.o(i10);
                                                return num;
                                            }
                                        }
                                    } catch (Exception e14) {
                                        e = e14;
                                        i11 = i13;
                                        e.printStackTrace();
                                        if (zipOutputStream != null) {
                                            zipOutputStream.close();
                                        }
                                        Resource resource2 = new Resource();
                                        resource2.setDownloadPath(str);
                                        activity = this.f71297a.get();
                                        if (activity != null) {
                                        }
                                        cancel(true);
                                        MethodRecorder.o(i10);
                                        return num;
                                    }
                                } catch (Exception e15) {
                                    e = e15;
                                    num = num2;
                                    i11 = i13;
                                    e.printStackTrace();
                                    if (zipOutputStream != null) {
                                        zipOutputStream.close();
                                    }
                                    Resource resource3 = new Resource();
                                    resource3.setDownloadPath(str);
                                    activity = this.f71297a.get();
                                    if (activity != null) {
                                    }
                                    cancel(true);
                                    MethodRecorder.o(i10);
                                    return num;
                                }
                            } catch (Throwable th4) {
                                th = th4;
                                th = th;
                                zipOutputStream2 = zipOutputStream;
                                if (zipOutputStream2 != null) {
                                    zipOutputStream2.close();
                                }
                                MethodRecorder.o(i10);
                                throw th;
                            }
                        }
                    }
                    i10 = i12;
                    num = num2;
                    i11 = i13;
                    if (!setO.contains("framework") && !setO.contains("framework-miui-res")) {
                        File file9 = new File(f71291k);
                        file9.createNewFile();
                        e.P0(zipOutputStream, file9, file9.getName(), this.f71301e);
                        file9.delete();
                    }
                    File file10 = new File(f71292l);
                    if (!setO.contains("lockstyle")) {
                        if (!d(o.k("lockscreen"))) {
                            d("/system/media/theme/default/lock_wallpaper");
                        }
                        e.P0(zipOutputStream, file10, "preview/" + file10.getName(), this.f71301e);
                        file10.delete();
                    }
                    File file11 = new File(f71289i + com.android.thememanager.basemodule.resource.constants.c.Rv);
                    try {
                        file11.getParentFile().mkdirs();
                        file11.createNewFile();
                    } catch (IOException e16) {
                        e16.printStackTrace();
                    }
                    try {
                        objectOutputStream = new ObjectOutputStream(new FileOutputStream(file11));
                        try {
                            try {
                                objectOutputStream.writeObject(map);
                                objectOutputStream = objectOutputStream;
                            } catch (Throwable th5) {
                                th2 = th5;
                                r10 = objectOutputStream;
                                if (r10 != 0) {
                                    try {
                                        r10.close();
                                    } catch (IOException e17) {
                                        e17.printStackTrace();
                                    }
                                }
                                MethodRecorder.o(i10);
                                throw th2;
                            }
                        } catch (IOException e18) {
                            e = e18;
                            e.printStackTrace();
                            objectOutputStream = objectOutputStream;
                            if (objectOutputStream != 0) {
                            }
                            e.P0(zipOutputStream, file11, "rights/rightsDescription", this.f71301e);
                            file11.delete();
                            c(zipOutputStream);
                            zipOutputStream.close();
                            Resource resource4 = new Resource();
                            resource4.setDownloadPath(str);
                            activity = this.f71297a.get();
                            if (activity != null) {
                            }
                            cancel(true);
                            MethodRecorder.o(i10);
                            return num;
                        }
                    } catch (IOException e19) {
                        e = e19;
                        objectOutputStream = num;
                    } catch (Throwable th6) {
                        th2 = th6;
                        r10 = num;
                        if (r10 != 0) {
                            r10.close();
                        }
                        MethodRecorder.o(i10);
                        throw th2;
                    }
                    try {
                        objectOutputStream.close();
                    } catch (IOException e20) {
                        e20.printStackTrace();
                    }
                    e.P0(zipOutputStream, file11, "rights/rightsDescription", this.f71301e);
                    file11.delete();
                    c(zipOutputStream);
                } catch (Exception e21) {
                    e = e21;
                    i10 = i12;
                }
            } catch (Throwable th7) {
                th = th7;
                i10 = i12;
            }
        } catch (Exception e22) {
            e = e22;
            i10 = 12373;
            num = null;
            i11 = 0;
            zipOutputStream = null;
        } catch (Throwable th8) {
            i10 = 12373;
            th = th8;
        }
        try {
            zipOutputStream.close();
        } catch (IOException e23) {
            e23.printStackTrace();
        }
        Resource resource5 = new Resource();
        resource5.setDownloadPath(str);
        activity = this.f71297a.get();
        if (activity != null || activity.isFinishing()) {
            cancel(true);
            MethodRecorder.o(i10);
            return num;
        }
        com.android.thememanager.basemodule.unzip.b bVar = new com.android.thememanager.basemodule.unzip.b(activity);
        bVar.j(this);
        bVar.h();
        com.android.thememanager.basemodule.controller.a.e().i().v(resourceContextA, resource5);
        synchronized (this.f71299c) {
            while (!this.f71300d) {
                try {
                    try {
                        this.f71299c.wait();
                    } catch (InterruptedException e24) {
                        e24.printStackTrace();
                    }
                } catch (Throwable th9) {
                    MethodRecorder.o(i10);
                    throw th9;
                }
            }
        }
        bVar.k();
        Integer numValueOf = Integer.valueOf(i11);
        MethodRecorder.o(i10);
        return numValueOf;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public void onPostExecute(Integer num) {
        MethodRecorder.i(12374);
        this.f71298b.dismiss();
        Activity activity = this.f71297a.get();
        if (s3.U(activity)) {
            if (num.intValue() == 0) {
                new u.a(activity).setMessage(com.android.thememanager.mine.c.s.A5).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).create().show();
            } else if (num.intValue() == 1) {
                new u.a(activity).setMessage(com.android.thememanager.mine.c.s.f70009x5).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).create().show();
            }
        }
        MethodRecorder.o(12374);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        MethodRecorder.i(12368);
        Activity activity = this.f71297a.get();
        if (s3.U(activity)) {
            d2 d2Var = new d2(activity);
            this.f71298b = d2Var;
            d2Var.S0(true);
            this.f71298b.m0(activity.getString(com.android.thememanager.mine.c.s.f70043z5));
            this.f71298b.setCancelable(false);
            this.f71298b.show();
        }
        MethodRecorder.o(12368);
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void q(Resource resource) {
        MethodRecorder.i(12376);
        synchronized (this.f71299c) {
            try {
                this.f71300d = true;
                this.f71299c.notifyAll();
            } finally {
                MethodRecorder.o(12376);
            }
        }
    }

    @Override // com.android.thememanager.basemodule.unzip.b.InterfaceC0468b
    public void y(Resource resource) {
        MethodRecorder.i(12377);
        synchronized (this.f71299c) {
            try {
                this.f71300d = true;
                this.f71299c.notifyAll();
            } finally {
                MethodRecorder.o(12377);
            }
        }
    }
}
