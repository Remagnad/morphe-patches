package com.android.thememanager.basemodule.unzip;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
public class UpdateException extends Exception {
    private static final long serialVersionUID = 1;

    public UpdateException() {
    }

    public UpdateException(String detailMessage, Throwable throwable) {
        super(detailMessage, throwable);
    }

    public UpdateException(String detailMessage) {
        super(detailMessage);
    }

    public UpdateException(Throwable throwable) {
        super(throwable);
    }
}
