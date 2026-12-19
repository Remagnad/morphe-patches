package c9;

import android.content.Intent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.net.URISyntaxException;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class j0 implements LogTag {
    /* JADX WARN: Code duplicated, block: B:16:0x005c A[PHI: r0
      0x005c: PHI (r0v1 java.lang.String) = (r0v0 java.lang.String), (r0v2 java.lang.String), (r0v3 java.lang.String), (r0v5 java.lang.String) binds: [B:3:0x0006, B:15:0x004d, B:13:0x003c, B:9:0x002b] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [c9.j0] */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v2, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r4v3, types: [com.honeyspace.common.log.LogTag] */
    /* JADX WARN: Type inference failed for: r4v4, types: [android.content.Intent] */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x005c -> B:18:0x005d). Please report as a decompilation issue!!! */
    public final Intent a(JSONObject jSONObject) {
        String str = "ObjectViewActions";
        if (jSONObject.has("ObjectViewActions")) {
            JSONObject jSONObject2 = new JSONObject(jSONObject.getString("ObjectViewActions"));
            str = "Fail to create Action ";
            try {
                if (jSONObject2.has("intent_data")) {
                    this = Intent.parseUri(jSONObject2.getString("intent_data"), 0);
                } else if (jSONObject2.has("intent_str")) {
                    this = uh.a.E(new Intent(), jSONObject2.getString("intent_str"));
                } else {
                    this = 0;
                }
            } catch (URISyntaxException e3) {
                LogTagBuildersKt.debug((LogTag) this, str + e3);
            } catch (JSONException e10) {
                LogTagBuildersKt.debug((LogTag) this, str + e10);
            }
        } else {
            this = 0;
        }
        return this;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final /* bridge */ /* synthetic */ String getTag() {
        return "ContentV1Parser";
    }
}
