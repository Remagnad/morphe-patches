package com.android.thememanager.basemodule.unzip;

import androidx.constraintlayout.core.motion.utils.v;
import com.android.thememanager.basemodule.unzip.model.Update;
import com.android.thememanager.basemodule.unzip.model.UpdateBundle;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import java.io.IOException;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.ParserConfigurationException;
import miui.util.HashUtils;
import miui.util.Patcher;
import org.w3c.dom.Element;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.SAXException;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class h {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f60062f = "updates.xml";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected static final String f60063g = "updates";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected static final String f60064h = "update";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected static final String f60065i = "source";

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    protected static final String f60066j = "patch";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected static final String f60067k = "target";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected static final String f60068l = "source";

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected static final String f60069m = "target";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected static final String f60070n = "source_size";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected static final String f60071o = "target_size";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected static final String f60072p = "action";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    protected static final String f60073q = "digest";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private File f60074a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private UpdateBundle f60075b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Patcher f60076c = new Patcher();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private b f60077d = b.TRANSITIONAL;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Set<String> f60078e = new HashSet();

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f60079a;

        static {
            int[] iArr = new int[Update.a.valuesCustom().length];
            f60079a = iArr;
            try {
                iArr[Update.a.UPDATE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f60079a[Update.a.CREATE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f60079a[Update.a.DELETE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f60079a[Update.a.REPLACE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f60079a[Update.a.KEEP.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public enum b {
        LOOSE,
        TRANSITIONAL,
        STRICT;

        public static b valueOf(String name) {
            MethodRecorder.i(4285);
            b bVar = (b) Enum.valueOf(b.class, name);
            MethodRecorder.o(4285);
            return bVar;
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static b[] valuesCustom() {
            MethodRecorder.i(4284);
            b[] bVarArr = (b[]) values().clone();
            MethodRecorder.o(4284);
            return bVarArr;
        }
    }

    public h(File patchFolder) {
        this.f60074a = patchFolder;
        if (new File(patchFolder, f60062f).exists()) {
            this.f60075b = m(new File(patchFolder, f60062f));
        }
    }

    private void b(File sourceFile, File patchFile, File targetFile) {
        MethodRecorder.i(4322);
        targetFile.getParentFile().mkdirs();
        MethodRecorder.o(4322);
    }

    private void c(File sourceFile, File targetFile) {
        MethodRecorder.i(4323);
        if (sourceFile.exists()) {
            targetFile.getParentFile().mkdirs();
            miuix.core.util.f.c(sourceFile, targetFile);
        }
        MethodRecorder.o(4323);
    }

    private void d(Update update, File sourceFolder, File patchFolder, File targetFolder) throws UpdateException {
        MethodRecorder.i(4318);
        r(update.getPatch());
        r(update.getTarget());
        File file = new File(patchFolder, update.getPatch().getName());
        File file2 = new File(targetFolder, update.getTarget().getName());
        String strF = f(file, update.getPatch(), false);
        if (strF == null) {
            c(file, file2);
            MethodRecorder.o(4318);
        } else if (this.f60077d == b.LOOSE) {
            MethodRecorder.o(4318);
        } else {
            UpdateException updateException = new UpdateException(strF);
            MethodRecorder.o(4318);
            throw updateException;
        }
    }

    private void e(Update update, File sourceFolder, File patchFolder, File targetFolder) throws UpdateException {
        MethodRecorder.i(4319);
        r(update.getSource());
        String strF = f(new File(sourceFolder, update.getSource().getName()), update.getSource(), true);
        if (strF == null) {
            MethodRecorder.o(4319);
            return;
        }
        b bVar = this.f60077d;
        if (bVar == b.LOOSE || bVar == b.TRANSITIONAL) {
            MethodRecorder.o(4319);
        } else {
            UpdateException updateException = new UpdateException(strF);
            MethodRecorder.o(4319);
            throw updateException;
        }
    }

    private String f(File file, Update.File uf2, boolean enableIgnore) {
        MethodRecorder.i(4325);
        if (!file.exists()) {
            String str = file.getAbsolutePath() + " not exists";
            MethodRecorder.o(4325);
            return str;
        }
        if (file.isDirectory()) {
            String str2 = file.getAbsolutePath() + " is a folder";
            MethodRecorder.o(4325);
            return str2;
        }
        if (!enableIgnore || !this.f60078e.contains(uf2.getName())) {
            String digest = uf2.getDigest();
            String sha1 = HashUtils.getSHA1(file);
            if (!digest.equals(sha1)) {
                String str3 = file.getAbsolutePath() + " has digest " + digest + " but expected digest is " + sha1;
                MethodRecorder.o(4325);
                return str3;
            }
        }
        MethodRecorder.o(4325);
        return null;
    }

    private void l(Update update, File sourceFolder, File patchFolder, File targetFolder) throws UpdateException {
        MethodRecorder.i(4321);
        r(update.getSource());
        r(update.getTarget());
        File file = new File(sourceFolder, update.getSource().getName());
        File file2 = new File(targetFolder, update.getTarget().getName());
        String strF = f(file, update.getSource(), true);
        if (strF == null || this.f60077d == b.LOOSE) {
            c(file, file2);
            MethodRecorder.o(4321);
        } else {
            UpdateException updateException = new UpdateException(strF);
            MethodRecorder.o(4321);
            throw updateException;
        }
    }

    public static UpdateBundle m(File file) {
        MethodRecorder.i(4308);
        UpdateBundle updateBundle = new UpdateBundle();
        try {
            Element documentElement = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(file).getDocumentElement();
            updateBundle.setSourceDigest(documentElement.getAttribute("source"));
            updateBundle.setTargetDigest(documentElement.getAttribute(v.a.M));
            updateBundle.setSourceSize(Long.parseLong(documentElement.getAttribute(f60070n)));
            updateBundle.setTargetSize(Long.parseLong(documentElement.getAttribute(f60071o)));
            NodeList elementsByTagName = documentElement.getElementsByTagName("update");
            if (elementsByTagName != null && elementsByTagName.getLength() > 0) {
                for (int i10 = 0; i10 < elementsByTagName.getLength(); i10++) {
                    Element element = (Element) elementsByTagName.item(i10);
                    Update update = new Update();
                    update.setAction(Update.a.valueOf(element.getAttribute("action").toUpperCase(Locale.ENGLISH)));
                    NodeList childNodes = element.getChildNodes();
                    if (childNodes != null && childNodes.getLength() > 0) {
                        for (int i11 = 0; i11 < childNodes.getLength(); i11++) {
                            Node nodeItem = childNodes.item(i11);
                            if (nodeItem.getNodeType() == 1) {
                                Element element2 = (Element) nodeItem;
                                Update.File file2 = new Update.File();
                                file2.setName(element2.getTextContent());
                                file2.setDigest(element2.getAttribute(f60073q));
                                String tagName = element2.getTagName();
                                if ("source".equals(tagName)) {
                                    update.setSource(file2);
                                } else if (f60066j.equals(tagName)) {
                                    update.setPatch(file2);
                                } else if (v.a.M.equals(tagName)) {
                                    update.setTarget(file2);
                                }
                            }
                        }
                    }
                    updateBundle.addUpdate(update);
                }
            }
        } catch (IOException e10) {
            e10.printStackTrace();
        } catch (NumberFormatException e11) {
            e11.printStackTrace();
        } catch (ParserConfigurationException e12) {
            e12.printStackTrace();
        } catch (SAXException e13) {
            e13.printStackTrace();
        }
        MethodRecorder.o(4308);
        return updateBundle;
    }

    private void o(Update update, File sourceFolder, File patchFolder, File targetFolder) throws UpdateException {
        b bVar;
        MethodRecorder.i(4320);
        r(update.getSource());
        r(update.getPatch());
        r(update.getTarget());
        File file = new File(sourceFolder, update.getSource().getName());
        File file2 = new File(patchFolder, update.getPatch().getName());
        File file3 = new File(targetFolder, update.getTarget().getName());
        String strF = f(file, update.getSource(), true);
        String strF2 = f(file2, update.getPatch(), false);
        if (strF != null && (bVar = this.f60077d) != b.LOOSE && bVar != b.TRANSITIONAL) {
            UpdateException updateException = new UpdateException(strF);
            MethodRecorder.o(4320);
            throw updateException;
        }
        if (strF2 != null) {
            if (this.f60077d != b.LOOSE) {
                UpdateException updateException2 = new UpdateException(strF2);
                MethodRecorder.o(4320);
                throw updateException2;
            }
            c(file, file3);
        }
        c(file2, file3);
        MethodRecorder.o(4320);
    }

    private void q(Update update, File sourceFolder, File patchFolder, File targetFolder) throws UpdateException {
        MethodRecorder.i(4317);
        r(update.getSource());
        r(update.getPatch());
        r(update.getTarget());
        File file = new File(sourceFolder, update.getSource().getName());
        File file2 = new File(patchFolder, update.getPatch().getName());
        File file3 = new File(targetFolder, update.getTarget().getName());
        String strF = f(file, update.getSource(), true);
        String strF2 = f(file2, update.getPatch(), false);
        if (strF == null && strF2 == null) {
            b(file, file2, file3);
            String strF3 = f(file3, update.getTarget(), false);
            if (strF3 == null) {
                MethodRecorder.o(4317);
                return;
            } else {
                UpdateException updateException = new UpdateException(strF3);
                MethodRecorder.o(4317);
                throw updateException;
            }
        }
        if (this.f60077d == b.LOOSE) {
            c(file, file3);
            MethodRecorder.o(4317);
        } else {
            if (strF == null) {
                strF = strF2;
            }
            UpdateException updateException2 = new UpdateException(strF);
            MethodRecorder.o(4317);
            throw updateException2;
        }
    }

    private void r(Update.File file) throws UpdateException {
        MethodRecorder.i(4324);
        if (file != null && file.getName() != null && file.getDigest() != null) {
            MethodRecorder.o(4324);
        } else {
            UpdateException updateException = new UpdateException("missing required file declaration");
            MethodRecorder.o(4324);
            throw updateException;
        }
    }

    public void a(String sourceName) {
        MethodRecorder.i(4315);
        this.f60078e.add(sourceName);
        MethodRecorder.o(4315);
    }

    public String g() {
        MethodRecorder.i(4310);
        String sourceDigest = this.f60075b.getSourceDigest();
        MethodRecorder.o(4310);
        return sourceDigest;
    }

    public long h() {
        MethodRecorder.i(4312);
        long sourceSize = this.f60075b.getSourceSize();
        MethodRecorder.o(4312);
        return sourceSize;
    }

    public String i() {
        MethodRecorder.i(4311);
        String targetDigest = this.f60075b.getTargetDigest();
        MethodRecorder.o(4311);
        return targetDigest;
    }

    public long j() {
        MethodRecorder.i(4313);
        long targetSize = this.f60075b.getTargetSize();
        MethodRecorder.o(4313);
        return targetSize;
    }

    public boolean k() {
        MethodRecorder.i(4309);
        boolean z10 = this.f60075b != null;
        MethodRecorder.o(4309);
        return z10;
    }

    public void n(File sourceFolder, File targetFolder) throws UpdateException {
        MethodRecorder.i(4316);
        targetFolder.mkdirs();
        for (Update update : this.f60075b.getUpdates()) {
            int i10 = a.f60079a[update.getAction().ordinal()];
            if (i10 == 1) {
                q(update, sourceFolder, this.f60074a, targetFolder);
            } else if (i10 == 2) {
                d(update, sourceFolder, this.f60074a, targetFolder);
            } else if (i10 == 3) {
                e(update, sourceFolder, this.f60074a, targetFolder);
            } else if (i10 == 4) {
                o(update, sourceFolder, this.f60074a, targetFolder);
            } else if (i10 == 5) {
                l(update, sourceFolder, this.f60074a, targetFolder);
            }
        }
        MethodRecorder.o(4316);
    }

    public void p(b mode) {
        MethodRecorder.i(4314);
        this.f60077d = mode;
        MethodRecorder.o(4314);
    }
}
