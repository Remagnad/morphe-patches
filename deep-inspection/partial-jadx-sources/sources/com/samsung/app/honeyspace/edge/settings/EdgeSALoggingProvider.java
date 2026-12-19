package com.samsung.app.honeyspace.edge.settings;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import hi.a;
import wk.n;

/* JADX INFO: loaded from: classes2.dex */
public class EdgeSALoggingProvider extends ContentProvider {
    static {
        a.P0();
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0053  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.ContentProvider
    public final Bundle call(String str, String str2, Bundle bundle) {
        byte b3;
        long jClearCallingIdentity = Binder.clearCallingIdentity();
        try {
            Context context = getContext();
            if (context != null) {
                switch (str.hashCode()) {
                    case 332254352:
                        if (!str.equals(SALoggingConstants.SEND_SCREEN_LOG)) {
                            b3 = -1;
                        } else {
                            b3 = 1;
                        }
                        break;
                    case 700425714:
                        if (!str.equals(SALoggingConstants.SEND_EVENT_LOG)) {
                            b3 = -1;
                        } else {
                            b3 = 2;
                        }
                        break;
                    case 1193140895:
                        if (!str.equals(SALoggingConstants.SEND_EVENT_LOG_VALUE)) {
                            b3 = -1;
                        } else {
                            b3 = 4;
                        }
                        break;
                    case 1328677708:
                        if (!str.equals(SALoggingConstants.SEND_EVENT_LOG_WITHOUT_SI)) {
                            b3 = -1;
                        } else {
                            b3 = 5;
                        }
                        break;
                    case 1901023735:
                        if (!str.equals(SALoggingConstants.UPDATE_STATUS_LOGGING_ITEM)) {
                            b3 = -1;
                        } else {
                            b3 = 0;
                        }
                        break;
                    case 2116218083:
                        if (!str.equals(SALoggingConstants.SEND_EVENT_LOG_DETAIL)) {
                            b3 = -1;
                        } else {
                            b3 = 3;
                        }
                        break;
                    default:
                        b3 = -1;
                        break;
                }
                if (b3 == 0) {
                    if (n.f25114c == null) {
                        n.f25114c = new n();
                    }
                    n.f25114c.d(context);
                } else if (b3 == 1) {
                    SALoggingUtils.sendScreenLog(context, bundle.getString(SALoggingConstants.SCREEN_ID));
                } else if (b3 == 2) {
                    SALoggingUtils.sendEventLog(context, bundle.getString(SALoggingConstants.SCREEN_ID), bundle.getString(SALoggingConstants.EVENT_ID));
                } else if (b3 == 3) {
                    SALoggingUtils.sendEventLog(context, bundle.getString(SALoggingConstants.SCREEN_ID), bundle.getString(SALoggingConstants.EVENT_ID), bundle.getString("detail"));
                } else if (b3 == 4) {
                    SALoggingUtils.sendEventLog(context, bundle.getString(SALoggingConstants.SCREEN_ID), bundle.getString(SALoggingConstants.EVENT_ID), bundle.getLong("value"));
                } else if (b3 == 5) {
                    SALoggingUtils.sendEventLogWithoutSI(context, bundle.getString(SALoggingConstants.EVENT_ID), bundle.getString("detail"));
                }
            }
            return super.call(str, str2, bundle);
        } finally {
            Binder.restoreCallingIdentity(jClearCallingIdentity);
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        return false;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
