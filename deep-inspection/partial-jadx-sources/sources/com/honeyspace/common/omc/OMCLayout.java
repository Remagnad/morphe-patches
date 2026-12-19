package com.honeyspace.common.omc;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.SemSystemProperties;
import android.telephony.SubscriptionManager;
import android.text.TextUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import gi.k;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import javax.inject.Inject;
import k9.c;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class OMCLayout implements LogTag {
    private static final String CONFIG_COLUMN_BLOB = "blob";
    private static final String CONFIG_COLUMN_SERVICE = "service";
    private static final String CONFIG_COLUMN_SIM_ID = "sim_id";
    private static final String CONFIG_COLUMN_TYPE = "type";
    private static final String CONFIG_PROVIDER_URI = "content://com.samsung.android.sdm.config.provider/omc";
    public static final String CONFIG_SERVICE = "home";
    public static final String CONFIG_TYPE = "zip";
    public static final Companion Companion = new Companion(null);
    private static final String PERSIST_SIM_SLOT_CANONICAL_ID = "persist.sys.sec_cid";
    private static boolean isEmptyLayout;
    private final String tag = "OMCLayout";

    public final class CanonicalIDUtils implements LogTag {
        private final String tag = "CanonicalIDUtils";

        public CanonicalIDUtils() {
        }

        private final String getReadableSlotName(int i6) {
            return i6 == 0 ? "" : String.valueOf(i6 + 1);
        }

        private final int getSlotIndex() {
            int defaultSubscriptionId = SubscriptionManager.getDefaultSubscriptionId();
            if (defaultSubscriptionId == -1) {
                return -1;
            }
            return SubscriptionManager.getSlotIndex(defaultSubscriptionId);
        }

        public final String getCanonicalID() {
            int slotIndex = getSlotIndex();
            if (slotIndex == -1) {
                LogTagBuildersKt.info(this, "SlotIndex is invalid");
                return "";
            }
            String str = SemSystemProperties.get(OMCLayout.PERSIST_SIM_SLOT_CANONICAL_ID + getReadableSlotName(slotIndex), "");
            k.l(str, "get(\n                PER…         \"\"\n            )");
            return str;
        }

        @Override // com.honeyspace.common.log.LogTag
        public String getTag() {
            return this.tag;
        }
    }

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public OMCLayout() {
    }

    private final ZipInputStream extractZipEntries(byte[] bArr, String str) {
        try {
            ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(bArr);
            try {
                ZipInputStream zipInputStream = new ZipInputStream(byteArrayInputStream);
                while (true) {
                    try {
                        try {
                            ZipEntry nextEntry = zipInputStream.getNextEntry();
                            k.l(nextEntry, "it");
                            if (k.d(str + ".xml", nextEntry.getName())) {
                                LogTagBuildersKt.info(this, "entryName : " + nextEntry.getName());
                                c.l(zipInputStream, null);
                                c.l(byteArrayInputStream, null);
                                return zipInputStream;
                            }
                            zipInputStream.closeEntry();
                        } catch (Throwable th2) {
                            try {
                                try {
                                    zipInputStream.close();
                                    throw th2;
                                } catch (IOException e3) {
                                    throw new IllegalStateException(String.valueOf(e3).toString());
                                }
                            } catch (Throwable th3) {
                                try {
                                    throw th3;
                                } catch (Throwable th4) {
                                    c.l(zipInputStream, th3);
                                    throw th4;
                                }
                            }
                        }
                    } catch (IOException e10) {
                        throw new IllegalStateException(String.valueOf(e10).toString());
                    }
                    try {
                        throw th;
                    } catch (Throwable th5) {
                        c.l(byteArrayInputStream, th);
                        throw th5;
                    }
                }
            } catch (Throwable th6) {
                throw th6;
            }
        } catch (Exception e11) {
            throw new IllegalStateException(String.valueOf(e11).toString());
        }
    }

    /* JADX WARN: Code duplicated, block: B:18:0x006d  */
    public final ZipInputStream getInputStreamFromOMCProvider(Context context, String str) {
        byte[] blob;
        ZipInputStream zipInputStreamExtractZipEntries;
        k.m(context, "context");
        k.m(str, "fileName");
        String canonicalID = new CanonicalIDUtils().getCanonicalID();
        if (TextUtils.isEmpty(canonicalID)) {
            LogTagBuildersKt.info(this, "CcID is invalid");
            return null;
        }
        if (isEmptyLayout) {
            LogTagBuildersKt.info(this, "EmptyLayout, CcID: " + canonicalID);
            return null;
        }
        Cursor cursorQuery = context.getContentResolver().query(Uri.parse(CONFIG_PROVIDER_URI), null, "service = ? AND type = ? AND sim_id = ?", new String[]{"home", CONFIG_TYPE, canonicalID}, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.moveToFirst()) {
                    blob = cursorQuery.getBlob(cursorQuery.getColumnIndex(CONFIG_COLUMN_BLOB));
                } else {
                    blob = null;
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorQuery, th2);
                    throw th3;
                }
            }
        } else {
            blob = null;
        }
        if (blob != null) {
            LogTagBuildersKt.info(this, "read data CcID: " + canonicalID + ", data:" + blob.length);
            zipInputStreamExtractZipEntries = extractZipEntries(blob, str);
            isEmptyLayout = false;
        } else {
            LogTagBuildersKt.info(this, "read data CcID: " + canonicalID + ", EmptyLayout");
            isEmptyLayout = true;
            zipInputStreamExtractZipEntries = null;
        }
        c.l(cursorQuery, null);
        return zipInputStreamExtractZipEntries;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final void reset() {
        isEmptyLayout = false;
    }
}
