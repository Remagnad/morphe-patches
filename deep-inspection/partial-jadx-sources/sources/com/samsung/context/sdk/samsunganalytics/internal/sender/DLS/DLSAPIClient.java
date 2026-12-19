package com.samsung.context.sdk.samsunganalytics.internal.sender.DLS;

import android.net.Uri;
import android.text.TextUtils;
import com.honeyspace.common.log.SALogging;
import com.samsung.context.sdk.samsunganalytics.internal.connection.API;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Validation;
import com.samsung.context.sdk.samsunganalytics.internal.security.CertificateManager;
import com.samsung.context.sdk.samsunganalytics.internal.sender.LogType;
import com.samsung.context.sdk.samsunganalytics.internal.sender.SimpleLog;
import com.samsung.context.sdk.samsunganalytics.internal.util.ClientUtil;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.Queue;
import java.util.zip.GZIPOutputStream;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;
import yl.a;
import yl.b;

/* JADX INFO: loaded from: classes2.dex */
public class DLSAPIClient implements b {
    private static final int DEFAULT_TIMEOUT_IN_MILLISECONDS = 3000;
    private static final API REALTIME_API = API.SEND_LOG;
    private static final API RTB_API = API.SEND_BUFFERED_LOG;
    private final a asyncTaskCallback;
    private HttpsURLConnection conn;
    private Boolean isBatch;
    private final LogType logType;
    private Queue<SimpleLog> logs;
    private SimpleLog simpleLog;
    private final String trid;

    public DLSAPIClient(SimpleLog simpleLog, String str, a aVar) {
        this.conn = null;
        this.isBatch = Boolean.FALSE;
        this.simpleLog = simpleLog;
        this.trid = str;
        this.asyncTaskCallback = aVar;
        this.logType = simpleLog.getType();
    }

    private void callback(int i6, String str) {
        if (this.asyncTaskCallback == null) {
            return;
        }
        if (i6 == 200 && str.equalsIgnoreCase("1000")) {
            return;
        }
        if (!this.isBatch.booleanValue()) {
            this.asyncTaskCallback.onFail(i6, this.simpleLog.getTimestamp() + "", this.simpleLog.getData(), this.simpleLog.getType().getAbbrev());
            return;
        }
        while (!this.logs.isEmpty()) {
            SimpleLog simpleLogPoll = this.logs.poll();
            this.asyncTaskCallback.onFail(i6, simpleLogPoll.getTimestamp() + "", simpleLogPoll.getData(), simpleLogPoll.getType().getAbbrev());
        }
    }

    private void cleanUp(BufferedReader bufferedReader) {
        if (bufferedReader != null) {
            try {
                bufferedReader.close();
            } catch (IOException e3) {
                Debug.LogENG("[DLS Client] " + e3.getMessage());
                return;
            }
        }
        HttpsURLConnection httpsURLConnection = this.conn;
        if (httpsURLConnection != null) {
            httpsURLConnection.disconnect();
        }
    }

    private String getBody() {
        if (!this.isBatch.booleanValue()) {
            return this.simpleLog.getData();
        }
        Iterator<SimpleLog> it = this.logs.iterator();
        StringBuilder sb2 = new StringBuilder(it.next().getData());
        while (it.hasNext()) {
            SimpleLog next = it.next();
            sb2.append(Utils.LOG_DELIMITER);
            sb2.append(next.getData());
        }
        return sb2.toString();
    }

    public a getCallback() {
        return this.asyncTaskCallback;
    }

    public SimpleLog getSimpleLog() {
        return this.simpleLog;
    }

    public String getTrid() {
        return this.trid;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v2, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r3v4 */
    /* JADX WARN: Type inference failed for: r3v5 */
    /* JADX WARN: Type inference failed for: r8v0, types: [com.samsung.context.sdk.samsunganalytics.internal.sender.DLS.DLSAPIClient] */
    @Override // yl.b
    public int onFinish() throws Throwable {
        int i6;
        ?? r10 = 0;
        BufferedReader bufferedReader = null;
        try {
            try {
                int responseCode = this.conn.getResponseCode();
                BufferedReader bufferedReader2 = new BufferedReader(new InputStreamReader(this.conn.getInputStream()));
                try {
                    String string = new JSONObject(bufferedReader2.readLine()).getString("rc");
                    if (responseCode == 200 && string.equalsIgnoreCase("1000")) {
                        Debug.LogD("[DLS Sender] send result success : " + responseCode + " " + string);
                        i6 = 1;
                    } else {
                        Debug.LogD("[DLS Sender] send result fail : " + responseCode + " " + string);
                        i6 = -7;
                    }
                    callback(responseCode, string);
                    cleanUp(bufferedReader2);
                    r10 = string;
                } catch (Exception e3) {
                    e = e3;
                    bufferedReader = bufferedReader2;
                    Debug.LogE("[DLS Client] Send fail.");
                    Debug.LogENG("[DLS Client] " + e.getMessage());
                    callback(0, "");
                    cleanUp(bufferedReader);
                    i6 = -41;
                    r10 = bufferedReader;
                } catch (Throwable th2) {
                    th = th2;
                    r10 = bufferedReader2;
                    cleanUp(r10);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
            }
        } catch (Exception e10) {
            e = e10;
        }
        return i6;
    }

    @Override // yl.b
    public void run() {
        try {
            API api = this.isBatch.booleanValue() ? RTB_API : REALTIME_API;
            Uri.Builder builderBuildUpon = Uri.parse(api.getUrl()).buildUpon();
            String str = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm").format(new Date());
            builderBuildUpon.appendQueryParameter("ts", str).appendQueryParameter(SALogging.Constants.Detail.KEY_TYPE, this.logType.getAbbrev()).appendQueryParameter("tid", this.trid).appendQueryParameter("hc", Validation.sha256(this.trid + str + ClientUtil.SALT));
            URL url = new URL(builderBuildUpon.build().toString());
            String body = getBody();
            if (TextUtils.isEmpty(body)) {
                Debug.LogW("[DLS Client] body is empty");
                return;
            }
            upload(url, body, api.getMethod());
            Debug.LogENG("[DLS Client] Send to DLS : " + body);
        } catch (Exception e3) {
            Debug.LogE("[DLS Client] Send fail.");
            Debug.LogENG("[DLS Client] " + e3.getMessage());
        }
    }

    public void upload(URL url, String str, String str2) throws IOException {
        HttpsURLConnection httpsURLConnection = (HttpsURLConnection) url.openConnection();
        this.conn = httpsURLConnection;
        httpsURLConnection.setSSLSocketFactory(CertificateManager.getInstance().getSSLContext().getSocketFactory());
        this.conn.setRequestMethod(str2);
        this.conn.addRequestProperty("Content-Encoding", this.isBatch.booleanValue() ? "gzip" : "text");
        this.conn.setConnectTimeout(3000);
        this.conn.setDoOutput(true);
        BufferedOutputStream bufferedOutputStream = this.isBatch.booleanValue() ? new BufferedOutputStream(new GZIPOutputStream(this.conn.getOutputStream())) : new BufferedOutputStream(this.conn.getOutputStream());
        bufferedOutputStream.write(str.getBytes());
        bufferedOutputStream.flush();
        bufferedOutputStream.close();
    }

    public DLSAPIClient(LogType logType, Queue<SimpleLog> queue, String str, a aVar) {
        this.conn = null;
        this.logs = queue;
        this.trid = str;
        this.asyncTaskCallback = aVar;
        this.isBatch = Boolean.TRUE;
        this.logType = logType;
    }
}
