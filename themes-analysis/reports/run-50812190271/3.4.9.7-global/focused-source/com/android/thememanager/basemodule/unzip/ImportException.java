package com.android.thememanager.basemodule.unzip;

import com.miui.miapm.block.core.MethodRecorder;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class ImportException extends Exception {
    private static final long serialVersionUID = 1;
    private a errorType;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public enum a {
        UNZIP,
        PATCH,
        IMPORT,
        OTHER;

        public static a valueOf(String name) {
            MethodRecorder.i(4194);
            a aVar = (a) Enum.valueOf(a.class, name);
            MethodRecorder.o(4194);
            return aVar;
        }

        /* JADX INFO: renamed from: values, reason: to resolve conflict with enum method */
        public static a[] valuesCustom() {
            MethodRecorder.i(4193);
            a[] aVarArr = (a[]) values().clone();
            MethodRecorder.o(4193);
            return aVarArr;
        }
    }

    public ImportException() {
        this.errorType = a.OTHER;
    }

    public a getErrorType() {
        MethodRecorder.i(4170);
        a aVar = this.errorType;
        MethodRecorder.o(4170);
        return aVar;
    }

    public void setErrorType(a errorType) {
        MethodRecorder.i(4171);
        this.errorType = errorType;
        MethodRecorder.o(4171);
    }

    public ImportException(String detailMessage, Throwable throwable) {
        super(detailMessage, throwable);
        this.errorType = a.OTHER;
    }

    public ImportException(String detailMessage) {
        super(detailMessage);
        this.errorType = a.OTHER;
    }

    public ImportException(Throwable throwable) {
        super(throwable);
        this.errorType = a.OTHER;
    }

    public ImportException(a errorType) {
        a aVar = a.OTHER;
        this.errorType = errorType;
    }
}
