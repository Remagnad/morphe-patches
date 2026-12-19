package eh;

import android.util.JsonWriter;
import com.honeyspace.common.log.LoggingConstants;
import java.io.IOException;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final JsonWriter f9833a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9834b;

    public /* synthetic */ a(String str, JsonWriter jsonWriter) {
        this.f9834b = str;
        this.f9833a = jsonWriter;
    }

    public void a() {
        ch.c.a(LoggingConstants.VALUE_A, "[" + this.f9834b + "] open");
        JsonWriter jsonWriter = this.f9833a;
        if (jsonWriter != null) {
            try {
                jsonWriter.beginArray();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        }
    }

    public void b() {
        ch.c.a(LoggingConstants.VALUE_A, "[" + this.f9834b + "] release");
        JsonWriter jsonWriter = this.f9833a;
        if (jsonWriter != null) {
            try {
                jsonWriter.endArray();
                jsonWriter.flush();
                jsonWriter.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        }
    }

    public a(String str, JsonWriter jsonWriter, int i6) {
        this.f9833a = null;
        this.f9834b = null;
        this.f9833a = jsonWriter;
        this.f9834b = str;
    }
}
