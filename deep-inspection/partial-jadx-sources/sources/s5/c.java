package s5;

import android.net.Uri;
import android.util.Log;
import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class c extends Thread {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22014e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f22015h;

    public c(HashMap map) {
        this.f22015h = map;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        String message;
        StringBuilder sb2;
        String str;
        int i6 = this.f22014e;
        Object obj = this.f22015h;
        switch (i6) {
            case 0:
                Map map = (Map) obj;
                Uri.Builder builderBuildUpon = Uri.parse("https://pagead2.googlesyndication.com/pagead/gen_204?id=gmob-apps").buildUpon();
                for (String str2 : map.keySet()) {
                    builderBuildUpon.appendQueryParameter(str2, (String) map.get(str2));
                }
                String string = builderBuildUpon.build().toString();
                try {
                    try {
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(string).openConnection();
                        try {
                            int responseCode = httpURLConnection.getResponseCode();
                            if (responseCode < 200 || responseCode >= 300) {
                                StringBuilder sb3 = new StringBuilder(String.valueOf(string).length() + 65);
                                sb3.append("Received non-success response code ");
                                sb3.append(responseCode);
                                sb3.append(" from pinging URL: ");
                                sb3.append(string);
                                Log.w("HttpUrlPinger", sb3.toString());
                                break;
                            }
                            return;
                        } finally {
                            httpURLConnection.disconnect();
                        }
                    } catch (IOException | RuntimeException e3) {
                        e = e3;
                        message = e.getMessage();
                        sb2 = new StringBuilder(String.valueOf(message).length() + String.valueOf(string).length() + 27);
                        str = "Error while pinging URL: ";
                        sb2.append(str);
                        sb2.append(string);
                        sb2.append(". ");
                        sb2.append(message);
                        Log.w("HttpUrlPinger", sb2.toString(), e);
                        return;
                    }
                } catch (IndexOutOfBoundsException e10) {
                    e = e10;
                    message = e.getMessage();
                    sb2 = new StringBuilder(String.valueOf(message).length() + String.valueOf(string).length() + 32);
                    str = "Error while parsing ping URL: ";
                    sb2.append(str);
                    sb2.append(string);
                    sb2.append(". ");
                    sb2.append(message);
                    Log.w("HttpUrlPinger", sb2.toString(), e);
                    return;
                }
            default:
                ((um.a) obj).mo181invoke();
                return;
        }
    }

    public c(um.a aVar) {
        this.f22015h = aVar;
    }
}
