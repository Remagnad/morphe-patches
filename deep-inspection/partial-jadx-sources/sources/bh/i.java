package bh;

import android.os.ParcelFileDescriptor;
import android.support.v4.media.n;
import android.util.JsonReader;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import f.i0;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends i0 {
    public i(ParcelFileDescriptor parcelFileDescriptor) {
        super(parcelFileDescriptor, 2);
    }

    public final ArrayList l() throws JSONException {
        ArrayList arrayList = new ArrayList();
        do {
            JSONArray jSONArray = k9.c.W0((JsonReader) this.f9982b).getJSONArray("records");
            int length = jSONArray.length();
            for (int i6 = 0; i6 < length; i6++) {
                JSONObject jSONObject = jSONArray.getJSONObject(i6);
                String string = jSONObject.getString("record");
                ch.c.a("i", "resultString : " + string);
                JSONObject jSONObject2 = new JSONObject(string);
                arrayList.add(new qh.a(new qh.a(jSONObject2.getString("record_id"), null, jSONObject2.getLong(TableInfo.COLUMN_NAME_TIMESTAMP), "normal"), new n(i0.h(jSONObject), jSONObject2)));
            }
        } while (((JsonReader) this.f9982b).hasNext());
        return arrayList;
    }
}
