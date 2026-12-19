package com.samsung.context.sdk.samsunganalytics.internal.property;

import android.content.ContentValues;
import android.content.Context;
import android.net.Uri;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.internal.policy.PolicyUtils;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Validation;
import com.samsung.context.sdk.samsunganalytics.internal.sender.LogType;
import com.samsung.context.sdk.samsunganalytics.internal.sender.Sender;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.HashMap;
import java.util.Map;
import java.util.TimeZone;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public class PropertyLogSender {
    private final Configuration config;
    private final Context context;

    public PropertyLogSender(Context context, Configuration configuration) {
        this.context = context;
        this.config = configuration;
    }

    public int sendLog() {
        int iSend;
        Uri uriInsert;
        boolean zIsAgreement = this.config.getUserAgreement().isAgreement();
        if (!Utils.isProvidingDataSupported(this.context) && !zIsAgreement) {
            Debug.LogD("user do not agree Property");
            return 0;
        }
        Map<String, ?> all = Preferences.getPropertyPreferences(this.context).getAll();
        if (all == null || all.isEmpty()) {
            Debug.LogD("PropertyLogBuildClient", "No Property log");
            return 0;
        }
        if (this.config.isAlwaysRunningApp()) {
            Utils.registerReceiver(this.context, this.config);
        }
        String strMakeDelimiterString = Utils.makeDelimiterString(Validation.checkSizeLimit(all), Utils.Depth.TWO_DEPTH);
        if (!Utils.isSendProperty(this.context, Validation.sha256(strMakeDelimiterString))) {
            return 0;
        }
        Debug.LogI("Send Property Log");
        HashMap map = new HashMap();
        String strValueOf = String.valueOf(System.currentTimeMillis());
        map.put("ts", strValueOf);
        map.put("t", "pp");
        map.put("cp", strMakeDelimiterString);
        if (PolicyUtils.getSenderType() >= 3) {
            Uri uri = Uri.parse("content://com.sec.android.log.diagmonagent.sa/log");
            map.put("v", "6.05.062");
            map.put("tz", String.valueOf(TimeUnit.MILLISECONDS.toMinutes(TimeZone.getDefault().getRawOffset())));
            ContentValues contentValues = new ContentValues();
            contentValues.put("tcType", Integer.valueOf(this.config.isEnableUseInAppLogging() ? 1 : 0));
            contentValues.put("tid", this.config.getTrackingId());
            contentValues.put("logType", LogType.UIX.getAbbrev());
            contentValues.put("timeStamp", strValueOf);
            contentValues.put("agree", Integer.valueOf(zIsAgreement ? 1 : 0));
            contentValues.put("body", Utils.makeDelimiterString(map, Utils.Depth.ONE_DEPTH));
            if (!Utils.isSendingAppCommonSupported(this.context)) {
                Utils.addAppCommonData(this.context, contentValues, this.config);
            }
            if (Utils.isAddingContentValueKeyAllowed(this.context)) {
                contentValues.put("networkType", Integer.valueOf(this.config.getNetworkType()));
            }
            try {
                uriInsert = this.context.getContentResolver().insert(uri, contentValues);
            } catch (IllegalArgumentException e3) {
                Debug.logwingE("failed to send properties" + e3.getMessage());
                uriInsert = null;
            }
            if (uriInsert == null) {
                Debug.LogD("Property send fail");
                return 0;
            }
            iSend = Integer.parseInt(uriInsert.getLastPathSegment());
        } else {
            iSend = Sender.get(this.context, PolicyUtils.getSenderType(), this.config).send(map);
        }
        Debug.LogD("Send Property Log Result = " + iSend);
        return 0;
    }
}
