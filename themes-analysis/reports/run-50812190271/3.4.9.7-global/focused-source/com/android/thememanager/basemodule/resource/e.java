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
import androidx.annotation.n1;
import androidx.annotation.q0;
import androidx.annotation.z;
import androidx.core.app.y;
import com.android.thememanager.basemodule.controller.local.PersistenceException;
import com.android.thememanager.basemodule.controller.v;
import com.android.thememanager.basemodule.model.RelatedResourceResolver;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.model.ResourceResolver;
import com.android.thememanager.basemodule.model.ThemeFilePath;
import com.android.thememanager.basemodule.model.v9.UIImageWithLink;
import com.android.thememanager.basemodule.model.v9.UIProduct;
import com.android.thememanager.basemodule.resource.model.PathEntry;
import com.android.thememanager.basemodule.resource.model.RelatedResource;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.resource.model.ResourceLocalProperties;
import com.android.thememanager.basemodule.utils.a3;
import com.android.thememanager.basemodule.utils.a4;
import com.android.thememanager.basemodule.utils.e4;
import com.android.thememanager.basemodule.utils.h3;
import com.android.thememanager.basemodule.utils.o;
import com.android.thememanager.basemodule.utils.o0;
import com.android.thememanager.basemodule.utils.o4;
import com.android.thememanager.basemodule.utils.p;
import com.android.thememanager.basemodule.utils.wallpaper.a0;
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
import miuix.appcompat.app.d2;
import miuix.appcompat.app.u;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public class e implements l3.c, com.android.thememanager.basemodule.resource.constants.c, l3.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static Map<String, b> f59346a = new HashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Map<String, a> f59347b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static String f59348c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f59349d = "local_resource_update";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f59350e = "local_update_resource_amount";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f59351f = "local_update_resource_shown";

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private static class a implements Serializable {
        private static final long serialVersionUID = 2;
        public String mHash;
        public long mModified;
        public long mSize;

        public a(File file, String hash) {
            this.mModified = file.lastModified();
            this.mSize = file.length();
            this.mHash = hash;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    private static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f59352a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f59353b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f59354c;

        public b(File file, long duration) {
            this.f59352a = file.lastModified();
            this.f59353b = file.length();
            this.f59354c = duration;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public interface c {
        void a(String path, long size, String hash);
    }

    private e() {
    }

    public static int A(Context context) {
        MethodRecorder.i(3514);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.JC0);
        MethodRecorder.o(3514);
        return dimensionPixelSize;
    }

    public static void A0(Context context, Resource item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        String[] strArrSplit;
        String[] strArr;
        MethodRecorder.i(3574);
        String tags = item.getTags();
        if (tags != null) {
            if (tags.contains(";")) {
                strArrSplit = tags.split(";");
            } else {
                strArr = new String[]{tags};
            }
            x0(context, item.getOriginPrice(), item.getDisCent(), item.getMoneyInfo(), strArr, item.getDisPer(), originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
            MethodRecorder.o(3574);
        }
        strArrSplit = null;
        strArr = strArrSplit;
        x0(context, item.getOriginPrice(), item.getDisCent(), item.getMoneyInfo(), strArr, item.getDisPer(), originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(3574);
    }

    public static int B(Context context, int buttonNum) {
        MethodRecorder.i(3515);
        if (buttonNum == 3) {
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.QC0);
            MethodRecorder.o(3515);
            return dimensionPixelSize;
        }
        int dimensionPixelSize2 = context.getResources().getDimensionPixelSize(h3.b.g.PC0);
        MethodRecorder.o(3515);
        return dimensionPixelSize2;
    }

    public static void B0(List<RelatedResource> relatedResources, ResourceLocalProperties.ResourceStorageType resourceStorageType) {
        MethodRecorder.i(3542);
        Iterator<RelatedResource> it = relatedResources.iterator();
        while (it.hasNext()) {
            it.next().setResourceStorageType(resourceStorageType);
        }
        MethodRecorder.o(3542);
    }

    public static int C() {
        MethodRecorder.i(3518);
        MethodRecorder.o(3518);
        return 5;
    }

    public static void C0(Resource resource, File metaFile) {
        MethodRecorder.i(3543);
        String absolutePath = metaFile.getAbsolutePath();
        ResourceLocalProperties.ResourceStorageType resourceStorageType = ResourceLocalProperties.ResourceStorageType.NONE;
        if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.su)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.SYSTEM;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.Iu)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.DATA;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.c.Pu)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.PRECUST;
        } else if (absolutePath.startsWith(com.android.thememanager.basemodule.resource.constants.b.f59304a)) {
            resourceStorageType = ResourceLocalProperties.ResourceStorageType.BUILDIN_EXTERNAL_STORAGE;
        } else {
            String str = com.android.thememanager.basemodule.resource.constants.b.f59308c;
            if (!TextUtils.isEmpty(str) && absolutePath.startsWith(str)) {
                resourceStorageType = ResourceLocalProperties.ResourceStorageType.PLUGIN_SDCARD_STORAGE;
            }
        }
        resource.setResourceStorageType(resourceStorageType);
        B0(resource.getParentResources(), resourceStorageType);
        B0(resource.getSubResources(), resourceStorageType);
        MethodRecorder.o(3543);
    }

    public static List<String> D(Resource resourceItem, ResourceContext resContext) {
        Uri defaultSoundInternalUri;
        MethodRecorder.i(3578);
        ArrayList arrayList = new ArrayList();
        Uri uriF = a4.f(new ResourceResolver(resourceItem, resContext).getContentPath());
        String strC = a4.c(uriF);
        if (!TextUtils.isEmpty(strC)) {
            arrayList.add(strC);
        } else if (!resourceItem.getThumbnails().isEmpty()) {
            String onlinePath = resourceItem.getThumbnails().get(0).getOnlinePath();
            if (onlinePath != null) {
                arrayList.add(onlinePath);
            }
        } else if (com.android.thememanager.basemodule.controller.b.N.equals(resourceItem.getLocalId()) && (defaultSoundInternalUri = ExtraRingtoneManager.getDefaultSoundInternalUri(ExtraRingtoneManager.getDefaultSoundType(uriF))) != null) {
            String path = defaultSoundInternalUri.getPath();
            if (new File(path).exists()) {
                arrayList.add(path);
            }
        }
        MethodRecorder.o(3578);
        return arrayList;
    }

    public static void D0(final Activity activity) {
        MethodRecorder.i(3581);
        new u.a(activity).setMessage(h3.b.s.UN).setPositiveButton(R.string.ok, new DialogInterface.OnClickListener() { // from class: com.android.thememanager.basemodule.resource.c
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i10) {
                e.b(activity, dialogInterface, i10);
            }
        }).setNegativeButton(R.string.cancel, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(3581);
    }

    public static int E() {
        MethodRecorder.i(3533);
        MethodRecorder.o(3533);
        return 2;
    }

    public static void E0(final Activity activity) {
        MethodRecorder.i(3582);
        new u.a(activity).setTitle(h3.b.s.dE).setMessage(String.format(o0.m(h3.b.s.cE), 5)).setPositiveButton(h3.b.s.RC, new DialogInterface.OnClickListener() { // from class: com.android.thememanager.basemodule.resource.d
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i10) {
                e.a(activity, dialogInterface, i10);
            }
        }).setNegativeButton(R.string.cancel, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(3582);
    }

    public static int F(Context context) {
        MethodRecorder.i(3535);
        int I = I(context);
        int iE = E();
        int iG = ((o4.j(context).x - (I * 2)) - (G(context) * (iE - 1))) / iE;
        MethodRecorder.o(3535);
        return iG;
    }

    public static void F0(int errorTextId, String errorAppendix) {
        MethodRecorder.i(3579);
        Context contextC = com.android.thememanager.basemodule.controller.a.e().c();
        String strValueOf = String.valueOf(contextC.getText(errorTextId));
        if (!TextUtils.isEmpty(errorAppendix)) {
            strValueOf = strValueOf + "\n error: " + errorAppendix;
        }
        Log.i("Error", strValueOf);
        h3.g(contextC, strValueOf, 1);
        MethodRecorder.o(3579);
    }

    public static int G(Context context) {
        MethodRecorder.i(3534);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.OB0);
        MethodRecorder.o(3534);
        return dimensionPixelSize;
    }

    public static void G0(Activity activity, String content) {
        MethodRecorder.i(3580);
        new u.a(activity).setTitle(h3.b.s.vF).setMessage(content).setPositiveButton(R.string.ok, (DialogInterface.OnClickListener) null).show();
        MethodRecorder.o(3580);
    }

    public static int H(Context context) {
        MethodRecorder.i(3513);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.QB0);
        MethodRecorder.o(3513);
        return dimensionPixelSize;
    }

    public static d2 H0(final Activity activity) {
        MethodRecorder.i(3583);
        d2 d2Var = new d2(activity);
        d2Var.Z0(0);
        d2Var.setCanceledOnTouchOutside(false);
        d2Var.m0(activity.getString(h3.b.s.lM));
        d2Var.show();
        MethodRecorder.o(3583);
        return d2Var;
    }

    public static int I(Context context) {
        MethodRecorder.i(3532);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.Vc);
        MethodRecorder.o(3532);
        return dimensionPixelSize;
    }

    public static Pair<String, String> I0(String title) {
        String strSubstring;
        MethodRecorder.i(3541);
        int iIndexOf = title.indexOf(com.android.thememanager.basemodule.resource.constants.c.Qv);
        if (iIndexOf > 0) {
            String strSubstring2 = title.substring(0, iIndexOf);
            strSubstring = title.substring(iIndexOf + 3);
            title = strSubstring2;
        } else {
            strSubstring = null;
        }
        Pair<String, String> pair = new Pair<>(title, strSubstring);
        MethodRecorder.o(3541);
        return pair;
    }

    public static Pair<Integer, Integer> J(Context context) {
        MethodRecorder.i(3517);
        int i10 = o4.j(context).x;
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(i10), Integer.valueOf((int) context.getResources().getFraction(h3.b.j.f166428s, i10, i10)));
        MethodRecorder.o(3517);
        return pair;
    }

    public static final ResourceContext J0(Activity activity) {
        MethodRecorder.i(3591);
        if (activity == null || !(activity instanceof com.android.thememanager.basemodule.ui.b)) {
            MethodRecorder.o(3591);
            return null;
        }
        ResourceContext resourceContext = ((com.android.thememanager.basemodule.ui.b) activity).getResourceContext();
        MethodRecorder.o(3591);
        return resourceContext;
    }

    public static String K(String path) {
        MethodRecorder.i(3528);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(3528);
            return null;
        }
        File file = new File(path);
        a aVar = f59347b.get(path);
        if (aVar == null || file.lastModified() != aVar.mModified || file.length() != aVar.mSize) {
            aVar = new a(file, HashUtils.getSHA1(new File(path)));
            v0(path, aVar);
        }
        String str = aVar.mHash;
        MethodRecorder.o(3528);
        return str;
    }

    public static void K0(String zipPath, String targetFolder, c listner) throws Throwable {
        MethodRecorder.i(3559);
        L0(zipPath, targetFolder, "", listner);
        MethodRecorder.o(3559);
    }

    public static String L(String filePath) {
        MethodRecorder.i(3539);
        String strF = miuix.core.util.f.f(filePath);
        int iLastIndexOf = strF.lastIndexOf(com.alibaba.android.arouter.utils.b.f52735h);
        if (iLastIndexOf > -1) {
            strF = strF.substring(0, iLastIndexOf);
        }
        MethodRecorder.o(3539);
        return strF;
    }

    public static void L0(String zipPath, String targetFolder, String matchPrefix, c listner) throws Throwable {
        MethodRecorder.i(3560);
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
                z3.a.a(zipFile2);
                MethodRecorder.o(3560);
            } catch (Throwable th) {
                th = th;
                zipFile = zipFile2;
                z3.a.a(zipFile);
                MethodRecorder.o(3560);
                throw th;
            }
        } catch (Throwable th2) {
            th = th2;
        }
    }

    public static String M() {
        MethodRecorder.i(3531);
        if (TextUtils.isEmpty(f59348c)) {
            f59348c = Integer.toHexString(m3.a.b().getResources().getColor(h3.b.f.zX)).substring(2);
        }
        String str = f59348c;
        MethodRecorder.o(3531);
        return str;
    }

    public static void M0(Context context, int updateResourceCnt, boolean canShown) {
        MethodRecorder.i(3586);
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(f59349d, 0).edit();
        editorEdit.clear();
        editorEdit.putInt(f59350e, updateResourceCnt);
        editorEdit.putBoolean(f59351f, canShown);
        editorEdit.apply();
        MethodRecorder.o(3586);
    }

    public static String N(Resource r10, ResourceContext resContext) {
        MethodRecorder.i(3558);
        String strN = TextUtils.isEmpty(r10.getContentPath()) ? com.android.thememanager.basemodule.download.b.n(r10, resContext) : r10.getContentPath();
        MethodRecorder.o(3558);
        return strN;
    }

    public static String N0(InputStream is, String filename) {
        MethodRecorder.i(3552);
        String strO0 = O0(is, filename, false);
        MethodRecorder.o(3552);
        return strO0;
    }

    public static long O(String path) {
        MethodRecorder.i(3553);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(3553);
            return -1L;
        }
        File file = new File(path);
        try {
            if (file.exists()) {
                b bVar = f59346a.get(path);
                if (bVar == null || file.lastModified() != bVar.f59352a || file.length() != bVar.f59353b) {
                    MediaPlayer mediaPlayer = new MediaPlayer();
                    mediaPlayer.setDataSource(path);
                    mediaPlayer.prepare();
                    int duration = mediaPlayer.getDuration();
                    mediaPlayer.release();
                    bVar = new b(file, duration);
                    synchronized (f59346a) {
                        try {
                            f59346a.put(path, bVar);
                        } finally {
                            MethodRecorder.o(3553);
                        }
                    }
                }
                return bVar.f59354c;
            }
        } catch (Exception unused) {
        }
        MethodRecorder.o(3553);
        return -1L;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005e  */
    public static String O0(InputStream is, String filename, boolean requestHash) throws Throwable {
        InputStream bufferedInputStream;
        Throwable th;
        MessageDigest messageDigest;
        MethodRecorder.i(3551);
        try {
            try {
                File file = new File(filename);
                miuix.core.util.f.j(file.getParentFile(), 509, -1, -1);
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
                                z3.a.a(is);
                                String hexString = messageDigest != null ? HashUtils.toHexString(messageDigest.digest()) : null;
                                MethodRecorder.o(3551);
                                return hexString;
                            }
                        } catch (Throwable th2) {
                            th = th2;
                            z3.a.a(bufferedInputStream);
                            MethodRecorder.o(3551);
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
                    z3.i.d(filename, 509);
                    miuix.core.util.f.d(is, new File(filename));
                    z3.i.d(filename, 509);
                    file.setLastModified(System.currentTimeMillis());
                } catch (Exception e12) {
                    e = e12;
                    e.printStackTrace();
                }
            } catch (Exception e13) {
                e = e13;
                messageDigest = null;
            }
            z3.a.a(is);
            if (messageDigest != null) {
            }
            MethodRecorder.o(3551);
            return hexString;
        } catch (Throwable th3) {
            bufferedInputStream = is;
            th = th3;
        }
    }

    public static String P(String filePath) {
        MethodRecorder.i(3540);
        String systemLocalizationFileName = ExtraRingtone.getSystemLocalizationFileName(m3.a.b(), filePath);
        if (systemLocalizationFileName == null) {
            systemLocalizationFileName = L(filePath);
        }
        MethodRecorder.o(3540);
        return systemLocalizationFileName;
    }

    public static boolean P0(ZipOutputStream out, File source, String targetFile, Set<String> entries) throws Throwable {
        BufferedInputStream bufferedInputStream;
        MethodRecorder.i(3526);
        boolean z10 = true;
        if (!source.exists()) {
            MethodRecorder.o(3526);
            return true;
        }
        if (entries != null && entries.contains(targetFile)) {
            MethodRecorder.o(3526);
            return false;
        }
        if (source.isDirectory()) {
            File[] fileArrListFiles = source.listFiles();
            if (fileArrListFiles != null) {
                if (targetFile.length() > 0) {
                    targetFile = miuix.core.util.f.k(targetFile);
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
            if (e4.P(source)) {
                MethodRecorder.o(3526);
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
                        z3.a.a(checkedInputStream);
                        z3.a.a(bufferedInputStream);
                        z10 = false;
                    } catch (Throwable th2) {
                        th = th2;
                        checkedInputStream = checkedInputStream2;
                        z3.a.a(checkedInputStream);
                        z3.a.a(bufferedInputStream);
                        MethodRecorder.o(3526);
                        throw th;
                    }
                }
                z3.a.a(checkedInputStream2);
                z3.a.a(bufferedInputStream);
            } catch (Exception unused3) {
                bufferedInputStream = null;
            } catch (Throwable th3) {
                th = th3;
                bufferedInputStream = null;
            }
        }
        MethodRecorder.o(3526);
        return z10;
    }

    public static int Q(Context context) {
        MethodRecorder.i(3510);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.kt0);
        MethodRecorder.o(3510);
        return dimensionPixelSize;
    }

    public static Resource R(Resource resource, ResourceContext context) {
        MethodRecorder.i(3548);
        Resource resourceS = S(resource, context.getThemeFilePath());
        MethodRecorder.o(3548);
        return resourceS;
    }

    public static Resource S(Resource resource, ThemeFilePath context) {
        MethodRecorder.i(3549);
        List<RelatedResource> parentResources = resource.getParentResources();
        if (parentResources == null || parentResources.size() <= 0) {
            MethodRecorder.o(3549);
            return null;
        }
        Resource resourceI = i(parentResources.get(0), context);
        MethodRecorder.o(3549);
        return resourceI;
    }

    public static String T(Context context, ResourceContext resContext, Resource resource) {
        MethodRecorder.i(3590);
        String string = (!"theme".equals(resContext.getResourceCode()) || resource.getIconCount() <= 0) ? "" : context.getResources().getString(h3.b.s.rD, Integer.valueOf(resource.getIconCount()));
        MethodRecorder.o(3590);
        return string;
    }

    public static String U(String resourceCode) {
        MethodRecorder.i(3537);
        if (com.android.thememanager.basemodule.resource.a.e(resourceCode)) {
            MethodRecorder.o(3537);
            return ".mtz";
        }
        if (com.android.thememanager.basemodule.resource.a.i(resourceCode)) {
            MethodRecorder.o(3537);
            return com.android.thememanager.basemodule.resource.constants.c.nv;
        }
        if (com.android.thememanager.basemodule.resource.a.d(resourceCode)) {
            MethodRecorder.o(3537);
            return com.android.thememanager.basemodule.resource.constants.c.ov;
        }
        if (com.android.thememanager.basemodule.resource.a.o(resourceCode) || com.android.thememanager.basemodule.resource.a.g(resourceCode)) {
            MethodRecorder.o(3537);
            return ".mtz";
        }
        MethodRecorder.o(3537);
        return ".mtz";
    }

    @q0
    public static int V(@androidx.annotation.o0 String resName) {
        MethodRecorder.i(3556);
        int identifier = m3.a.b().getResources().getIdentifier(resName, "string", Build.VERSION.SDK_INT < 31 ? "miui.system" : "android.miui");
        MethodRecorder.o(3556);
        return identifier;
    }

    public static Pair<Integer, Integer> W(Context context, boolean online, @z int previewRatio) {
        MethodRecorder.i(3516);
        int i10 = online ? h3.b.j.f166431v : h3.b.j.f166429t;
        Point pointJ = o4.j(context);
        Resources resources = context.getResources();
        int i11 = pointJ.x;
        int fraction = (int) resources.getFraction(i10, i11, i11);
        int fraction2 = (int) context.getResources().getFraction(h3.b.j.f166432w, fraction, fraction);
        if (previewRatio == h3.b.j.f166433x) {
            fraction = fraction2 >> 1;
        }
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(fraction), Integer.valueOf(fraction2));
        MethodRecorder.o(3516);
        return pair;
    }

    @q0
    public static String X(@androidx.annotation.o0 String resName) {
        MethodRecorder.i(3555);
        Resources resources = m3.a.b().getResources();
        int identifier = resources.getIdentifier(resName, "string", Build.VERSION.SDK_INT < 31 ? "miui.system" : "android.miui");
        if (identifier == 0) {
            MethodRecorder.o(3555);
            return null;
        }
        try {
            String string = resources.getString(identifier);
            MethodRecorder.o(3555);
            return string;
        } catch (Resources.NotFoundException unused) {
            MethodRecorder.o(3555);
            return null;
        }
    }

    public static String Y(Resource resource) {
        MethodRecorder.i(3597);
        String strA0 = a0(resource, com.android.thememanager.basemodule.resource.constants.c.xv);
        MethodRecorder.o(3597);
        return strA0;
    }

    @q0
    public static String Z(Resource resource) {
        MethodRecorder.i(3596);
        String strA0 = a0(resource, com.android.thememanager.basemodule.resource.constants.c.wv);
        MethodRecorder.o(3596);
        return strA0;
    }

    public static /* synthetic */ void a(Activity activity, DialogInterface dialogInterface, int i10) {
        Intent intent = new Intent("android.settings.XIAOMI_ACCOUNT_SYNC_SETTINGS");
        intent.addFlags(268435456);
        activity.startActivity(intent);
    }

    private static String a0(Resource resource, String prefix) {
        String next;
        MethodRecorder.i(3598);
        if (resource == null) {
            Log.w("ResourceHelper", "getThemeThumbnailPath fail because resource is null.");
            MethodRecorder.o(3598);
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
            if (!TextUtils.isEmpty(next) && next.contains(prefix) && (!com.android.thememanager.basemodule.utils.device.a.u0() || next.contains(com.android.thememanager.basemodule.resource.constants.c.yv))) {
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
                MethodRecorder.o(3598);
                return localPath;
            }
        }
        MethodRecorder.o(3598);
        return next;
    }

    public static /* synthetic */ void b(Activity activity, DialogInterface dialogInterface, int i10) {
        Intent intent = new Intent("android.settings.XIAOMI_ACCOUNT_SYNC_SETTINGS");
        intent.addFlags(268435456);
        activity.startActivity(intent);
    }

    public static Pair<Integer, Integer> b0(Context context, int displayType, int screenGap, int itemGap) {
        int iB;
        int i10;
        int i11;
        int fraction;
        MethodRecorder.i(3557);
        int iA = 1;
        switch (displayType) {
            case 1:
            case 2:
                iB = -1;
                break;
            case 3:
                iB = h3.b.j.B;
                iA = 2;
                break;
            case 4:
                iB = h3.b.j.D;
                break;
            case 5:
                iB = h3.b.j.A;
                iA = 2;
                break;
            case 6:
            case 7:
            case 9:
                i10 = h3.b.j.f166435z;
                iA = 3;
                iB = i10;
                break;
            case 8:
                i10 = h3.b.j.B;
                iA = 3;
                iB = i10;
                break;
            default:
                iB = com.android.thememanager.basemodule.resource.b.b(displayType);
                iA = com.android.thememanager.basemodule.resource.b.a(displayType);
                break;
        }
        if (iB > 0) {
            i11 = (((context instanceof Activity ? o4.r(context) : o4.j(context)).x - (screenGap * 2)) - ((iA - 1) * itemGap)) / iA;
            fraction = (int) context.getResources().getFraction(iB, i11, i11);
        } else {
            i11 = iB != -1 ? -2 : -1;
            fraction = i11;
        }
        Pair<Integer, Integer> pair = new Pair<>(Integer.valueOf(i11), Integer.valueOf(fraction));
        MethodRecorder.o(3557);
        return pair;
    }

    private static void c(String rootPath, String sourceFilePath, ZipOutputStream zos) throws IOException {
        MethodRecorder.i(3562);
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
        MethodRecorder.o(3562);
    }

    public static Pair<String, String> c0(String path) {
        MethodRecorder.i(3589);
        Pair<String, String> pairI0 = I0(L(path));
        MethodRecorder.o(3589);
        return pairI0;
    }

    public static Resource d() {
        MethodRecorder.i(3600);
        Resource resourceD = new v(com.android.thememanager.basemodule.controller.a.e().g().e("fonts")).a().d();
        MethodRecorder.o(3600);
        return resourceD;
    }

    @n1
    public static Resource d0(String code) {
        MethodRecorder.i(3593);
        ResourceContext resourceContextE = com.android.thememanager.basemodule.controller.a.e().g().e(code);
        List<Resource> listI = com.android.thememanager.basemodule.controller.a.e().g().l(resourceContextE).a().i(false, false);
        String strH = h(com.android.thememanager.basemodule.controller.a.a(), code);
        if (TextUtils.isEmpty(strH)) {
            MethodRecorder.o(3593);
            return null;
        }
        for (Resource resource : listI) {
            if (strH.equals(new ResourceResolver(resource, resourceContextE).getMetaPath())) {
                MethodRecorder.o(3593);
                return resource;
            }
        }
        MethodRecorder.o(3593);
        return null;
    }

    public static String e(String path) {
        MethodRecorder.i(3564);
        if (TextUtils.isEmpty(path)) {
            MethodRecorder.o(3564);
            return null;
        }
        String sha1 = HashUtils.getSHA1(new File(path));
        MethodRecorder.o(3564);
        return sha1;
    }

    public static boolean e0(@q0 Resource resource, @q0 String componentCode) {
        MethodRecorder.i(3594);
        if (resource == null || o0.o(resource.getSubResources())) {
            MethodRecorder.o(3594);
            return false;
        }
        if (TextUtils.isEmpty(componentCode)) {
            MethodRecorder.o(3594);
            return false;
        }
        Iterator<RelatedResource> it = resource.getSubResources().iterator();
        while (it.hasNext()) {
            if (componentCode.equals(it.next().getResourceCode())) {
                MethodRecorder.o(3594);
                return true;
            }
        }
        MethodRecorder.o(3594);
        return false;
    }

    public static String f(String title, String id2) {
        MethodRecorder.i(3588);
        String str = title + com.android.thememanager.basemodule.resource.constants.c.Qv + id2;
        MethodRecorder.o(3588);
        return str;
    }

    public static boolean f0(int displayType) {
        MethodRecorder.i(3519);
        boolean z10 = displayType == 3 || displayType == 5 || displayType == 6 || displayType == 8 || displayType == 7 || displayType == 9 || displayType == 100;
        MethodRecorder.o(3519);
        return z10;
    }

    public static boolean g(String sourceFilePath, String destinationZipFilePath) {
        MethodRecorder.i(3561);
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(destinationZipFilePath);
            ZipOutputStream zipOutputStream = new ZipOutputStream(fileOutputStream);
            c(sourceFilePath, sourceFilePath, zipOutputStream);
            zipOutputStream.close();
            fileOutputStream.close();
            MethodRecorder.o(3561);
            return true;
        } catch (IOException e10) {
            e10.printStackTrace();
            MethodRecorder.o(3561);
            return false;
        }
    }

    public static boolean g0(String path) {
        MethodRecorder.i(3523);
        boolean z10 = path != null && path.startsWith("/data");
        MethodRecorder.o(3523);
        return z10;
    }

    public static String h(Context context, String code) {
        String strR;
        MethodRecorder.i(3527);
        if ("ringtone".equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 1));
        } else if (com.android.thememanager.basemodule.analysis.i.f58339n3.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 2));
        } else if (y.K0.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, RingtoneManager.getActualDefaultRingtoneUri(context, 4));
        } else if ("message".equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, e4.d() ? RingtoneManager.getActualDefaultRingtoneUri(context, 16) : ExtraRingtoneManager.getDefaultSoundActualUri(context, 16));
        } else if (com.android.thememanager.basemodule.resource.constants.f.Mz.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, ExtraRingtoneManager.getDefaultSoundSettingUri(context, 64));
        } else if (com.android.thememanager.basemodule.resource.constants.f.Nz.equals(code)) {
            strR = com.android.thememanager.basemodule.ringtone.h.e(context, ExtraRingtoneManager.getDefaultSoundSettingUri(context, 128));
        } else {
            String strR2 = a3.r(code);
            if (!TextUtils.isEmpty(strR2) || "bootaudio".equals(code)) {
                strR = ((!"miwallpaper".equals(code) || a0.e(context) == 1) && (!"wallpaper".equals(code) || a0.e(context) == 0)) ? strR2 : null;
            } else {
                strR = o.r(code);
            }
        }
        MethodRecorder.o(3527);
        return strR;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0047  */
    public static boolean h0(String path) {
        boolean z10;
        MethodRecorder.i(3524);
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
        MethodRecorder.o(3524);
        return z10;
    }

    @q0
    public static Resource i(RelatedResource related, ThemeFilePath context) {
        MethodRecorder.i(3547);
        if (related != null) {
            n3.f fVar = new n3.f();
            try {
                String metaPath = new RelatedResourceResolver(related, context).getMetaPath();
                if (!TextUtils.isEmpty(metaPath)) {
                    Resource resourceA = fVar.a(new File(metaPath));
                    MethodRecorder.o(3547);
                    return resourceA;
                }
            } catch (PersistenceException e10) {
                e10.printStackTrace();
            }
        }
        MethodRecorder.o(3547);
        return null;
    }

    public static boolean i0(String path) {
        MethodRecorder.i(3550);
        boolean z10 = path != null && path.startsWith(com.android.thememanager.basemodule.resource.constants.c.Iu);
        MethodRecorder.o(3550);
        return z10;
    }

    private static String j(int price) {
        MethodRecorder.i(3570);
        double d10 = price / 100.0f;
        DecimalFormat decimalFormat = new DecimalFormat();
        decimalFormat.setMaximumFractionDigits(2);
        decimalFormat.setGroupingSize(3);
        String str = decimalFormat.format(d10);
        MethodRecorder.o(3570);
        return str;
    }

    public static boolean j0(String path) {
        MethodRecorder.i(3546);
        boolean z10 = path != null && path.startsWith("/data/system/theme_magic/");
        MethodRecorder.o(3546);
        return z10;
    }

    public static String k(int duration) {
        MethodRecorder.i(3571);
        int iMax = Math.max(duration / 1000, 1);
        Context contextC = com.android.thememanager.basemodule.controller.a.e().c();
        if (!"zh".equals(contextC.getResources().getConfiguration().locale.getLanguage())) {
            String str = String.format("%02d:%02d", Integer.valueOf(iMax / 60), Integer.valueOf(iMax % 60));
            MethodRecorder.o(3571);
            return str;
        }
        int i10 = iMax / 60;
        int i11 = iMax % 60;
        if (i10 == 0) {
            String string = contextC.getString(h3.b.s.f167523b5, Integer.valueOf(i11));
            MethodRecorder.o(3571);
            return string;
        }
        if (i11 == 0) {
            String string2 = contextC.getString(h3.b.s.f167504a5, Integer.valueOf(i10));
            MethodRecorder.o(3571);
            return string2;
        }
        String str2 = contextC.getString(h3.b.s.f167504a5, Integer.valueOf(i10)) + contextC.getString(h3.b.s.f167523b5, Integer.valueOf(i11));
        MethodRecorder.o(3571);
        return str2;
    }

    public static boolean k0(File file, ResourceContext resContext) {
        MethodRecorder.i(3538);
        if (!file.exists() || file.isDirectory() || file.getName().endsWith(com.android.thememanager.basemodule.resource.constants.c.Ev)) {
            MethodRecorder.o(3538);
            return false;
        }
        if (resContext.getResourceFormat() == 3 && file.length() > 52428800) {
            MethodRecorder.o(3538);
            return false;
        }
        if (resContext.getResourceFormat() == 2) {
            String lowerCase = file.getName().toLowerCase();
            if (!lowerCase.endsWith(".png") && !lowerCase.endsWith(com.android.thememanager.basemodule.resource.constants.c.nv) && !lowerCase.endsWith(".jpeg") && !lowerCase.endsWith(".bmp") && !lowerCase.endsWith(".heic") && !lowerCase.endsWith(com.android.thememanager.basemodule.resource.constants.c.lv)) {
                MethodRecorder.o(3538);
                return false;
            }
            if (file.length() > 52428800) {
                MethodRecorder.o(3538);
                return false;
            }
        }
        MethodRecorder.o(3538);
        return true;
    }

    public static String l(long size) {
        MethodRecorder.i(3565);
        double d10 = size;
        if (d10 < 1048576.0d) {
            String str = String.format("%.0fK", Double.valueOf(d10 / 1024.0d));
            MethodRecorder.o(3565);
            return str;
        }
        String str2 = String.format("%.1fM", Double.valueOf(d10 / 1048576.0d));
        MethodRecorder.o(3565);
        return str2;
    }

    public static boolean l0(int displayType) {
        MethodRecorder.i(3520);
        boolean z10 = true;
        if (displayType != 1 && displayType != 2 && displayType != 4) {
            z10 = false;
        }
        MethodRecorder.o(3520);
        return z10;
    }

    public static String m(UIProduct resource) {
        MethodRecorder.i(3567);
        String strO = o(resource.originPriceInCent, resource.moneyInfo);
        MethodRecorder.o(3567);
        return strO;
    }

    public static boolean m0(String path) {
        MethodRecorder.i(3522);
        boolean z10 = path != null && path.startsWith("/system/media/audio/alarms");
        MethodRecorder.o(3522);
        return z10;
    }

    public static String n(Resource resource) {
        MethodRecorder.i(3568);
        String strO = o(resource.getOriginPrice(), resource.getMoneyInfo());
        MethodRecorder.o(3568);
        return strO;
    }

    public static boolean n0(String path) {
        MethodRecorder.i(3521);
        boolean z10 = path != null && path.startsWith("/system/media/audio/notifications");
        MethodRecorder.o(3521);
        return z10;
    }

    public static String o(int price, String moneyInfo) {
        MethodRecorder.i(3569);
        String string = price == 0 ? com.android.thememanager.basemodule.controller.a.a().getString(h3.b.s.IE) : String.format("%s %s", j(price), u(moneyInfo));
        MethodRecorder.o(3569);
        return string;
    }

    public static boolean o0(String path) {
        MethodRecorder.i(3545);
        boolean z10 = path != null && (path.startsWith("/system") || path.startsWith("/product"));
        MethodRecorder.o(3545);
        return z10;
    }

    public static String p(Context context, int price) {
        String strSubstring;
        String string;
        MethodRecorder.i(3566);
        if (price == 0) {
            string = context.getString(h3.b.s.IE);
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
            string = strSubstring + context.getString(h3.b.s.JE);
        }
        MethodRecorder.o(3566);
        return string;
    }

    public static boolean p0(String resourceCode) {
        MethodRecorder.i(3595);
        boolean zEquals = TextUtils.equals("theme", resourceCode);
        MethodRecorder.o(3595);
        return zEquals;
    }

    public static Resource q(UIProduct product, boolean withLocal) {
        Resource resource;
        MethodRecorder.i(3554);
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
            a0.a(resource, str3, str4, withLocal);
        } else {
            resource = null;
        }
        MethodRecorder.o(3554);
        return resource;
    }

    public static boolean q0(String path) {
        MethodRecorder.i(3525);
        boolean z10 = path != null && path.startsWith(p.f60775b);
        MethodRecorder.o(3525);
        return z10;
    }

    public static String r(ResourceLocalProperties.ResourceStorageType resourceStorageType, String relativeFolder, String defaultFolder) {
        MethodRecorder.i(3544);
        if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.PRECUST) {
            defaultFolder = com.android.thememanager.basemodule.resource.constants.c.Pu + relativeFolder;
        } else if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.DATA) {
            defaultFolder = (com.android.thememanager.basemodule.resource.constants.c.Ju + relativeFolder).replace(com.android.thememanager.basemodule.resource.constants.c.Hu, com.android.thememanager.basemodule.utils.device.b.d());
        } else if (h.h()) {
            if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.BUILDIN_EXTERNAL_STORAGE) {
                defaultFolder = com.android.thememanager.basemodule.resource.constants.b.f59304a + relativeFolder;
            } else if (resourceStorageType == ResourceLocalProperties.ResourceStorageType.PLUGIN_SDCARD_STORAGE) {
                defaultFolder = com.android.thememanager.basemodule.resource.constants.b.f59308c + relativeFolder;
            }
        }
        MethodRecorder.o(3544);
        return defaultFolder;
    }

    public static void r0(com.android.thememanager.basemodule.ui.b activity, com.android.thememanager.basemodule.ui.c fragment, Intent intent) {
        MethodRecorder.i(3585);
        if (intent != null && intent.getStringExtra(l3.c.TF) == null && intent.getStringExtra(l3.c.UF) == null) {
            intent.putExtra(l3.c.UF, activity.getPageRef());
            intent.putExtra(l3.c.TF, fragment == null ? activity.getPageTrackId() : fragment.E1());
        }
        MethodRecorder.o(3585);
    }

    public static String s(String videoPath) {
        MethodRecorder.i(3592);
        String str = com.android.thememanager.basemodule.resource.constants.b.f59332o;
        File file = new File(str);
        if (!file.exists()) {
            file.mkdirs();
        }
        String str2 = str + miuix.core.util.f.f(videoPath) + com.android.thememanager.basemodule.resource.constants.c.nv;
        File file2 = new File(str2);
        if (file2.exists()) {
            String absolutePath = file2.getAbsolutePath();
            MethodRecorder.o(3592);
            return absolutePath;
        }
        Bitmap bitmapCreateVideoThumbnail = ThumbnailUtils.createVideoThumbnail(videoPath, 2);
        if (bitmapCreateVideoThumbnail == null) {
            MethodRecorder.o(3592);
            return "";
        }
        String strA = com.android.thememanager.basemodule.utils.image.b.a(bitmapCreateVideoThumbnail, str2);
        MethodRecorder.o(3592);
        return strA;
    }

    public static void s0(ResourceContext resContext, Intent intent) {
        MethodRecorder.i(3584);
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
        MethodRecorder.o(3584);
    }

    public static String t(InputStream is) {
        String str;
        MethodRecorder.i(3563);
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
        MethodRecorder.o(3563);
        return str;
    }

    public static Pair<Boolean, Integer> t0(Context context) {
        MethodRecorder.i(3587);
        SharedPreferences sharedPreferences = context.getSharedPreferences(f59349d, 0);
        Pair<Boolean, Integer> pair = new Pair<>(Boolean.valueOf(sharedPreferences.getBoolean(f59351f, false)), Integer.valueOf(sharedPreferences.getInt(f59350e, 0)));
        MethodRecorder.o(3587);
        return pair;
    }

    public static String u(String ccyCode) {
        MethodRecorder.i(3599);
        if (!TextUtils.isEmpty(ccyCode)) {
            String strD = com.android.thememanager.basemodule.controller.a.e().d(ccyCode);
            if (!TextUtils.isEmpty(strD)) {
                MethodRecorder.o(3599);
                return strD;
            }
        }
        MethodRecorder.o(3599);
        return ccyCode;
    }

    private static void u0(TextView discountLabelTv, int discountPercent) {
        MethodRecorder.i(3576);
        if (discountPercent < 0 || discountPercent >= 100) {
            discountLabelTv.setVisibility(8);
        }
        discountLabelTv.setText(String.format("-%d%%", Integer.valueOf(100 - discountPercent)));
        discountLabelTv.setVisibility(0);
        MethodRecorder.o(3576);
    }

    public static int v(int displayType) {
        int iA;
        MethodRecorder.i(3509);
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
        MethodRecorder.o(3509);
        return iA;
    }

    public static void v0(String path, a cache) {
        MethodRecorder.i(3529);
        synchronized (f59347b) {
            try {
                f59347b.put(path, cache);
            } finally {
                MethodRecorder.o(3529);
            }
        }
    }

    public static String w(String ringtonePath, int current, int total) {
        MethodRecorder.i(3577);
        int iLastIndexOf = ringtonePath.lastIndexOf(46);
        if (iLastIndexOf < 0) {
            iLastIndexOf = ringtonePath.length();
        }
        String str = String.format("%s (%d/%d)", ringtonePath.substring(ringtonePath.lastIndexOf(File.separatorChar) + 1, iLastIndexOf), Integer.valueOf(current + 1), Integer.valueOf(total));
        MethodRecorder.o(3577);
        return str;
    }

    public static void w0(String path, String hash) {
        MethodRecorder.i(3530);
        v0(path, new a(new File(path), hash));
        MethodRecorder.o(3530);
    }

    public static int x(Context context) {
        MethodRecorder.i(3536);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.UF);
        MethodRecorder.o(3536);
        return dimensionPixelSize;
    }

    private static void x0(Context context, int originPrice, int discountPrice, String moneyInfo, String[] tags, int discountPercent, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV, boolean isIv) {
        MethodRecorder.i(3575);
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
            originTV.setTextSize(0, o0.i(h3.b.g.vC0));
            originTV.getPaint().setFlags(1);
            originTV.getPaint().setFakeBoldText(true);
            originTV.setTextColor(o0.f(h3.b.f.rU));
            originTV.setText(o(originPrice, moneyInfo));
        } else if (isIv && k3.f.h().showRewardUnlock()) {
            originTV.setVisibility(8);
            discountTV.setVisibility(8);
            if (goFreeTV != null) {
                goFreeTV.setVisibility(0);
            }
        } else {
            originTV.setText(o(originPrice, moneyInfo));
            if (originPrice == discountPrice || discountPrice < 0) {
                originTV.setTextColor(o0.f(h3.b.f.f165372t5));
                originTV.setTextSize(0, o0.i(h3.b.g.vC0));
                originTV.getPaint().setFlags(1);
                originTV.getPaint().setFakeBoldText(true);
            } else {
                originTV.setTextColor(o0.f(h3.b.f.rU));
                originTV.getPaint().setFlags(17);
                discountTV.setText(o(discountPrice, moneyInfo));
                discountTV.setVisibility(0);
                if (discountLabel != null) {
                    u0(discountLabel, discountPercent);
                }
            }
        }
        MethodRecorder.o(3575);
    }

    public static int y(Context context) {
        MethodRecorder.i(3512);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.CC0);
        MethodRecorder.o(3512);
        return dimensionPixelSize;
    }

    public static void y0(Context context, UIImageWithLink item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        MethodRecorder.i(3573);
        x0(context, item.originPriceInCent, item.disCent, item.moneyInfo, item.tags, item.disPer, originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(3573);
    }

    public static int z(Context context) {
        MethodRecorder.i(3511);
        int dimensionPixelSize = context.getResources().getDimensionPixelSize(h3.b.g.DC0);
        MethodRecorder.o(3511);
        return dimensionPixelSize;
    }

    public static void z0(Context context, UIProduct item, TextView originTV, TextView discountTV, TextView discountLabel, View goFreeTV) {
        MethodRecorder.i(3572);
        x0(context, item.originPriceInCent, item.disCent, item.moneyInfo, item.tags, item.disPer, originTV, discountTV, discountLabel, goFreeTV, item.rewardTheme);
        MethodRecorder.o(3572);
    }
}
