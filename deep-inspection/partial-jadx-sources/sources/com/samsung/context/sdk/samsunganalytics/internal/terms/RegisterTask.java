package com.samsung.context.sdk.samsunganalytics.internal.terms;

import android.net.Uri;
import android.text.TextUtils;
import com.samsung.context.sdk.samsunganalytics.internal.connection.API;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Validation;
import com.samsung.context.sdk.samsunganalytics.internal.security.CertificateManager;
import com.samsung.context.sdk.samsunganalytics.internal.util.ClientUtil;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.net.URL;
import java.text.DateFormat;
import java.util.Date;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONException;
import org.json.JSONObject;
import yl.a;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public class RegisterTask implements b {
    private final a callback;
    private final String deviceID;
    private final long timestamp;
    private final String trid;
    private final API api = API.DATA_DELETE;
    private HttpsURLConnection conn = null;

    public RegisterTask(String str, String str2, long j10, a aVar) {
        this.trid = str;
        this.deviceID = str2;
        this.timestamp = j10;
        this.callback = aVar;
    }

    private void callback(int i6, String str) {
        if (this.callback == null) {
            return;
        }
        if (i6 == 200 && str.equalsIgnoreCase("1000")) {
            this.callback.onSuccess(0, "", "", "");
        } else {
            this.callback.onFail(i6, str, "", "");
        }
    }

    private void cleanUp(BufferedReader bufferedReader, InputStream inputStream) {
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e3) {
                Debug.LogENG("[Register Client] " + e3.getMessage());
                return;
            }
        }
        if (bufferedReader != null) {
            bufferedReader.close();
        }
        HttpsURLConnection httpsURLConnection = this.conn;
        if (httpsURLConnection != null) {
            httpsURLConnection.disconnect();
        }
    }

    private String makeRequestBody() {
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("tid", this.trid);
            jSONObject.put("lid", this.deviceID);
            jSONObject.put("ts", String.valueOf(this.timestamp));
        } catch (JSONException e3) {
            Debug.logwingW("failed to make body" + e3.getMessage());
        }
        return jSONObject.toString();
    }

    public a getCallback() {
        return this.callback;
    }

    public String getDeviceID() {
        return this.deviceID;
    }

    public long getTimestamp() {
        return this.timestamp;
    }

    public String getTrid() {
        return this.trid;
    }

    @Override // yl.b
    public int onFinish() throws Throwable {
        InputStream errorStream;
        BufferedReader bufferedReader = null;
        try {
            int responseCode = this.conn.getResponseCode();
            errorStream = responseCode >= 400 ? this.conn.getErrorStream() : this.conn.getInputStream();
            try {
                try {
                    BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(errorStream));
                    try {
                        String string = new JSONObject(bufferedReader2.readLine()).getString("rc");
                        if (responseCode == 200 && string.equalsIgnoreCase("1000")) {
                            Debug.LogENG("Success : " + responseCode + " " + string);
                        } else {
                            Debug.LogENG("Fail : " + responseCode + " " + string);
                        }
                        callback(responseCode, string);
                        cleanUp(bufferedReader2, errorStream);
                    } catch (Exception unused) {
                        bufferedReader = bufferedReader2;
                        callback(0, "");
                        cleanUp(bufferedReader, errorStream);
                    } catch (Throwable th2) {
                        th = th2;
                        bufferedReader = bufferedReader2;
                        cleanUp(bufferedReader, errorStream);
                        throw th;
                    }
                } catch (Exception unused2) {
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Exception unused3) {
            errorStream = null;
        } catch (Throwable th4) {
            th = th4;
            errorStream = null;
        }
        return 0;
    }

    @Override // yl.b
    public void run() {
        try {
            Uri.Builder builderBuildUpon = Uri.parse(this.api.getUrl()).buildUpon();
            String str = DateFormat.getTimeInstance(2).format(new Date());
            builderBuildUpon.appendQueryParameter("tid", this.trid).appendQueryParameter("ts", str).appendQueryParameter("hc", Validation.sha256(this.trid + str + ClientUtil.SALT));
            URL url = new URL(builderBuildUpon.build().toString());
            String strMakeRequestBody = makeRequestBody();
            if (TextUtils.isEmpty(strMakeRequestBody)) {
                Debug.LogW("[Register Client] body is empty");
            } else {
                upload(url, strMakeRequestBody);
            }
        } catch (Exception e3) {
            Debug.LogENG("[Register Client] " + e3.getMessage());
        }
    }

    public void upload(URL url, String str) throws IOException {
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) url.openConnection();
        this.conn = httpsURLConnection;
        httpsURLConnection.setSSLSocketFactory(CertificateManager.getInstance().getSSLContext().getSocketFactory());
        this.conn.setRequestMethod(this.api.getMethod());
        this.conn.setConnectTimeout(3000);
        this.conn.setRequestProperty("Content-Type", "application/json");
        this.conn.setDoOutput(true);
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(this.conn.getOutputStream());
        bufferedOutputStream.write(str.getBytes());
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }
}
