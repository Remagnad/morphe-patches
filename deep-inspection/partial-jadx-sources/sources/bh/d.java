package bh;

import android.os.ParcelFileDescriptor;
import android.support.v4.media.n;
import android.text.TextUtils;
import android.util.JsonReader;
import com.samsung.context.sdk.samsunganalytics.internal.sender.buffering.database.TableInfo;
import f.i0;
import java.util.ArrayList;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends i0 {
    public d(ParcelFileDescriptor parcelFileDescriptor) {
        super(parcelFileDescriptor, 2);
    }

    public final ArrayList l() {
        ArrayList arrayList = new ArrayList();
        while (((JsonReader) this.f9982b).hasNext()) {
            JSONObject jSONObjectW0 = k9.c.W0((JsonReader) this.f9982b);
            String strOptString = jSONObjectW0.optString("id");
            long jOptLong = jSONObjectW0.optLong(TableInfo.COLUMN_NAME_TIMESTAMP);
            String strOptString2 = jSONObjectW0.optString("record");
            qh.a aVar = new qh.a(new qh.a(strOptString, jOptLong), new n(i0.h(jSONObjectW0), !TextUtils.isEmpty(strOptString2) ? new JSONObject(strOptString2) : null));
            ch.c.a("d", "getRecordDataSetList " + aVar.toString());
            arrayList.add(aVar);
        }
        return arrayList;
    }
}
