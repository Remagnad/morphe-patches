package com.android.thememanager.basemodule.unzip;

import android.content.Context;
import android.text.TextUtils;
import com.android.thememanager.basemodule.controller.v;
import com.android.thememanager.basemodule.model.RelatedResourceResolver;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.model.ResourceResolver;
import com.android.thememanager.basemodule.resource.model.RelatedResource;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.resource.model.ResourceInfo;
import com.android.thememanager.basemodule.utils.LocaleUtils;
import com.android.thememanager.basemodule.utils.o;
import com.android.thememanager.basemodule.utils.q;
import com.google.firebase.analytics.FirebaseAnalytics;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import z3.i;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class g implements com.android.thememanager.basemodule.resource.constants.f {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static int f60047h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static int f60048i;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected ResourceContext f60049a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected v f60050b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected n3.e f60051c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Map<String, String> f60053e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Map<String, String> f60054f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected com.android.thememanager.basemodule.controller.strategy.b f60052d = new com.android.thememanager.basemodule.controller.strategy.g();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected Map<String, Map<String, String>> f60055g = new HashMap();

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    class a implements com.android.thememanager.basemodule.resource.e.c {
        a() {
        }

        @Override // com.android.thememanager.basemodule.resource.e.c
        public void a(String path, long size, String hash) {
            MethodRecorder.i(4286);
            com.android.thememanager.basemodule.resource.e.w0(path, hash);
            MethodRecorder.o(4286);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    protected static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public File f60057a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f60058b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public long f60059c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f60060d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f60061e;

        protected b() {
        }
    }

    public g(ResourceContext context) {
        this.f60049a = context;
    }

    private boolean B(File folder, Resource parent, Resource resource) {
        File file;
        Resource resource2;
        boolean z10;
        MethodRecorder.i(4167);
        String resourceCode = this.f60049a.getResourceCode();
        File file2 = new File(folder, o.f(resourceCode));
        boolean z11 = false;
        if (file2.exists()) {
            file = folder;
            resource2 = parent;
            if (y(file, file2, resource2, resource, resourceCode)) {
                z10 = true;
            }
            if (A(file, resource2) && z10) {
                z11 = true;
            }
            MethodRecorder.o(4167);
            return z11;
        }
        file = folder;
        resource2 = parent;
        z10 = false;
        if (A(file, resource2)) {
            z11 = true;
        }
        MethodRecorder.o(4167);
        return z11;
    }

    private Resource b(File folder, Resource parent, Resource resource, b eb2) {
        RelatedResource next;
        Resource resourceI;
        MethodRecorder.i(4166);
        Iterator<RelatedResource> it = resource.getParentResources().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!next.getResourceCode().equals(u()));
        Resource resource2 = (next == null || (resourceI = com.android.thememanager.basemodule.resource.e.i(next, this.f60049a.getThemeFilePath())) == null) ? parent : resourceI;
        File file = new File(folder, "description.xml");
        if (file.exists()) {
            H(resource, file);
            file.delete();
        }
        f(resource2, resource);
        String localId = resource2.getLocalId();
        if (localId == null) {
            localId = this.f60052d.a();
        }
        resource2.setLocalId(localId);
        resource2.setHash(eb2.f60058b);
        resource2.getLocalInfo().setSize(eb2.f60059c);
        String str = this.f60055g.get(folder.getAbsolutePath()).get(u());
        if (!TextUtils.isEmpty(str)) {
            miuix.core.util.f.c(new File(str), new File(new ResourceResolver(resource2, this.f60049a).getRightsPath()));
        }
        ArrayList arrayList = new ArrayList();
        int i10 = 0;
        while (true) {
            String[] strArr = com.android.thememanager.basemodule.resource.constants.f.JB;
            if (i10 >= strArr.length) {
                M(folder, new ResourceResolver(resource2, this.f60049a).getBuildInImageFolder(), resource2, arrayList, true);
                RelatedResource relatedResource = new RelatedResource();
                relatedResource.setLocalId(resource2.getLocalId());
                relatedResource.setResourceCode(u());
                g(new RelatedResourceResolver(relatedResource, this.f60049a).getContentPath());
                MethodRecorder.o(4166);
                return resource2;
            }
            arrayList.add(o.i(strArr[i10]));
            i10++;
        }
    }

    private Resource c(File folder, File file, Resource parent, Resource resource, String code) {
        MethodRecorder.i(4169);
        String localId = resource.getLocalId();
        if (localId == null) {
            localId = this.f60052d.a();
        }
        resource.setLocalId(localId);
        resource.setHash(com.android.thememanager.basemodule.resource.e.K(file.getAbsolutePath()));
        resource.getLocalInfo().setSize(file.length());
        M(folder, new ResourceResolver(resource, this.f60049a).getBuildInImageFolder(), resource, this.f60049a.getBuildInImagePrefixes(), false);
        if (t(u(), resource.getParentResources()) == null) {
            RelatedResource relatedResource = new RelatedResource();
            relatedResource.setLocalId(parent.getLocalId());
            relatedResource.setResourceCode(u());
            resource.addParentResources(relatedResource);
        }
        if (parent != null && parent.getLocalInfo() != null) {
            resource.getLocalInfo().setSubResourceType(parent.getLocalInfo().getSubResourceType());
        }
        MethodRecorder.o(4169);
        return resource;
    }

    private void k(File folder) {
        MethodRecorder.i(4165);
        if (folder == null) {
            MethodRecorder.o(4165);
            return;
        }
        File file = new File(folder, com.android.thememanager.basemodule.resource.constants.f.Ly);
        if (!file.exists()) {
            for (String str : com.android.thememanager.basemodule.resource.constants.f.dz) {
                File file2 = new File(folder, str);
                if (file2.exists()) {
                    file.delete();
                    file2.renameTo(file);
                    break;
                }
            }
        }
        File file3 = new File(folder, com.android.thememanager.basemodule.resource.constants.f.Ny);
        if (!file3.exists()) {
            for (String str2 : com.android.thememanager.basemodule.resource.constants.f.ez) {
                File file4 = new File(folder, str2);
                if (file4.exists()) {
                    file3.delete();
                    file4.renameTo(file3);
                    break;
                }
            }
        }
        if (!file.exists() && file3.exists()) {
            try {
                file.createNewFile();
                com.android.thememanager.basemodule.resource.e.w0(file.getAbsolutePath(), com.android.thememanager.basemodule.resource.e.K(file3.getAbsolutePath()));
            } catch (IOException e10) {
                e10.printStackTrace();
            }
        }
        MethodRecorder.o(4165);
    }

    private boolean y(File folder, File file, Resource parent, Resource resource, String code) {
        MethodRecorder.i(4168);
        Resource resourceC = c(folder, file, parent, resource, code);
        RelatedResource relatedResourceT = t(code, parent.getSubResources());
        if (relatedResourceT == null) {
            relatedResourceT = new RelatedResource();
            relatedResourceT.setLocalId(resourceC.getLocalId());
            relatedResourceT.setResourceCode(code);
            parent.addSubResources(relatedResourceT);
        }
        File file2 = new File(new RelatedResourceResolver(relatedResourceT, this.f60049a).getContentPath());
        file2.getParentFile().mkdirs();
        file2.delete();
        file.renameTo(file2);
        String str = this.f60055g.get(folder.getAbsolutePath()).get(code);
        if (!TextUtils.isEmpty(str)) {
            miuix.core.util.f.c(new File(str), new File(new ResourceResolver(resourceC, this.f60049a).getRightsPath()));
        }
        this.f60050b.a().b(resourceC);
        MethodRecorder.o(4168);
        return true;
    }

    protected boolean A(File folder, Resource parent) {
        boolean z10;
        MethodRecorder.i(4152);
        Iterator<String> it = this.f60053e.keySet().iterator();
        loop0: while (true) {
            z10 = true;
            while (true) {
                if (!it.hasNext()) {
                    break loop0;
                }
                String next = it.next();
                File file = new File(folder, next);
                if (file.exists()) {
                    if (!z(folder, file, parent, l(next)) || !z10) {
                        z10 = false;
                    }
                }
            }
        }
        for (File file2 : folder.listFiles()) {
            if (file2.isFile()) {
                z10 = z(folder, file2, parent, l(file2.getName())) && z10;
            }
        }
        MethodRecorder.o(4152);
        return z10;
    }

    protected String C(Resource resource) throws ImportException {
        MethodRecorder.i(4159);
        MethodRecorder.o(4159);
        return null;
    }

    protected String D(Resource resource) throws Throwable {
        MethodRecorder.i(4162);
        String strF = F(resource);
        MethodRecorder.o(4162);
        return strF;
    }

    public String E(Resource resource) throws ImportException {
        String strX;
        MethodRecorder.i(4130);
        try {
            try {
                this.f60051c = new n3.f();
                this.f60053e = r();
                this.f60054f = m();
                int resourceFormat = this.f60049a.getResourceFormat();
                if (resourceFormat == 1) {
                    strX = x(resource);
                } else if (resourceFormat == 2) {
                    strX = C(resource);
                } else if (resourceFormat == 3) {
                    strX = w(resource);
                } else if (resourceFormat != 4) {
                    strX = resourceFormat != 5 ? null : D(resource);
                } else {
                    strX = G(resource);
                }
                String downloadPath = resource.getDownloadPath();
                if (!TextUtils.isEmpty(downloadPath)) {
                    new File(downloadPath).delete();
                }
                MethodRecorder.o(4130);
                return strX;
            } catch (RuntimeException e10) {
                e10.printStackTrace();
                ImportException importException = new ImportException(e10);
                MethodRecorder.o(4130);
                throw importException;
            }
        } catch (Throwable th) {
            String downloadPath2 = resource.getDownloadPath();
            if (!TextUtils.isEmpty(downloadPath2)) {
                new File(downloadPath2).delete();
            }
            MethodRecorder.o(4130);
            throw th;
        }
    }

    protected String F(Resource resource) throws Throwable {
        MethodRecorder.i(4163);
        b bVarP = p(resource);
        File file = bVarP.f60057a;
        J(file);
        Resource resourceB = b(file, new Resource(), resource, bVarP);
        B(file, resourceB, resource);
        i.F(file.getAbsolutePath());
        a(resourceB, u());
        I(file);
        String strS = s(bVarP, resource);
        MethodRecorder.o(4163);
        return strS;
    }

    protected String G(Resource resource) throws Throwable {
        MethodRecorder.i(4161);
        String strF = F(resource);
        MethodRecorder.o(4161);
        return strF;
    }

    protected void H(Resource resource, File manifest) {
        MethodRecorder.i(4145);
        com.android.thememanager.basemodule.unzip.a aVar = new com.android.thememanager.basemodule.unzip.a(manifest);
        ResourceInfo localInfo = resource.getLocalInfo();
        ResourceInfo onlineInfo = resource.getOnlineInfo();
        resource.setLocalPlatform(aVar.j());
        resource.setFontWeightList(aVar.f());
        localInfo.setVersion(aVar.o());
        localInfo.setScreenRatio(aVar.l());
        localInfo.setAuthors(aVar.c());
        localInfo.setDesigners(aVar.e());
        localInfo.setTitles(aVar.n());
        localInfo.setDescriptions(aVar.d());
        localInfo.setMiuiAdapterVersion(aVar.i());
        localInfo.setWallpaperStyle(aVar.p());
        if (onlineInfo.getUpdatedTime() != 0) {
            localInfo.setUpdatedTime(onlineInfo.getUpdatedTime());
        }
        LocaleUtils.A(resource);
        localInfo.setSubResourceType(aVar.m());
        localInfo.setRearScreenEditable(aVar.q());
        localInfo.setThirdParties(aVar.t());
        localInfo.setSupportAon(aVar.s());
        localInfo.setIsRearScreenNeedLogin(aVar.r());
        MethodRecorder.o(4145);
    }

    protected void I(File folder) {
        MethodRecorder.i(4142);
        this.f60055g.remove(folder.getAbsolutePath());
        MethodRecorder.o(4142);
    }

    protected void J(File folder) throws Throwable {
        MethodRecorder.i(4141);
        this.f60055g.put(folder.getAbsolutePath(), n(new File(folder, com.android.thememanager.basemodule.resource.constants.c.Wu)));
        MethodRecorder.o(4141);
    }

    protected List<String> K(File folder, String targetFolder, List<String> images, String locale, String prefix, boolean isThumbnail) {
        MethodRecorder.i(4148);
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (String str : images) {
            if (str.startsWith(String.format(com.android.thememanager.basemodule.resource.constants.c.Bv, locale, prefix))) {
                if (isThumbnail) {
                    File file = new File(folder, str);
                    String name = file.getName();
                    arrayList.add(name);
                    miuix.core.util.f.c(file, new File(targetFolder + name));
                }
            } else if (str.startsWith(String.format(com.android.thememanager.basemodule.resource.constants.c.Av, locale, prefix))) {
                File file2 = new File(folder, str);
                String name2 = file2.getName();
                arrayList2.add(name2);
                miuix.core.util.f.c(file2, new File(targetFolder + name2));
            }
        }
        Collections.sort(arrayList);
        Collections.sort(arrayList2);
        if (isThumbnail) {
            arrayList2.addAll(0, arrayList);
        }
        MethodRecorder.o(4148);
        return arrayList2;
    }

    protected void L(File folder, String targetFolder, Resource resource, List<String> prefixes, Map<String, List<String>> imagesMap) {
        MethodRecorder.i(4147);
        for (String str : imagesMap.keySet()) {
            List<String> list = imagesMap.get(str);
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            resource.putBuildInThumbnails(str, arrayList);
            resource.putBuildInPreviews(str, arrayList2);
            for (String str2 : prefixes) {
                arrayList.addAll(K(folder, targetFolder, list, str, str2, true));
                arrayList2.addAll(K(folder, targetFolder, list, str, str2, false));
            }
        }
        MethodRecorder.o(4147);
    }

    protected void M(File folder, String targetFolder, Resource resource, List<String> prefixes, boolean isBundle) {
        MethodRecorder.i(4146);
        resource.clearBuildInThumbnails();
        resource.clearBuildInPreviews();
        File file = new File(folder, "preview");
        if (file.exists() && file.isDirectory()) {
            new File(targetFolder).mkdirs();
            Pattern patternCompile = Pattern.compile(com.android.thememanager.basemodule.resource.constants.c.zv);
            HashMap map = new HashMap();
            for (File file2 : file.listFiles()) {
                String name = file2.getName();
                Matcher matcher = patternCompile.matcher(name);
                if (matcher.find()) {
                    String strGroup = matcher.group(1);
                    List<String> arrayList = map.get(strGroup);
                    if (arrayList == null) {
                        arrayList = new ArrayList<>();
                        map.put(strGroup, arrayList);
                    }
                    arrayList.add(name);
                }
            }
            if (isBundle) {
                prefixes.add(0, com.android.thememanager.basemodule.resource.constants.c.Dv);
            }
            L(file, targetFolder, resource, prefixes, map);
            List<String> buildInThumbnails = resource.getBuildInThumbnails("preview");
            if (buildInThumbnails != null) {
                resource.putBuildInThumbnails("fallback", buildInThumbnails);
                resource.getBuildInThumbnailsMap().remove("preview");
            }
            List<String> buildInPreviews = resource.getBuildInPreviews("preview");
            if (buildInPreviews != null) {
                resource.putBuildInPreviews("fallback", buildInPreviews);
                resource.getBuildInPreviewsMap().remove("preview");
            }
            LocaleUtils.z(resource);
        }
        MethodRecorder.o(4146);
    }

    public void N(v controller) {
        MethodRecorder.i(4129);
        this.f60050b = controller;
        MethodRecorder.o(4129);
    }

    protected File O(Resource resource) throws Throwable {
        String str;
        MethodRecorder.i(4137);
        String str2 = new ResourceResolver(resource, this.f60049a).getDownloadFolder() + com.android.thememanager.basemodule.resource.constants.c.Su;
        if (resource.getOnlineId() != null) {
            str = str2 + resource.getOnlineId();
        } else {
            str = str2 + com.android.thememanager.basemodule.resource.e.L(resource.getDownloadPath());
        }
        String strK = miuix.core.util.f.k(str);
        try {
            com.android.thememanager.basemodule.resource.e.K0(resource.getDownloadPath(), strK, new a());
            File file = new File(strK);
            k(file);
            MethodRecorder.o(4137);
            return file;
        } catch (IOException e10) {
            q.b(e10);
            MethodRecorder.o(4137);
            return null;
        }
    }

    protected boolean a(Resource resource, String resourceCode) {
        MethodRecorder.i(4149);
        RelatedResource relatedResource = new RelatedResource();
        relatedResource.setLocalId(resource.getLocalId());
        relatedResource.setResourceCode(resourceCode);
        File file = new File(new RelatedResourceResolver(relatedResource, this.f60049a).getMetaPath());
        try {
            file.getParentFile().mkdirs();
            this.f60051c.b(file, resource);
            MethodRecorder.o(4149);
            return true;
        } catch (Exception unused) {
            MethodRecorder.o(4149);
            return false;
        }
    }

    protected Resource d(File folder, File file, Resource parent, String code) {
        Resource resourceI;
        MethodRecorder.i(4154);
        Resource resource = new Resource();
        resource.getLocalInfo().setScreenRatio(parent.getLocalInfo().getScreenRatio());
        RelatedResource relatedResourceT = t(code, parent.getSubResources());
        Resource resource2 = (relatedResourceT == null || (resourceI = com.android.thememanager.basemodule.resource.e.i(relatedResourceT, this.f60049a.getThemeFilePath())) == null) ? resource : resourceI;
        f(resource2, parent);
        String localId = resource2.getLocalId();
        if (localId == null) {
            localId = this.f60052d.a();
        }
        resource2.setLocalId(localId);
        resource2.setHash(com.android.thememanager.basemodule.resource.e.K(file.getAbsolutePath()));
        resource2.getLocalInfo().setSize(file.length());
        String str = this.f60055g.get(folder.getAbsolutePath()).get(code);
        if (!TextUtils.isEmpty(str)) {
            miuix.core.util.f.c(new File(str), new File(new ResourceResolver(resource2, this.f60049a).getRightsPath()));
        }
        M(folder, new ResourceResolver(parent, this.f60049a).getBuildInImageFolder(), resource2, o(code), false);
        if (t(u(), resource2.getParentResources()) == null) {
            RelatedResource relatedResource = new RelatedResource();
            relatedResource.setLocalId(parent.getLocalId());
            relatedResource.setResourceCode(u());
            resource2.addParentResources(relatedResource);
        }
        MethodRecorder.o(4154);
        return resource2;
    }

    protected Resource e(File folder, Resource resource, b eb2) {
        MethodRecorder.i(4144);
        String localId = resource.getLocalId();
        if (localId == null) {
            localId = this.f60052d.a();
        }
        resource.setLocalId(localId);
        resource.setHash(eb2.f60058b);
        resource.getLocalInfo().setSize(eb2.f60059c);
        String str = this.f60055g.get(folder.getAbsolutePath()).get(this.f60049a.getResourceCode());
        if (!TextUtils.isEmpty(str)) {
            File file = new File(new ResourceResolver(resource, this.f60049a).getRightsPath());
            file.getParentFile().mkdirs();
            miuix.core.util.f.c(new File(str), file);
        }
        File file2 = new File(folder, "description.xml");
        if (file2.exists()) {
            H(resource, file2);
            file2.delete();
        }
        M(folder, new ResourceResolver(resource, this.f60049a).getBuildInImageFolder(), resource, this.f60049a.getBuildInImagePrefixes(), true);
        MethodRecorder.o(4144);
        return resource;
    }

    protected void f(Resource target, Resource source) {
        MethodRecorder.i(4157);
        target.setAssemblyId(source.getAssemblyId());
        target.setProductId(source.getProductId());
        target.setLocalPlatform(source.getLocalPlatform());
        target.getLocalInfo().updateFrom(source.getLocalInfo());
        target.setFontWeightList(source.getFontWeightList());
        target.setMiuiAdapterVersion(source.getMiuiAdapterVersion());
        target.setWallpaperStyle(source.getWallpaperStyle());
        target.setIsRearScreenNeedLogin(source.getIsRearScreenNeedLogin());
        target.getLocalInfo().setSubResourceType(source.getLocalInfo().getSubResourceType());
        target.getLocalInfo().setRearScreenEditable(source.getLocalInfo().isRearScreenEditable());
        target.getLocalInfo().setThirdParties(source.getLocalInfo().isThirdParties());
        target.getLocalInfo().setSupportAon(source.getLocalInfo().isSupportAon());
        MethodRecorder.o(4157);
    }

    protected boolean g(String filePath) {
        MethodRecorder.i(4151);
        try {
            File file = new File(filePath);
            file.getParentFile().mkdirs();
            file.delete();
            file.createNewFile();
            MethodRecorder.o(4151);
            return true;
        } catch (IOException e10) {
            e10.printStackTrace();
            MethodRecorder.o(4151);
            return false;
        }
    }

    protected void h(File folder, Map<String, List<String>> buildInImagesMap) {
        MethodRecorder.i(4139);
        File file = new File(folder, "preview");
        file.mkdirs();
        Iterator<Map.Entry<String, List<String>>> it = buildInImagesMap.entrySet().iterator();
        while (it.hasNext()) {
            Iterator<String> it2 = it.next().getValue().iterator();
            while (it2.hasNext()) {
                File file2 = new File(it2.next());
                miuix.core.util.f.c(file2, new File(file, file2.getName()));
            }
        }
        MethodRecorder.o(4139);
    }

    protected void i(File folder, Resource resource) {
        MethodRecorder.i(4140);
        try {
            new File(folder, "description.xml").createNewFile();
        } catch (IOException e10) {
            e10.printStackTrace();
        }
        MethodRecorder.o(4140);
    }

    protected void j(File folder, Resource resource) {
        MethodRecorder.i(4138);
        folder.mkdirs();
        List<RelatedResource> subResources = resource.getSubResources();
        if (subResources.size() > 0) {
            for (RelatedResource relatedResource : subResources) {
                File file = new File(new RelatedResourceResolver(relatedResource, this.f60049a.getThemeFilePath()).getContentPath());
                File file2 = new File(folder, q(relatedResource.getResourceCode()));
                file2.getParentFile().mkdirs();
                miuix.core.util.f.c(file, file2);
                ResourceResolver resourceResolver = new ResourceResolver(com.android.thememanager.basemodule.resource.e.i(relatedResource, this.f60049a.getThemeFilePath()), this.f60049a);
                h(folder, resourceResolver.getBuildInThumbnailsMap());
                h(folder, resourceResolver.getBuildInPreviewsMap());
            }
        } else {
            File file3 = new File(new ResourceResolver(resource, this.f60049a).getContentPath());
            File file4 = new File(folder, q(this.f60049a.getResourceCode()));
            file4.getParentFile().mkdirs();
            miuix.core.util.f.c(file3, file4);
        }
        ResourceResolver resourceResolver2 = new ResourceResolver(resource, this.f60049a);
        h(folder, resourceResolver2.getBuildInThumbnailsMap());
        h(folder, resourceResolver2.getBuildInPreviewsMap());
        i(folder, resource);
        MethodRecorder.o(4138);
    }

    protected String l(String identity) {
        MethodRecorder.i(4133);
        String str = this.f60053e.get(identity);
        if (str != null) {
            identity = str;
        }
        MethodRecorder.o(4133);
        return identity;
    }

    protected Map<String, String> m() {
        MethodRecorder.i(4132);
        Map<String, String> mapD = o.d();
        MethodRecorder.o(4132);
        return mapD;
    }

    /* JADX WARN: Code duplicated, block: B:47:0x0059 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    protected Map<String, String> n(File rightsFolder) throws Throwable {
        ObjectInputStream objectInputStream;
        Throwable th;
        Exception e10;
        MethodRecorder.i(4164);
        Map<String, String> map = new HashMap<>();
        if (rightsFolder != null && rightsFolder.isDirectory()) {
            File file = new File(rightsFolder, com.android.thememanager.basemodule.resource.constants.c.Rv);
            if (file.isFile()) {
                try {
                    objectInputStream = new ObjectInputStream(new FileInputStream(file));
                    try {
                        try {
                            Map<String, String> map2 = (Map) objectInputStream.readObject();
                            try {
                                objectInputStream.close();
                            } catch (IOException e11) {
                                e11.printStackTrace();
                            }
                            map = map2;
                        } catch (Exception e12) {
                            e10 = e12;
                            e10.printStackTrace();
                            if (objectInputStream != null) {
                                try {
                                    objectInputStream.close();
                                } catch (IOException e13) {
                                    e13.printStackTrace();
                                }
                            }
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        if (objectInputStream != null) {
                            try {
                                objectInputStream.close();
                            } catch (IOException e14) {
                                e14.printStackTrace();
                            }
                        }
                        MethodRecorder.o(4164);
                        throw th;
                    }
                } catch (Exception e15) {
                    objectInputStream = null;
                    e10 = e15;
                } catch (Throwable th3) {
                    objectInputStream = null;
                    th = th3;
                    if (objectInputStream != null) {
                        objectInputStream.close();
                    }
                    MethodRecorder.o(4164);
                    throw th;
                }
                file.delete();
            }
        }
        MethodRecorder.o(4164);
        return map;
    }

    protected List<String> o(String code) {
        MethodRecorder.i(4158);
        ArrayList arrayList = new ArrayList();
        arrayList.add(o.i(code));
        MethodRecorder.o(4158);
        return arrayList;
    }

    protected b p(Resource resource) throws Throwable {
        MethodRecorder.i(4135);
        b bVar = new b();
        File fileO = O(resource);
        if (fileO == null || !fileO.isDirectory()) {
            ImportException importException = new ImportException(ImportException.a.UNZIP);
            MethodRecorder.o(4135);
            throw importException;
        }
        if (new h(fileO).k()) {
            com.android.thememanager.basemodule.analysis.h.q(com.android.thememanager.basemodule.analysis.i.A0, FirebaseAnalytics.d.f106788p, com.android.thememanager.basemodule.analysis.i.T4);
        } else {
            bVar.f60057a = fileO;
            bVar.f60058b = com.android.thememanager.basemodule.resource.e.K(resource.getDownloadPath());
            bVar.f60059c = new File(resource.getDownloadPath()).length();
        }
        MethodRecorder.o(4135);
        return bVar;
    }

    protected String q(String code) {
        MethodRecorder.i(4134);
        String str = this.f60054f.get(code);
        if (str != null) {
            code = str;
        }
        MethodRecorder.o(4134);
        return code;
    }

    protected Map<String, String> r() {
        MethodRecorder.i(4131);
        Map<String, String> mapG = o.g();
        MethodRecorder.o(4131);
        return mapG;
    }

    protected String s(b eb2, Resource resource) {
        String str;
        MethodRecorder.i(4143);
        Context contextC = com.android.thememanager.basemodule.controller.a.e().c();
        if (eb2.f60060d) {
            f60047h++;
            f60048i = (int) (((long) f60048i) + eb2.f60061e);
            str = String.format(contextC.getString(h3.b.s.oD), Integer.valueOf(f60047h), com.android.thememanager.basemodule.resource.e.l(f60048i));
        } else {
            str = null;
        }
        MethodRecorder.o(4143);
        return str;
    }

    protected RelatedResource t(String code, List<RelatedResource> relatedResources) {
        MethodRecorder.i(4155);
        for (RelatedResource relatedResource : relatedResources) {
            if (code.equals(relatedResource.getResourceCode())) {
                MethodRecorder.o(4155);
                return relatedResource;
            }
        }
        MethodRecorder.o(4155);
        return null;
    }

    protected String u() {
        MethodRecorder.i(4156);
        MethodRecorder.o(4156);
        return "theme";
    }

    protected File v(h manager, File folder, Resource resource) throws ImportException {
        MethodRecorder.i(4136);
        Resource resourceS = com.android.thememanager.basemodule.resource.e.S(resource, this.f60049a.getThemeFilePath());
        if (resourceS != null) {
            resource = resourceS;
        }
        if (!manager.g().equals(resource.getHash())) {
            ImportException importException = new ImportException(ImportException.a.PATCH);
            MethodRecorder.o(4136);
            throw importException;
        }
        File file = new File(folder.getParent(), folder.getName() + ".original");
        File file2 = new File(folder.getParent(), folder.getName() + ".updated");
        j(file, resource);
        try {
            try {
                manager.a("description.xml");
                manager.n(file, file2);
                i.F(file.getAbsolutePath());
                i.F(folder.getAbsolutePath());
                MethodRecorder.o(4136);
                return file2;
            } catch (UpdateException e10) {
                e10.printStackTrace();
                i.F(file2.getAbsolutePath());
                ImportException importException2 = new ImportException(ImportException.a.PATCH);
                MethodRecorder.o(4136);
                throw importException2;
            }
        } catch (Throwable th) {
            i.F(file.getAbsolutePath());
            i.F(folder.getAbsolutePath());
            MethodRecorder.o(4136);
            throw th;
        }
    }

    protected String w(Resource resource) throws ImportException {
        MethodRecorder.i(4160);
        MethodRecorder.o(4160);
        return null;
    }

    protected String x(Resource resource) throws Throwable {
        MethodRecorder.i(4150);
        b bVarP = p(resource);
        File file = bVarP.f60057a;
        J(file);
        Resource resourceE = e(file, resource, bVarP);
        g(new ResourceResolver(resourceE, this.f60049a).getContentPath());
        A(file, resourceE);
        i.F(file.getAbsolutePath());
        this.f60050b.a().b(resourceE);
        I(file);
        String strS = s(bVarP, resourceE);
        MethodRecorder.o(4150);
        return strS;
    }

    protected boolean z(File folder, File file, Resource parent, String code) {
        MethodRecorder.i(4153);
        Resource resourceD = d(folder, file, parent, code);
        RelatedResource relatedResourceT = t(code, parent.getSubResources());
        if (relatedResourceT == null) {
            relatedResourceT = new RelatedResource();
            relatedResourceT.setLocalId(resourceD.getLocalId());
            relatedResourceT.setResourceCode(code);
            parent.addSubResources(relatedResourceT);
        }
        File file2 = new File(new RelatedResourceResolver(relatedResourceT, this.f60049a).getContentPath());
        file2.getParentFile().mkdirs();
        file2.delete();
        file.renameTo(file2);
        a(resourceD, code);
        MethodRecorder.o(4153);
        return true;
    }
}
