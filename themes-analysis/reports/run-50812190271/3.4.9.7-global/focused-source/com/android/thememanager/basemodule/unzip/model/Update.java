package com.android.thememanager.basemodule.unzip.model;

import androidx.annotation.Keep;
import com.miui.miapm.block.core.MethodRecorder;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
@Keep
public class Update {
    private a action;
    private File patch;
    private File source;
    private File target;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @Keep
    public static class File {
        private String digest;
        private String name;

        public String getDigest() {
            MethodRecorder.i(4217);
            String str = this.digest;
            MethodRecorder.o(4217);
            return str;
        }

        public String getName() {
            MethodRecorder.i(4215);
            String str = this.name;
            MethodRecorder.o(4215);
            return str;
        }

        public void setDigest(String digest) {
            MethodRecorder.i(4218);
            this.digest = digest;
            MethodRecorder.o(4218);
        }

        public void setName(String name) {
            MethodRecorder.i(4216);
            this.name = name;
            MethodRecorder.o(4216);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public enum a {
        UPDATE,
        CREATE,
        DELETE,
        REPLACE,
        KEEP;

        public static a valueOf(String name) {
            MethodRecorder.i(4202);
            a aVar = (a) Enum.valueOf(a.class, name);
            MethodRecorder.o(4202);
            return aVar;
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static a[] valuesCustom() {
            MethodRecorder.i(4201);
            a[] aVarArr = (a[]) values().clone();
            MethodRecorder.o(4201);
            return aVarArr;
        }
    }

    public a getAction() {
        MethodRecorder.i(4219);
        a aVar = this.action;
        MethodRecorder.o(4219);
        return aVar;
    }

    public File getPatch() {
        MethodRecorder.i(4223);
        File file = this.patch;
        MethodRecorder.o(4223);
        return file;
    }

    public File getSource() {
        MethodRecorder.i(4221);
        File file = this.source;
        MethodRecorder.o(4221);
        return file;
    }

    public File getTarget() {
        MethodRecorder.i(4225);
        File file = this.target;
        MethodRecorder.o(4225);
        return file;
    }

    public void setAction(a action) {
        MethodRecorder.i(4220);
        this.action = action;
        MethodRecorder.o(4220);
    }

    public void setPatch(File patch) {
        MethodRecorder.i(4224);
        this.patch = patch;
        MethodRecorder.o(4224);
    }

    public void setSource(File source) {
        MethodRecorder.i(4222);
        this.source = source;
        MethodRecorder.o(4222);
    }

    public void setTarget(File target) {
        MethodRecorder.i(4226);
        this.target = target;
        MethodRecorder.o(4226);
    }
}
