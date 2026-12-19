package com.samsung.context.sdk.samsunganalytics.internal.policy;

import android.content.SharedPreferences;
import android.net.Uri;
import android.text.TextUtils;
import com.samsung.context.sdk.samsunganalytics.internal.Callback;
import com.samsung.context.sdk.samsunganalytics.internal.connection.API;
import com.samsung.context.sdk.samsunganalytics.internal.connection.Directory;
import com.samsung.context.sdk.samsunganalytics.internal.connection.Domain;
import com.samsung.context.sdk.samsunganalytics.internal.security.CertificateManager;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URL;
import java.util.Map;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONException;
import org.json.JSONObject;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public class PolicyClient implements b {
    private static final int RESULT_CODE_INVALID_TID = 1201;
    private static final int RESULT_CODE_SUCCESS = 1000;
    private final API api;
    private final Callback<Void, Boolean> callback;
    private HttpsURLConnection conn = null;
    private final SharedPreferences pref;
    private final Map<String, String> qParams;

    public PolicyClient(API api, Map<String, String> map, SharedPreferences sharedPreferences, Callback<Void, Boolean> callback) {
        this.api = api;
        this.qParams = map;
        this.pref = sharedPreferences;
        this.callback = callback;
    }

    private void cleanUp(BufferedReader bufferedReader) {
        if (bufferedReader != null) {
            try {
                bufferedReader.close();
            } catch (IOException unused) {
                return;
            }
        }
        HttpsURLConnection httpsURLConnection = this.conn;
        if (httpsURLConnection != null) {
            httpsURLConnection.disconnect();
        }
    }

    private void save(JSONObject jSONObject) {
        try {
            this.pref.edit().putInt(Constants.KEY_DATA_ONCE_QUOTA, jSONObject.getInt(Constants.KEY_DATA_ONCE_QUOTA) * 1024).putInt(Constants.KEY_DATA_QUOTA, jSONObject.getInt(Constants.KEY_DATA_QUOTA) * 1024).putInt(Constants.KEY_WIFI_ONCE_QUOTA, jSONObject.getInt(Constants.KEY_WIFI_ONCE_QUOTA) * 1024).putInt(Constants.KEY_WIFI_QUOTA, jSONObject.getInt(Constants.KEY_WIFI_QUOTA) * 1024).putString(Constants.KEY_DLS_DOMAIN, "https://" + jSONObject.getString(Constants.KEY_DLS_DOMAIN)).putString("uri", jSONObject.getString("uri")).putString(Constants.KEY_DLS_URI_BAT, jSONObject.getString(Constants.KEY_DLS_URI_BAT)).putString(Constants.KEY_LOG_TYPE, jSONObject.getString(Constants.KEY_LOG_TYPE)).putInt(Constants.POLICY_RINT, jSONObject.getInt(Constants.POLICY_RINT)).putLong(Constants.POLICY_RECEIVED_DATE, System.currentTimeMillis()).apply();
            Domain.DLS.setDomain("https://" + jSONObject.getString(Constants.KEY_DLS_DOMAIN));
            Directory.DLS_DIR.setDirectory(jSONObject.getString("uri"));
            Directory.DLS_DIR_BAT.setDirectory(jSONObject.getString(Constants.KEY_DLS_URI_BAT));
            Debug.LogENG("dq-3g: " + (jSONObject.getInt(Constants.KEY_DATA_QUOTA) * 1024) + ", dq-w: " + (jSONObject.getInt(Constants.KEY_WIFI_QUOTA) * 1024) + ", oq-3g: " + (jSONObject.getInt(Constants.KEY_DATA_ONCE_QUOTA) * 1024) + ", oq-w: " + (jSONObject.getInt(Constants.KEY_WIFI_ONCE_QUOTA) * 1024));
        } catch (JSONException e3) {
            Debug.logwingE("Fail to save policy" + e3.getMessage());
            Debug.LogENG("[GetPolicyClient] " + e3.getMessage());
        }
    }

    @Override // yl.b
    public int onFinish() throws Throwable {
        int i6;
        BufferedReader bufferedReader = null;
        try {
            try {
                if (this.conn.getResponseCode() != 200) {
                    Debug.LogE("Fail to get Policy. Response code : " + this.conn.getResponseCode());
                    i6 = -61;
                } else {
                    i6 = 0;
                }
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(this.conn.getInputStream()));
                try {
                    String line = bufferedReader2.readLine();
                    Debug.LogENG(line);
                    JSONObject jSONObject = new JSONObject(line);
                    int i10 = jSONObject.getInt("rc");
                    if (i10 == 1000) {
                        Debug.LogD("GetPolicyClient", "Get Policy Success");
                        if (TextUtils.isEmpty(this.pref.getString(Constants.KEY_LOG_TYPE, "")) && this.callback != null && jSONObject.getString(Constants.KEY_LOG_TYPE).equals(Constants.VALUE_LOG_TYPE_MIX)) {
                            this.callback.onResult(Boolean.TRUE);
                        }
                        save(jSONObject);
                    } else if (i10 == RESULT_CODE_INVALID_TID) {
                        Debug.LogD("GetPolicyClient", "Result code : 1201, quota should be changed to zero");
                        this.pref.edit().putInt(Constants.KEY_DATA_ONCE_QUOTA, 0).putInt(Constants.KEY_DATA_QUOTA, 0).putInt(Constants.KEY_WIFI_ONCE_QUOTA, 0).putInt(Constants.KEY_WIFI_QUOTA, 0).putLong(Constants.POLICY_RECEIVED_DATE, System.currentTimeMillis()).apply();
                    } else {
                        Debug.logwingE("Fail to get Policy; Invalid Message. Result code : " + i10);
                        i6 = -61;
                    }
                    cleanUp(bufferedReader2);
                } catch (Exception unused) {
                    bufferedReader = bufferedReader2;
                    Debug.LogE("Fail to get Policy");
                    cleanUp(bufferedReader);
                    i6 = -61;
                } catch (Throwable th2) {
                    th = th2;
                    bufferedReader = bufferedReader2;
                    cleanUp(bufferedReader);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Exception unused2) {
        }
        boolean zIsEmpty = TextUtils.isEmpty(this.pref.getString(Constants.KEY_DLS_DOMAIN, ""));
        if (i6 == -61 && !zIsEmpty) {
            this.pref.edit().putLong(Constants.POLICY_RECEIVED_DATE, System.currentTimeMillis()).apply();
        }
        return i6;
    }

    @Override // yl.b
    public void run() {
        try {
            Uri.Builder builderBuildUpon = Uri.parse(this.api.getUrl()).buildUpon();
            for (String str : this.qParams.keySet()) {
                builderBuildUpon.appendQueryParameter(str, this.qParams.get(str));
            }
            HttpsURLConnection httpsURLConnection = (HttpsURLConnection) new URL(builderBuildUpon.build().toString()).openConnection();
            this.conn = httpsURLConnection;
            httpsURLConnection.setSSLSocketFactory(CertificateManager.getInstance().getSSLContext().getSocketFactory());
            this.conn.setRequestMethod(this.api.getMethod());
            this.conn.setConnectTimeout(3000);
        } catch (Exception unused) {
            Debug.LogE("Fail to get Policy");
        }
    }
}
