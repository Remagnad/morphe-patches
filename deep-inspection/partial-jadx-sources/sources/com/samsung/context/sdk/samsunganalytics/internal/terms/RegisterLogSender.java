package com.samsung.context.sdk.samsunganalytics.internal.terms;

import android.app.Application;
import android.content.ContentValues;
import android.content.Intent;
import android.net.Uri;
import com.samsung.context.sdk.samsunganalytics.Configuration;
import com.samsung.context.sdk.samsunganalytics.internal.policy.PolicyUtils;
import com.samsung.context.sdk.samsunganalytics.internal.sender.DMA.DMALogSender;
import com.samsung.context.sdk.samsunganalytics.internal.sender.Sender;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.ArrayList;
import java.util.Map;
import yl.a;

/* JADX INFO: loaded from: classes2.dex */
public class RegisterLogSender {
    private static final int API_TYPE_DELETE_APP_DATA = 11;
    private static final String URI_SEND_REGISTRATION_HISTORY = "content://com.sec.android.log.diagmonagent.sa/registrationHistory";
    private final Application application;
    private final Configuration config;
    private final String deviceId;
    private final RegisterType registerType;

    public RegisterLogSender(Application application, Configuration configuration, RegisterType registerType) {
        this.application = application;
        this.config = configuration;
        this.deviceId = configuration.getDeviceId();
        this.registerType = registerType;
    }

    private a buildCallback(final String str, final long j10) {
        return new a() { // from class: com.samsung.context.sdk.samsunganalytics.internal.terms.RegisterLogSender.1
            private void sendRegistrationResult(boolean z2) {
                if (Utils.isDeletionOfSensitiveDataSupported(RegisterLogSender.this.application.getApplicationContext())) {
                    Uri uri = Uri.parse(RegisterLogSender.URI_SEND_REGISTRATION_HISTORY);
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("tid", RegisterLogSender.this.config.getTrackingId());
                    contentValues.put("eventTimestamp", Long.valueOf(j10));
                    contentValues.put("sendTimestamp", Long.valueOf(System.currentTimeMillis()));
                    contentValues.put("apiType", (Integer) 11);
                    contentValues.put("result", Boolean.valueOf(z2));
                    try {
                        RegisterLogSender.this.application.getApplicationContext().getContentResolver().insert(uri, contentValues);
                    } catch (Exception e3) {
                        Debug.logwingW("Send registration result failed : " + e3.getMessage());
                    }
                }
            }

            @Override // yl.a
            public void onFail(int i6, String str2, String str3, String str4) {
                RegisterLogSender.this.application.getSharedPreferences(Preferences.TERMS_PREF_NAME, 0).edit().putLong(str, j10).apply();
                sendRegistrationResult(false);
            }

            @Override // yl.a
            public void onSuccess(int i6, String str2, String str3, String str4) {
                RegisterLogSender.this.application.getSharedPreferences(Preferences.TERMS_PREF_NAME, 0).edit().remove(str).apply();
                sendRegistrationResult(true);
            }
        };
    }

    private Intent buildRequestIntent() {
        Intent intent = new Intent();
        intent.setPackage("com.sec.android.diagmonagent");
        intent.setAction(this.registerType.getAction());
        intent.putExtra("tid", this.config.getTrackingId());
        intent.putExtra("agree", false);
        if (this.registerType == RegisterType.DELETE_SENSITIVE_APP_DATA) {
            ArrayList<Integer> arrayList = new ArrayList<>();
            arrayList.add(10);
            arrayList.add(11);
            intent.putIntegerArrayListExtra("event_type", arrayList);
        }
        return intent;
    }

    private void sendPreviousUserAgreementStateToServer() {
        for (Map.Entry<String, ?> entry : this.application.getSharedPreferences(Preferences.TERMS_PREF_NAME, 0).getAll().entrySet()) {
            String key = entry.getKey();
            long jLongValue = ((Long) entry.getValue()).longValue();
            Debug.LogD("Send previous agreement, timestamp : " + jLongValue);
            oc.a.t().o(new RegisterTask(this.config.getTrackingId(), key, jLongValue, buildCallback(key, jLongValue)));
        }
    }

    private void sendUserAgreementStateToClient() {
        if (PolicyUtils.getSenderType() >= 2) {
            Debug.LogD(String.format("Send broadcast for %s, tid : %s", this.registerType.getAction(), this.config.getTrackingId()));
            this.application.sendBroadcast(buildRequestIntent());
            if (PolicyUtils.getSenderType() == 2) {
                ((DMALogSender) Sender.get(this.application, 2, this.config)).reset();
            }
        }
    }

    private void sendUserAgreementStateToServer() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        Debug.LogD("Send agreement, timestamp : " + jCurrentTimeMillis);
        oc.a aVarT = oc.a.t();
        String trackingId = this.config.getTrackingId();
        String str = this.deviceId;
        aVarT.o(new RegisterTask(trackingId, str, jCurrentTimeMillis, buildCallback(str, jCurrentTimeMillis)));
    }

    public void sendLog() {
        sendPreviousUserAgreementStateToServer();
        if (this.registerType != RegisterType.SEND_PREVIOUS_REGISTRATION_INFO) {
            sendUserAgreementStateToClient();
            sendUserAgreementStateToServer();
        }
    }
}
