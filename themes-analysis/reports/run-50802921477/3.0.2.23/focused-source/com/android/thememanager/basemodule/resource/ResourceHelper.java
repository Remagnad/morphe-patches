package com.android.thememanager.basemodule.resource;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.media.ExtraRingtone;
import android.media.ExtraRingtoneManager;
import android.media.MediaPlayer;
import android.media.RingtoneManager;
import android.media.ThumbnailUtils;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.text.TextUtils;
import android.util.Log;
import android.util.Pair;
import android.view.View;
import android.widget.TextView;
import androidx.annotation.k1;
import androidx.annotation.n0;
import androidx.annotation.p0;
import androidx.core.app.w;
import com.android.thememanager.basemodule.controller.local.PersistenceException;
import com.android.thememanager.basemodule.model.RelatedResourceResolver;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.model.ResourceResolver;
import com.android.thememanager.basemodule.model.ThemeFilePath;
import com.android.thememanager.basemodule.model.v9.UIImageWithLink;
import com.android.thememanager.basemodule.model.v9.UIProduct;
import com.android.thememanager.basemodule.resource.constants.ThemeResourceConstants;
import com.android.thememanager.basemodule.resource.model.PathEntry;
import com.android.thememanager.basemodule.resource.model.RelatedResource;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.resource.model.ResourceLocalProperties;
import com.android.thememanager.basemodule.ui.BaseActivity;
import com.android.thememanager.basemodule.ui.BaseFragment;
import com.android.thememanager.basemodule.utils.WindowScreenUtils;
import com.android.thememanager.basemodule.utils.c2;
import com.android.thememanager.basemodule.utils.d3;
import com.android.thememanager.basemodule.utils.i2;
import com.android.thememanager.basemodule.utils.wallpaper.x;
import com.android.thememanager.basemodule.utils.z;
import com.android.thememanager.basemodule.utils.z2;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.BufferedInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.Serializable;
import java.security.DigestInputStream;
import java.security.MessageDigest;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.zip.CRC32;
import java.util.zip.CheckedInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import miui.util.HashUtils;
import miuix.appcompat.app.u;
import miuix.appcompat.app.x0;

/* JADX INFO: loaded from: classes3.dex */
public class ResourceHelper implements a3.c, com.android.thememanager.basemodule.resource.constants.c, a3.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static Map<String, a> f40904a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<String, FileHash> f40905b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static String f40906c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f40907d = "local_resource_update";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f40908e = "local_update_resource_amount";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f40909f = "local_update_resource_shown";

    private static class FileHash implements Serializable {
        private static final long serialVersionUID = 2;
        public String mHash;
        public long mModified;
        public long mSize;

        public FileHash(File file, String hash) {
            this.mModified = file.lastModified();
            this.mSize = file.length();
            this.mHash = hash;
        }
    }

    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f40910a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f40911b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f40912c;

        public a(File file, long duration) {
            this.f40910a = file.lastModified();
            this.f40911b = file.length();
            this.f40912c = duration;
        }
    }

    public interface b {
        void a(String path, long size, String hash);
    }

    private ResourceHelper() {
    }

    public static int A(Context context, int buttonNum) {
        MethodRecorder.i(2474);
        if (buttonNum == 3) {
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.Zd0);
            MethodRecorder.o(2474);
            return dimensionPixelSize;
        }
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(w2.b.g.Yd0);
        MethodRecorder.o(2474);
        return dimensionPixelSize2;
    }

    public static void A0(Context context, Resource item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        String[] strArrSplit;
        String[] strArr;
        MethodRecorder.i(2532);
        String tags = item.getTags();
        if (tags != null) {
            if (tags.contains(";")) {
                strArrSplit = tags.split(";");
            } else {
                strArr = new String[]{tags};
            }
            x0(context, item.getOriginPrice(), item.getDisCent(), item.getMoneyInfo(), strArr, item.getDisPer(), originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
            MethodRecorder.o(2532);
        }
        strArrSplit = null;
        strArr = strArrSplit;
        x0(context, item.getOriginPrice(), item.getDisCent(), item.getMoneyInfo(), strArr, item.getDisPer(), originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(2532);
    }

    public static int B() {
        MethodRecorder.i(2477);
        MethodRecorder.o(2477);
        return 5;
    }

    public static void B0(List<RelatedResource> relatedResources, ResourceLocalProperties.ResourceStorageType resourceStorageType) {
        MethodRecorder.i(2501);
        Iterator<RelatedResource> it = relatedResources.iterator();
        while (it.hasNext()) {
            it.next().setResourceStorageType(resourceStorageType);
        }
        MethodRecorder.o(2501);
    }

    public static List<String> C(Resource resourceItem, ResourceContext resContext) {
        Uri defaultSoundInternalUri;
        MethodRecorder.i(2536);
        ArrayList arrayList = new ArrayList();
        Uri uriF = z2.f(new ResourceResolver(resourceItem, resContext).getContentPath());
        String strC = z2.c(uriF);
        if (!TextUtils.isEmpty(strC)) {
            arrayList.add(strC);
        } else if (!resourceItem.getThumbnails().isEmpty()) {
            String onlinePath = resourceItem.getThumbnails().get(0).getOnlinePath();
            if (onlinePath != null) {
                arrayList.add(onlinePath);
            }
        } else if (com.android.thememanager.basemodule.controller.b.f40209v1.equals(resourceItem.getLocalId()) && (defaultSoundInternalUri = ExtraRingtoneManager.getDefaultSoundInternalUri(ExtraRingtoneManager.getDefaultSoundType(uriF))) != null) {
            String path = defaultSoundInternalUri.getPath();
            if (new File(path).exists()) {
                arrayList.add(path);
            }
        }
        MethodRecorder.o(2536);
        return arrayList;
    }

    public static void C0(Resource resource, File metaFile) {
        MethodRecorder.i(2502);
        String absolutePath = metaFile.getAbsolutePath();
        ResourceLocalProperties.ResourceStorageType resourceStorageType = ResourceLocalProperties.ResourceStorageType.NONE;
        if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.Rj)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.SYSTEM;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.ek)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.DATA;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.lk)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.PRECUST;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.b.f40920a)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.BUILDIN_EXTERNAL_STORAGE;
        } else {
            String str = com.android.thememanager.basemodule.resource.constants.b.f40922c;
            if (!TextUtils.isEmpty(str) && absolutePath.startsWith(str)) {
                resourceStorageType = ResourceLocalProperties.ResourceStorageType.PLUGIN_SDCARD_STORAGE;
            }
        }
        resource.setResourceStorageType(resourceStorageType);
        B0(resource.getParentResources(), resourceStorageType);
        B0(resource.getSubResources(), resourceStorageType);
        MethodRecorder.o(2502);
    }

    public static int D() {
        MethodRecorder.i(2492);
        MethodRecorder.o(2492);
        return 2;
    }

    public static void D0(final Activity activity) {
        MethodRecorder.i(2539);
        new u.a(activity).setMessage(w2.b.r.XF).setPositiveButton(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.android.thememanager.basemodule.resource.c
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i10) {
                ResourceHelper.p0(activity, dialogInterface, i10);
            }
        }).setNegativeButton(R.string.cancel, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(2539);
    }

    public static int E(Context context) {
        MethodRecorder.i(2494);
        int iH = H(context);
        int iD = D();
        int iF = ((WindowScreenUtils.j(context).x - (iH * 2)) - (F(context) * (iD - 1))) / iD;
        MethodRecorder.o(2494);
        return iF;
    }

    public static void E0(final Activity activity) {
        MethodRecorder.i(2540);
        new u.a(activity).setTitle(w2.b.r.ix).setMessage(String.format(z.m(w2.b.r.hx), 5)).setPositiveButton(w2.b.r.Wv, new DialogInterface.OnClickListener() { // from class: com.android.thememanager.basemodule.resource.d
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i10) {
                ResourceHelper.q0(activity, dialogInterface, i10);
            }
        }).setNegativeButton(R.string.cancel, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(2540);
    }

    public static int F(Context context) {
        MethodRecorder.i(2493);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.md0);
        MethodRecorder.o(2493);
        return dimensionPixelSize;
    }

    public static void F0(int errorTextId, String errorAppendix) {
        MethodRecorder.i(2537);
        Context contextB = com.android.thememanager.basemodule.controller.a.d().b();
        String strValueOf = String.valueOf(contextB.getText(errorTextId));
        if (!TextUtils.isEmpty(errorAppendix)) {
            strValueOf = strValueOf + "\n error: " + errorAppendix;
        }
        Log.i("Error", strValueOf);
        i2.g(contextB, strValueOf, 1);
        MethodRecorder.o(2537);
    }

    public static int G(Context context) {
        MethodRecorder.i(2472);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.od0);
        MethodRecorder.o(2472);
        return dimensionPixelSize;
    }

    public static void G0(Activity activity, String content) {
        MethodRecorder.i(2538);
        new u.a(activity).setTitle(w2.b.r.By).setMessage(content).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(2538);
    }

    public static int H(Context context) {
        MethodRecorder.i(2491);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.f171009h8);
        MethodRecorder.o(2491);
        return dimensionPixelSize;
    }

    public static x0 H0(final Activity activity) {
        MethodRecorder.i(2541);
        x0 x0Var = new x0(activity);
        x0Var.P0(0);
        x0Var.setCanceledOnTouchOutside(false);
        x0Var.e0(activity.getString(w2.b.r.zE));
        x0Var.show();
        MethodRecorder.o(2541);
        return x0Var;
    }

    public static Pair<Integer, Integer> I(Context context) {
        MethodRecorder.i(2476);
        int i10 = WindowScreenUtils.j(context).x;
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(i10), Integer.valueOf((int) context.getResources().getFraction(w2.b.j.f171709s, i10, i10)));
        MethodRecorder.o(2476);
        return pair;
    }

    public static Pair<String, String> I0(String title) {
        String strSubstring;
        MethodRecorder.i(com.miui.zeus.volley.d.f104636e);
        int iIndexOf = title.indexOf(com.android.thememanager.basemodule.resource.constants.c.kl);
        if (iIndexOf > 0) {
            String strSubstring2 = title.substring(0, iIndexOf);
            strSubstring = title.substring(iIndexOf + 3);
            title = strSubstring2;
        } else {
            strSubstring = null;
        }
        Pair<String, String> pair = new Pair<>(title, strSubstring);
        MethodRecorder.o(com.miui.zeus.volley.d.f104636e);
        return pair;
    }

    public static String J(String path) {
        MethodRecorder.i(2487);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(2487);
            return null;
        }
        File file = new File(path);
        FileHash fileHash = f40905b.get(path);
        if (fileHash == null || file.lastModified() != fileHash.mModified || file.length() != fileHash.mSize) {
            fileHash = new FileHash(file, HashUtils.getSHA1(new File(path)));
            v0(path, fileHash);
        }
        String str = fileHash.mHash;
        MethodRecorder.o(2487);
        return str;
    }

    public static final ResourceContext J0(Activity activity) {
        MethodRecorder.i(2549);
        if (activity == null || !(activity instanceof BaseActivity)) {
            MethodRecorder.o(2549);
            return null;
        }
        ResourceContext resourceContextI1 = ((BaseActivity) activity).i1();
        MethodRecorder.o(2549);
        return resourceContextI1;
    }

    public static String K(String filePath) {
        MethodRecorder.i(2498);
        String strF = miuix.core.util.e.f(filePath);
        int iLastIndexOf = strF.lastIndexOf(com.alibaba.android.arouter.utils.b.f35347h);
        if (iLastIndexOf > -1) {
            strF = strF.substring(0, iLastIndexOf);
        }
        MethodRecorder.o(2498);
        return strF;
    }

    public static void K0(String zipPath, String targetFolder, b listner) throws Throwable {
        MethodRecorder.i(2517);
        L0(zipPath, targetFolder, "", listner);
        MethodRecorder.o(2517);
    }

    public static String L() {
        MethodRecorder.i(2490);
        if (TextUtils.isEmpty(f40906c)) {
            f40906c = Integer.toHexString(b3.a.b().getResources().getColor(w2.b.f.cR)).substring(2);
        }
        String str = f40906c;
        MethodRecorder.o(2490);
        return str;
    }

    public static void L0(String zipPath, String targetFolder, String matchPrefix, b listner) throws Throwable {
        MethodRecorder.i(2518);
        ZipFile zipFile = null;
        try {
            ZipFile zipFile2 = new ZipFile(zipPath);
            try {
                Enumeration<? extends ZipEntry> enumerationEntries = zipFile2.entries();
                new File(targetFolder).mkdirs();
                while (enumerationEntries.hasMoreElements()) {
                    ZipEntry zipEntryNextElement = enumerationEntries.nextElement();
                    if (zipEntryNextElement.getName().startsWith(matchPrefix)) {
                        String str = targetFolder + zipEntryNextElement.getName();
                        if (zipEntryNextElement.isDirectory()) {
                            new File(str).mkdirs();
                        } else {
                            String strO0 = O0(zipFile2.getInputStream(zipEntryNextElement), str, listner != null);
                            if (listner != null) {
                                listner.a(str, zipEntryNextElement.getCompressedSize(), strO0);
                            }
                        }
                    }
                }
                o3.a.a(zipFile2);
                MethodRecorder.o(2518);
            } catch (Throwable th) {
                th = th;
                zipFile = zipFile2;
                o3.a.a(zipFile);
                MethodRecorder.o(2518);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static String M(Resource r10, ResourceContext resContext) {
        MethodRecorder.i(2516);
        String strN = TextUtils.isEmpty(r10.getContentPath()) ? com.android.thememanager.basemodule.download.b.n(r10, resContext) : r10.getContentPath();
        MethodRecorder.o(2516);
        return strN;
    }

    public static void M0(Context context, int updateResourceCnt, boolean canShown) {
        MethodRecorder.i(2544);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(f40907d, 0).edit();
        editorEdit.clear();
        editorEdit.putInt(f40908e, updateResourceCnt);
        editorEdit.putBoolean(f40909f, canShown);
        editorEdit.apply();
        MethodRecorder.o(2544);
    }

    public static long N(String path) {
        MethodRecorder.i(2512);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(2512);
            return -1L;
        }
        File file = new File(path);
        try {
            if (file.exists()) {
                a aVar = f40904a.get(path);
                if (aVar == null || file.lastModified() != aVar.f40910a || file.length() != aVar.f40911b) {
                    MediaPlayer mediaPlayer = new MediaPlayer();
                    mediaPlayer.setDataSource(path);
                    mediaPlayer.prepare();
                    int duration = mediaPlayer.getDuration();
                    mediaPlayer.release();
                    aVar = new a(file, duration);
                    synchronized (f40904a) {
                        try {
                            f40904a.put(path, aVar);
                        } finally {
                            MethodRecorder.o(2512);
                        }
                    }
                }
                return aVar.f40912c;
            }
        } catch (Exception unused) {
        }
        MethodRecorder.o(2512);
        return -1L;
    }

    public static String N0(InputStream is, String filename) {
        MethodRecorder.i(2511);
        String strO0 = O0(is, filename, false);
        MethodRecorder.o(2511);
        return strO0;
    }

    public static String O(String filePath) {
        MethodRecorder.i(2499);
        String systemLocalizationFileName = ExtraRingtone.getSystemLocalizationFileName(b3.a.b(), filePath);
        if (systemLocalizationFileName == null) {
            systemLocalizationFileName = K(filePath);
        }
        MethodRecorder.o(2499);
        return systemLocalizationFileName;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005e  */
    public static String O0(InputStream is, String filename, boolean requestHash) throws Throwable {
        InputStream bufferedInputStream;
        Throwable th;
        MessageDigest messageDigest;
        MethodRecorder.i(2510);
        try {
            try {
                File file = new File(filename);
                miuix.core.util.e.j(file.getParentFile(), 509, -1, -1);
                bufferedInputStream = new BufferedInputStream(is);
                if (requestHash) {
                    try {
                        try {
                            MessageDigest messageDigest2 = MessageDigest.getInstance("SHA1");
                            try {
                                messageDigest = messageDigest2;
                                is = new DigestInputStream(bufferedInputStream, messageDigest2);
                            } catch (Exception e10) {
                                e = e10;
                                messageDigest = messageDigest2;
                                is = bufferedInputStream;
                                e.printStackTrace();
                                o3.a.a(is);
                                String hexString = messageDigest != null ? HashUtils.toHexString(messageDigest.digest()) : null;
                                MethodRecorder.o(2510);
                                return hexString;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            o3.a.a(bufferedInputStream);
                            MethodRecorder.o(2510);
                            throw th;
                        }
                    } catch (Exception e11) {
                        e = e11;
                        messageDigest = null;
                    }
                } else {
                    messageDigest = null;
                    is = bufferedInputStream;
                }
                try {
                    o3.i.d(filename, 509);
                    miuix.core.util.e.d(is, new File(filename));
                    o3.i.d(filename, 509);
                    file.setLastModified(System.currentTimeMillis());
                } catch (Exception e12) {
                    e = e12;
                    e.printStackTrace();
                }
            } catch (Exception e13) {
                e = e13;
                messageDigest = null;
            }
            o3.a.a(is);
            if (messageDigest != null) {
            }
            MethodRecorder.o(2510);
            return hexString;
        } catch (Throwable th3) {
            bufferedInputStream = is;
            th = th3;
        }
    }

    public static int P(Context context) {
        MethodRecorder.i(2469);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.Ma0);
        MethodRecorder.o(2469);
        return dimensionPixelSize;
    }

    public static boolean P0(ZipOutputStream out, File source, String targetFile, Set<String> entries) throws Throwable {
        BufferedInputStream bufferedInputStream;
        MethodRecorder.i(2485);
        boolean z10 = true;
        if (!source.exists()) {
            MethodRecorder.o(2485);
            return true;
        }
        if (entries != null && entries.contains(targetFile)) {
            MethodRecorder.o(2485);
            return false;
        }
        if (source.isDirectory()) {
            File[] fileArrListFiles = source.listFiles();
            if (fileArrListFiles != null) {
                if (targetFile.length() > 0) {
                    targetFile = miuix.core.util.e.k(targetFile);
                }
                boolean z11 = true;
                for (int i10 = 0; i10 < fileArrListFiles.length; i10++) {
                    File file = fileArrListFiles[i10];
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(targetFile);
                    sb2.append(fileArrListFiles[i10].getName());
                    z11 = P0(out, file, sb2.toString(), entries) && z11;
                }
                z10 = z11;
            }
        } else {
            if (d3.N(source)) {
                MethodRecorder.o(2485);
                return true;
            }
            CheckedInputStream checkedInputStream = null;
            try {
                byte[] bArr = new byte[4096];
                CRC32 crc32 = new CRC32();
                CheckedInputStream checkedInputStream2 = new CheckedInputStream(new BufferedInputStream(new FileInputStream(source)), crc32);
                do {
                    try {
                    } catch (Exception unused) {
                        bufferedInputStream = null;
                    } catch (Throwable th) {
                        th = th;
                        bufferedInputStream = null;
                    }
                } while (checkedInputStream2.read(bArr) != -1);
                ZipEntry zipEntry = new ZipEntry(targetFile);
                zipEntry.setMethod(0);
                zipEntry.setSize(source.length());
                zipEntry.setCrc(crc32.getValue());
                out.putNextEntry(zipEntry);
                if (entries != null) {
                    entries.add(targetFile);
                }
                bufferedInputStream = new BufferedInputStream(new FileInputStream(source));
                while (true) {
                    try {
                        int i11 = bufferedInputStream.read(bArr);
                        if (i11 == -1) {
                            break;
                        }
                        out.write(bArr, 0, i11);
                    } catch (Exception unused2) {
                        checkedInputStream = checkedInputStream2;
                        o3.a.a(checkedInputStream);
                        o3.a.a(bufferedInputStream);
                        z10 = false;
                    } catch (Throwable th2) {
                        th = th2;
                        checkedInputStream = checkedInputStream2;
                        o3.a.a(checkedInputStream);
                        o3.a.a(bufferedInputStream);
                        MethodRecorder.o(2485);
                        throw th;
                    }
                }
                o3.a.a(checkedInputStream2);
                o3.a.a(bufferedInputStream);
            } catch (Exception unused3) {
                bufferedInputStream = null;
            } catch (Throwable th3) {
                th = th3;
                bufferedInputStream = null;
            }
        }
        MethodRecorder.o(2485);
        return z10;
    }

    public static Resource Q(Resource resource, ResourceContext context) {
        MethodRecorder.i(2507);
        Resource resourceR = R(resource, context.getThemeFilePath());
        MethodRecorder.o(2507);
        return resourceR;
    }

    public static Resource R(Resource resource, ThemeFilePath context) {
        MethodRecorder.i(2508);
        List<RelatedResource> parentResources = resource.getParentResources();
        if (parentResources == null || parentResources.size() <= 0) {
            MethodRecorder.o(2508);
            return null;
        }
        Resource resourceH = h(parentResources.get(0), context);
        MethodRecorder.o(2508);
        return resourceH;
    }

    public static String S(Context context, ResourceContext resContext, Resource resource) {
        MethodRecorder.i(2548);
        String string = (!"theme".equals(resContext.getResourceCode()) || resource.getIconCount() <= 0) ? "" : context.getResources().getString(w2.b.r.ww, Integer.valueOf(resource.getIconCount()));
        MethodRecorder.o(2548);
        return string;
    }

    public static String T(String resourceCode) {
        MethodRecorder.i(2496);
        if (com.android.thememanager.basemodule.resource.a.e(resourceCode)) {
            MethodRecorder.o(2496);
            return ".mtz";
        }
        if (com.android.thememanager.basemodule.resource.a.i(resourceCode)) {
            MethodRecorder.o(2496);
            return com.android.thememanager.basemodule.resource.constants.c.Ik;
        }
        if (com.android.thememanager.basemodule.resource.a.d(resourceCode)) {
            MethodRecorder.o(2496);
            return com.android.thememanager.basemodule.resource.constants.c.Jk;
        }
        if (com.android.thememanager.basemodule.resource.a.o(resourceCode) || com.android.thememanager.basemodule.resource.a.g(resourceCode)) {
            MethodRecorder.o(2496);
            return ".mtz";
        }
        MethodRecorder.o(2496);
        return ".mtz";
    }

    public static Pair<Integer, Integer> U(Context context, boolean online, @androidx.annotation.z int previewRatio) {
        MethodRecorder.i(2475);
        int i10 = online ? w2.b.j.f171712v : w2.b.j.f171710t;
        Point pointJ = WindowScreenUtils.j(context);
        Resources resources = context.getResources();
        int i11 = pointJ.x;
        int fraction = (int) resources.getFraction(i10, i11, i11);
        int fraction2 = (int) context.getResources().getFraction(w2.b.j.f171713w, fraction, fraction);
        if (previewRatio == w2.b.j.f171714x) {
            fraction = fraction2 >> 1;
        }
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(fraction), Integer.valueOf(fraction2));
        MethodRecorder.o(2475);
        return pair;
    }

    @p0
    public static String V(@n0 String resName) {
        MethodRecorder.i(2514);
        Resources resources = b3.a.b().getResources();
        int identifier = resources.getIdentifier(resName, "string", Build.VERSION.SDK_INT < 31 ? "miui.system" : "android.miui");
        if (identifier == 0) {
            MethodRecorder.o(2514);
            return null;
        }
        try {
            String string = resources.getString(identifier);
            MethodRecorder.o(2514);
            return string;
        } catch (Resources.NotFoundException unused) {
            MethodRecorder.o(2514);
            return null;
        }
    }

    public static String W(Resource resource) {
        MethodRecorder.i(2555);
        String strY = Y(resource, com.android.thememanager.basemodule.resource.constants.c.Sk);
        MethodRecorder.o(2555);
        return strY;
    }

    @p0
    public static String X(Resource resource) {
        MethodRecorder.i(2554);
        String strY = Y(resource, com.android.thememanager.basemodule.resource.constants.c.Rk);
        MethodRecorder.o(2554);
        return strY;
    }

    private static String Y(Resource resource, String prefix) {
        String next;
        MethodRecorder.i(2556);
        if (resource == null) {
            Log.w("ResourceHelper", "getThemeThumbnailPath fail because resource is null.");
            MethodRecorder.o(2556);
            return null;
        }
        ResourceResolver resourceResolver = new ResourceResolver(resource, ThemeFilePath.Companion.getMask());
        List<String> buildInPreviews = resourceResolver.getBuildInPreviews();
        Iterator<String> it = buildInPreviews.iterator();
        while (true) {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
            if (!TextUtils.isEmpty(next) && next.contains(prefix) && (!com.android.thememanager.basemodule.utils.device.a.m0() || next.contains(com.android.thememanager.basemodule.resource.constants.c.Tk))) {
                break;
            }
        }
        if (next == null && !buildInPreviews.isEmpty()) {
            next = buildInPreviews.get(0);
        }
        if (TextUtils.isEmpty(next)) {
            List<PathEntry> thumbnails = resourceResolver.getThumbnails();
            PathEntry pathEntry = thumbnails.isEmpty() ? null : thumbnails.get(0);
            if (pathEntry != null && pathEntry.getLocalPath() != null) {
                String localPath = pathEntry.getLocalPath();
                MethodRecorder.o(2556);
                return localPath;
            }
        }
        MethodRecorder.o(2556);
        return next;
    }

    public static Pair<Integer, Integer> Z(Context context, int displayType, int screenGap, int itemGap) {
        int iB;
        int i10;
        int i11;
        int fraction;
        MethodRecorder.i(2515);
        int iA = 1;
        switch (displayType) {
            case 1:
            case 2:
                iB = -1;
                break;
            case 3:
                iB = w2.b.j.B;
                iA = 2;
                break;
            case 4:
                iB = w2.b.j.D;
                break;
            case 5:
                iB = w2.b.j.A;
                iA = 2;
                break;
            case 6:
            case 7:
            case 9:
                i10 = w2.b.j.f171716z;
                iA = 3;
                iB = i10;
                break;
            case 8:
                i10 = w2.b.j.B;
                iA = 3;
                iB = i10;
                break;
            default:
                iB = com.android.thememanager.basemodule.resource.b.b(displayType);
                iA = com.android.thememanager.basemodule.resource.b.a(displayType);
                break;
        }
        if (iB > 0) {
            i11 = (((context instanceof Activity ? WindowScreenUtils.r(context) : WindowScreenUtils.j(context)).x - (screenGap * 2)) - ((iA - 1) * itemGap)) / iA;
            fraction = (int) context.getResources().getFraction(iB, i11, i11);
        } else {
            i11 = iB != -1 ? -2 : -1;
            fraction = i11;
        }
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(i11), Integer.valueOf(fraction));
        MethodRecorder.o(2515);
        return pair;
    }

    public static Pair<String, String> a0(String path) {
        MethodRecorder.i(2547);
        Pair<String, String> pairI0 = I0(K(path));
        MethodRecorder.o(2547);
        return pairI0;
    }

    @k1
    public static Resource b0(String code) {
        MethodRecorder.i(2551);
        ResourceContext resourceContextE = com.android.thememanager.basemodule.controller.a.d().f().e(code);
        List<Resource> listI = com.android.thememanager.basemodule.controller.a.d().f().l(resourceContextE).a().i(false, false);
        String strG = g(com.android.thememanager.basemodule.controller.a.a(), code);
        if (TextUtils.isEmpty(strG)) {
            MethodRecorder.o(2551);
            return null;
        }
        for (Resource resource : listI) {
            if (strG.equals(new ResourceResolver(resource, resourceContextE).getMetaPath())) {
                MethodRecorder.o(2551);
                return resource;
            }
        }
        MethodRecorder.o(2551);
        return null;
    }

    private static void c(String rootPath, String sourceFilePath, ZipOutputStream zos) throws IOException {
        MethodRecorder.i(2520);
        File file = new File(sourceFilePath);
        String strSubstring = sourceFilePath.substring(rootPath.length() + 1);
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                c(rootPath, file2.getAbsolutePath(), zos);
            }
        } else {
            FileInputStream fileInputStream = new FileInputStream(file);
            zos.putNextEntry(new ZipEntry(strSubstring));
            byte[] bArr = new byte[1024];
            while (true) {
                int i10 = fileInputStream.read(bArr);
                if (i10 <= 0) {
                    break;
                } else {
                    zos.write(bArr, 0, i10);
                }
            }
            fileInputStream.close();
            zos.closeEntry();
        }
        MethodRecorder.o(2520);
    }

    public static boolean c0(@p0 Resource resource, @p0 String componentCode) {
        MethodRecorder.i(2552);
        if (resource == null || z.o(resource.getSubResources())) {
            MethodRecorder.o(2552);
            return false;
        }
        if (TextUtils.isEmpty(componentCode)) {
            MethodRecorder.o(2552);
            return false;
        }
        Iterator<RelatedResource> it = resource.getSubResources().iterator();
        while (it.hasNext()) {
            if (componentCode.equals(it.next().getResourceCode())) {
                MethodRecorder.o(2552);
                return true;
            }
        }
        MethodRecorder.o(2552);
        return false;
    }

    public static String d(String path) {
        MethodRecorder.i(2522);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(2522);
            return null;
        }
        String sha1 = HashUtils.getSHA1(new File(path));
        MethodRecorder.o(2522);
        return sha1;
    }

    public static boolean d0(int displayType) {
        MethodRecorder.i(2478);
        boolean z10 = displayType == 3 || displayType == 5 || displayType == 6 || displayType == 8 || displayType == 7 || displayType == 9 || displayType == 100;
        MethodRecorder.o(2478);
        return z10;
    }

    public static String e(String title, String id2) {
        MethodRecorder.i(2546);
        String str = title + com.android.thememanager.basemodule.resource.constants.c.kl + id2;
        MethodRecorder.o(2546);
        return str;
    }

    public static boolean e0(String path) {
        MethodRecorder.i(2482);
        boolean z10 = path != null && path.startsWith("/data");
        MethodRecorder.o(2482);
        return z10;
    }

    public static boolean f(String sourceFilePath, String destinationZipFilePath) {
        MethodRecorder.i(2519);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(destinationZipFilePath);
            ZipOutputStream zipOutputStream = new ZipOutputStream(fileOutputStream);
            c(sourceFilePath, sourceFilePath, zipOutputStream);
            zipOutputStream.close();
            fileOutputStream.close();
            MethodRecorder.o(2519);
            return true;
        } catch (IOException e10) {
            e10.printStackTrace();
            MethodRecorder.o(2519);
            return false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0047  */
    public static boolean f0(String path) {
        boolean z10;
        MethodRecorder.i(2483);
        if (path != null) {
            if (!path.startsWith(Environment.getExternalStorageDirectory().getAbsolutePath() + "/DCIM")) {
                if (!path.startsWith(Environment.getExternalStorageDirectory().getAbsolutePath() + "/Pictures")) {
                    z10 = false;
                }
            }
            z10 = true;
        } else {
            z10 = false;
        }
        MethodRecorder.o(2483);
        return z10;
    }

    public static String g(Context context, String code) {
        String strR;
        MethodRecorder.i(2486);
        if ("ringtone".equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 1));
        } else if (com.android.thememanager.basemodule.analysis.f.f40015m3.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 2));
        } else if (w.K0.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 4));
        } else if ("message".equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, d3.d() ? RingtoneManager.getActualDefaultRingtoneUri(context, 16) : ExtraRingtoneManager.getDefaultSoundActualUri(context, 16));
        } else if (ThemeResourceConstants.Xo.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, ExtraRingtoneManager.getDefaultSoundSettingUri(context, 64));
        } else if (ThemeResourceConstants.Yo.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, ExtraRingtoneManager.getDefaultSoundSettingUri(context, 128));
        } else {
            String strR2 = c2.r(code);
            if (!TextUtils.isEmpty(strR2) || "bootaudio".equals(code)) {
                strR = ((!"miwallpaper".equals(code) || x.d(context) == 1) && (!"wallpaper".equals(code) || x.d(context) == 0)) ? strR2 : null;
            } else {
                strR = com.android.thememanager.basemodule.utils.e.r(code);
            }
        }
        MethodRecorder.o(2486);
        return strR;
    }

    public static boolean g0(String path) {
        MethodRecorder.i(2509);
        boolean z10 = path != null && path.startsWith(com.android.thememanager.basemodule.resource.constants.c.ek);
        MethodRecorder.o(2509);
        return z10;
    }

    @p0
    public static Resource h(RelatedResource related, ThemeFilePath context) {
        MethodRecorder.i(2506);
        if (related != null) {
            c3.f fVar = new c3.f();
            try {
                String metaPath = new RelatedResourceResolver(related, context).getMetaPath();
                if (!TextUtils.isEmpty(metaPath)) {
                    Resource resourceA = fVar.a(new File(metaPath));
                    MethodRecorder.o(2506);
                    return resourceA;
                }
            } catch (PersistenceException e10) {
                e10.printStackTrace();
            }
        }
        MethodRecorder.o(2506);
        return null;
    }

    public static boolean h0(String path) {
        MethodRecorder.i(2505);
        boolean z10 = path != null && path.startsWith("/data/system/theme_magic/");
        MethodRecorder.o(2505);
        return z10;
    }

    private static String i(int price) {
        MethodRecorder.i(2528);
        double d10 = price / 100.0f;
        DecimalFormat decimalFormat = new DecimalFormat();
        decimalFormat.setMaximumFractionDigits(2);
        decimalFormat.setGroupingSize(3);
        String str = decimalFormat.format(d10);
        MethodRecorder.o(2528);
        return str;
    }

    public static boolean i0(File file, ResourceContext resContext) {
        MethodRecorder.i(2497);
        if (!file.exists() || file.isDirectory() || file.getName().endsWith(com.android.thememanager.basemodule.resource.constants.c.Zk)) {
            MethodRecorder.o(2497);
            return false;
        }
        if (resContext.getResourceFormat() == 3 && file.length() > 52428800) {
            MethodRecorder.o(2497);
            return false;
        }
        if (resContext.getResourceFormat() == 2) {
            String lowerCase = file.getName().toLowerCase();
            if (!lowerCase.endsWith(".png") && !lowerCase.endsWith(com.android.thememanager.basemodule.resource.constants.c.Ik) && !lowerCase.endsWith(".jpeg") && !lowerCase.endsWith(".bmp") && !lowerCase.endsWith(".heic") && !lowerCase.endsWith(com.android.thememanager.basemodule.resource.constants.c.Gk)) {
                MethodRecorder.o(2497);
                return false;
            }
            if (file.length() > 52428800) {
                MethodRecorder.o(2497);
                return false;
            }
        }
        MethodRecorder.o(2497);
        return true;
    }

    public static String j(int duration) {
        MethodRecorder.i(2529);
        int iMax = Math.max(duration / 1000, 1);
        Context contextB = com.android.thememanager.basemodule.controller.a.d().b();
        if (!"zh".equals(contextB.getResources().getConfiguration().locale.getLanguage())) {
            String str = String.format("%02d:%02d", Integer.valueOf(iMax / 60), Integer.valueOf(iMax % 60));
            MethodRecorder.o(2529);
            return str;
        }
        int i10 = iMax / 60;
        int i11 = iMax % 60;
        if (i10 == 0) {
            String string = contextB.getString(w2.b.r.f172640a3, Integer.valueOf(i11));
            MethodRecorder.o(2529);
            return string;
        }
        if (i11 == 0) {
            String string2 = contextB.getString(w2.b.r.Z2, Integer.valueOf(i10));
            MethodRecorder.o(2529);
            return string2;
        }
        String str2 = contextB.getString(w2.b.r.Z2, Integer.valueOf(i10)) + contextB.getString(w2.b.r.f172640a3, Integer.valueOf(i11));
        MethodRecorder.o(2529);
        return str2;
    }

    public static boolean j0(int displayType) {
        MethodRecorder.i(2479);
        boolean z10 = true;
        if (displayType != 1 && displayType != 2 && displayType != 4) {
            z10 = false;
        }
        MethodRecorder.o(2479);
        return z10;
    }

    public static String k(long size) {
        MethodRecorder.i(2523);
        double d10 = size;
        if (d10 < 1048576.0d) {
            String str = String.format("%.0fK", Double.valueOf(d10 / 1024.0d));
            MethodRecorder.o(2523);
            return str;
        }
        String str2 = String.format("%.1fM", Double.valueOf(d10 / 1048576.0d));
        MethodRecorder.o(2523);
        return str2;
    }

    public static boolean k0(String path) {
        MethodRecorder.i(2481);
        boolean z10 = path != null && path.startsWith("/system/media/audio/alarms");
        MethodRecorder.o(2481);
        return z10;
    }

    public static String l(UIProduct resource) {
        MethodRecorder.i(2525);
        String strN = n(resource.originPriceInCent, resource.moneyInfo);
        MethodRecorder.o(2525);
        return strN;
    }

    public static boolean l0(String path) {
        MethodRecorder.i(2480);
        boolean z10 = path != null && path.startsWith("/system/media/audio/notifications");
        MethodRecorder.o(2480);
        return z10;
    }

    public static String m(Resource resource) {
        MethodRecorder.i(2526);
        String strN = n(resource.getOriginPrice(), resource.getMoneyInfo());
        MethodRecorder.o(2526);
        return strN;
    }

    public static boolean m0(String path) {
        MethodRecorder.i(2504);
        boolean z10 = path != null && (path.startsWith("/system") || path.startsWith("/product"));
        MethodRecorder.o(2504);
        return z10;
    }

    public static String n(int price, String moneyInfo) {
        MethodRecorder.i(2527);
        String string = price == 0 ? com.android.thememanager.basemodule.controller.a.a().getString(w2.b.r.Nx) : String.format("%s %s", i(price), t(moneyInfo));
        MethodRecorder.o(2527);
        return string;
    }

    public static boolean n0(String resourceCode) {
        MethodRecorder.i(2553);
        boolean zEquals = TextUtils.equals("theme", resourceCode);
        MethodRecorder.o(2553);
        return zEquals;
    }

    public static String o(Context context, int price) {
        String strSubstring;
        String string;
        MethodRecorder.i(2524);
        if (price == 0) {
            string = context.getString(w2.b.r.Nx);
        } else {
            if (price % 100 == 0) {
                strSubstring = String.valueOf(price / 100);
            } else {
                strSubstring = String.format("%.2f", Double.valueOf(((double) price) / 100.0d));
                while (strSubstring.charAt(strSubstring.length() - 1) == '0') {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
                if (strSubstring.charAt(strSubstring.length() - 1) == '.') {
                    strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
                }
            }
            string = strSubstring + context.getString(w2.b.r.Ox);
        }
        MethodRecorder.o(2524);
        return string;
    }

    public static boolean o0(String path) {
        MethodRecorder.i(2484);
        boolean z10 = path != null && path.startsWith(com.android.thememanager.basemodule.utils.f.f42017b);
        MethodRecorder.o(2484);
        return z10;
    }

    public static Resource p(UIProduct product, boolean withLocal) {
        Resource resource;
        MethodRecorder.i(2513);
        if (product != null) {
            resource = new Resource();
            String str = product.name;
            String str2 = product.uuid;
            String str3 = product.imageUrl;
            String str4 = product.originalImageUrl;
            resource.setOnlineId(str2);
            resource.getOnlineInfo().setTitle(str);
            resource.getOnlineInfo().setTrackId(product.trackId);
            resource.setProductId(product.productUuid);
            resource.setProductType(product.productTypeE.value);
            x.a(resource, str3, str4, withLocal);
        } else {
            resource = null;
        }
        MethodRecorder.o(2513);
        return resource;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void p0(Activity activity, DialogInterface dialogInterface, int i10) {
        Intent intent = new Intent("android.settings.XIAOMI_ACCOUNT_SYNC_SETTINGS");
        intent.addFlags(268435456);
        activity.startActivity(intent);
    }

    public static String q(ResourceLocalProperties.ResourceStorageType resourceStorageType, String relativeFolder, String defaultFolder) {
        MethodRecorder.i(2503);
        if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.PRECUST) {
            defaultFolder = com.android.thememanager.basemodule.resource.constants.c.lk + relativeFolder;
        } else if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.DATA) {
            defaultFolder = (com.android.thememanager.basemodule.resource.constants.c.fk + relativeFolder).replace(com.android.thememanager.basemodule.resource.constants.c.dk, com.android.thememanager.basemodule.utils.device.b.d());
        } else if (g.h()) {
            if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.BUILDIN_EXTERNAL_STORAGE) {
                defaultFolder = com.android.thememanager.basemodule.resource.constants.b.f40920a + relativeFolder;
            } else if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.PLUGIN_SDCARD_STORAGE) {
                defaultFolder = com.android.thememanager.basemodule.resource.constants.b.f40922c + relativeFolder;
            }
        }
        MethodRecorder.o(2503);
        return defaultFolder;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void q0(Activity activity, DialogInterface dialogInterface, int i10) {
        Intent intent = new Intent("android.settings.XIAOMI_ACCOUNT_SYNC_SETTINGS");
        intent.addFlags(268435456);
        activity.startActivity(intent);
    }

    public static String r(String videoPath) {
        MethodRecorder.i(2550);
        String str = com.android.thememanager.basemodule.resource.constants.b.f40936n;
        File file = new File(str);
        if (!file.exists()) {
            file.mkdirs();
        }
        String str2 = str + miuix.core.util.e.f(videoPath) + com.android.thememanager.basemodule.resource.constants.c.Ik;
        File file2 = new File(str2);
        if (file2.exists()) {
            String absolutePath = file2.getAbsolutePath();
            MethodRecorder.o(2550);
            return absolutePath;
        }
        Bitmap bitmapCreateVideoThumbnail = ThumbnailUtils.createVideoThumbnail(videoPath, 2);
        if (bitmapCreateVideoThumbnail == null) {
            MethodRecorder.o(2550);
            return "";
        }
        String strA = com.android.thememanager.basemodule.utils.image.b.a(bitmapCreateVideoThumbnail, str2);
        MethodRecorder.o(2550);
        return strA;
    }

    public static void r0(BaseActivity activity, BaseFragment fragment, Intent intent) {
        MethodRecorder.i(2543);
        if (intent != null && intent.getStringExtra(a3.c.f207u0) == null && intent.getStringExtra(a3.c.f210v0) == null) {
            intent.putExtra(a3.c.f210v0, activity.g1());
            intent.putExtra(a3.c.f207u0, fragment == null ? activity.h1() : fragment.F1());
        }
        MethodRecorder.o(2543);
    }

    public static String s(InputStream is) {
        String str;
        MethodRecorder.i(2521);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[1024];
        while (true) {
            try {
                int i10 = is.read(bArr);
                if (i10 < 0) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i10);
            } catch (IOException e10) {
                e10.printStackTrace();
                str = null;
            }
        }
        str = new String(byteArrayOutputStream.toByteArray());
        MethodRecorder.o(2521);
        return str;
    }

    public static void s0(ResourceContext resContext, Intent intent) {
        MethodRecorder.i(2542);
        if (resContext != null && intent != null) {
            for (String str : ResourceContext.REQUEST_RES_PASS_EXTRA_ARRAY) {
                if (intent.getSerializableExtra(str) == null && resContext.getExtraMeta(str) != null) {
                    intent.putExtra(str, resContext.getExtraMeta(str));
                }
            }
            if (intent.getStringExtra("REQUEST_RESOURCE_CODE") == null) {
                intent.putExtra("REQUEST_RESOURCE_CODE", resContext.getResourceCode());
            }
        }
        MethodRecorder.o(2542);
    }

    public static String t(String ccyCode) {
        MethodRecorder.i(2557);
        if (!TextUtils.isEmpty(ccyCode)) {
            String strC = com.android.thememanager.basemodule.controller.a.d().c(ccyCode);
            if (!TextUtils.isEmpty(strC)) {
                MethodRecorder.o(2557);
                return strC;
            }
        }
        MethodRecorder.o(2557);
        return ccyCode;
    }

    public static Pair<Boolean, Integer> t0(Context context) {
        MethodRecorder.i(2545);
        SharedPreferences sharedPreferences = context.getSharedPreferences(f40907d, 0);
        Pair<Boolean, Integer> pair = new Pair<>(Boolean.valueOf(sharedPreferences.getBoolean(f40909f, false)), Integer.valueOf(sharedPreferences.getInt(f40908e, 0)));
        MethodRecorder.o(2545);
        return pair;
    }

    public static int u(int displayType) {
        int iA;
        MethodRecorder.i(2468);
        switch (displayType) {
            case 1:
            case 2:
            case 4:
                iA = 1;
                break;
            case 3:
            case 5:
                iA = 2;
                break;
            case 6:
            case 7:
            case 8:
            case 9:
                iA = 3;
                break;
            default:
                iA = com.android.thememanager.basemodule.resource.b.a(displayType);
                break;
        }
        MethodRecorder.o(2468);
        return iA;
    }

    private static void u0(TextView discountLabelTv, int discountPercent) {
        MethodRecorder.i(2534);
        if (discountPercent < 0 || discountPercent >= 100) {
            discountLabelTv.setVisibility(8);
        }
        discountLabelTv.setText(String.format("-%d%%", Integer.valueOf(100 - discountPercent)));
        discountLabelTv.setVisibility(0);
        MethodRecorder.o(2534);
    }

    public static String v(String ringtonePath, int current, int total) {
        MethodRecorder.i(2535);
        int iLastIndexOf = ringtonePath.lastIndexOf(46);
        if (iLastIndexOf < 0) {
            iLastIndexOf = ringtonePath.length();
        }
        String str = String.format("%s (%d/%d)", ringtonePath.substring(ringtonePath.lastIndexOf(File.separatorChar) + 1, iLastIndexOf), Integer.valueOf(current + 1), Integer.valueOf(total));
        MethodRecorder.o(2535);
        return str;
    }

    public static void v0(String path, FileHash cache) {
        MethodRecorder.i(2488);
        synchronized (f40905b) {
            try {
                f40905b.put(path, cache);
            } finally {
                MethodRecorder.o(2488);
            }
        }
    }

    public static int w(Context context) {
        MethodRecorder.i(2495);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.su);
        MethodRecorder.o(2495);
        return dimensionPixelSize;
    }

    public static void w0(String path, String hash) {
        MethodRecorder.i(2489);
        v0(path, new FileHash(new File(path), hash));
        MethodRecorder.o(2489);
    }

    public static int x(Context context) {
        MethodRecorder.i(2471);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.Md0);
        MethodRecorder.o(2471);
        return dimensionPixelSize;
    }

    private static void x0(Context context, int originPrice, int discountPrice, String moneyInfo, String[] tags, int discountPercent, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV, boolean isIv) {
        MethodRecorder.i(2533);
        originTV.setVisibility(0);
        originTV.getPaint().setFlags(0);
        discountTV.setVisibility(8);
        if (discountLabel != null) {
            discountLabel.setVisibility(8);
        }
        if (goFreeTV != null) {
            goFreeTV.setVisibility(8);
        }
        if (originPrice <= 0) {
            originTV.setTextSize(0, z.i(w2.b.g.Id0));
            originTV.getPaint().setFlags(1);
            originTV.getPaint().setFakeBoldText(true);
            originTV.setTextColor(z.f(w2.b.f.EO));
            originTV.setText(n(originPrice, moneyInfo));
        } else if (isIv && z2.e.h().showRewardUnlock()) {
            originTV.setVisibility(8);
            discountTV.setVisibility(8);
            if (goFreeTV != null) {
                goFreeTV.setVisibility(0);
            }
        } else {
            originTV.setText(n(originPrice, moneyInfo));
            if (originPrice == discountPrice || discountPrice < 0) {
                originTV.setTextColor(z.f(w2.b.f.B3));
                originTV.setTextSize(0, z.i(w2.b.g.Id0));
                originTV.getPaint().setFlags(1);
                originTV.getPaint().setFakeBoldText(true);
            } else {
                originTV.setTextColor(z.f(w2.b.f.EO));
                originTV.getPaint().setFlags(17);
                discountTV.setText(n(discountPrice, moneyInfo));
                discountTV.setVisibility(0);
                if (discountLabel != null) {
                    u0(discountLabel, discountPercent);
                }
            }
        }
        MethodRecorder.o(2533);
    }

    public static int y(Context context) {
        MethodRecorder.i(2470);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.Nd0);
        MethodRecorder.o(2470);
        return dimensionPixelSize;
    }

    public static void y0(Context context, UIImageWithLink item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        MethodRecorder.i(2531);
        x0(context, item.originPriceInCent, item.disCent, item.moneyInfo, item.tags, item.disPer, originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(2531);
    }

    public static int z(Context context) {
        MethodRecorder.i(2473);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(w2.b.g.Td0);
        MethodRecorder.o(2473);
        return dimensionPixelSize;
    }

    public static void z0(Context context, UIProduct item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        MethodRecorder.i(2530);
        x0(context, item.originPriceInCent, item.disCent, item.moneyInfo, item.tags, item.disPer, originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(2530);
    }
}
