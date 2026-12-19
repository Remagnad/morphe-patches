package com.samsung.context.sdk.samsunganalytics.internal.sender.DMA;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public class SendLogTaskV2 implements b {
    private static final String AUTHORITY = "com.sec.android.log.diagmonagent.sa";
    int Type;
    ContentValues cv;
    private Context mContext;
    Uri commonUri = Uri.parse("content://com.sec.android.log.diagmonagent.sa/common");
    Uri logUri = Uri.parse("content://com.sec.android.log.diagmonagent.sa/log");
    Uri returnUri = null;

    public SendLogTaskV2(Context context, int i6, ContentValues contentValues) {
        this.mContext = context;
        this.Type = i6;
        this.cv = contentValues;
    }

    @Override // yl.b
    public int onFinish() {
        try {
            Uri uri = this.returnUri;
            if (uri != null) {
                int i6 = Integer.parseInt(uri.getLastPathSegment());
                Debug.LogD("SendLog Result = " + i6);
                boolean z2 = true;
                if (this.Type == 1) {
                    if (i6 != 0) {
                        z2 = false;
                    }
                    Preferences.getPreferences(this.mContext).edit().putBoolean(Preferences.PREFS_KEY_SEND_COMMON_SUCCESS, z2).apply();
                    Debug.LogD("Save Result = " + z2);
                }
            }
        } catch (Exception e3) {
            Debug.logwingW("failed to get send result" + e3.getMessage());
        }
        return 0;
    }

    @Override // yl.b
    public void run() {
        try {
            int i6 = this.Type;
            if (i6 == 1) {
                this.returnUri = this.mContext.getContentResolver().insert(this.commonUri, this.cv);
            } else if (i6 == 2) {
                this.returnUri = this.mContext.getContentResolver().insert(this.logUri, this.cv);
            }
        } catch (Exception e3) {
            Debug.logwingW("failed to send log" + e3.getMessage());
        }
    }
}
