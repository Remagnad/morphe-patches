package com.android.systemui.flags;

import android.util.Log;
import com.honeyspace.common.log.SALogging;
import gi.k;
import org.json.JSONException;
import org.json.JSONObject;
import um.e;
import um.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class FlagSerializer<T> {
    private final e getter;
    private final f setter;
    private final String type;

    public FlagSerializer(String str, f fVar, e eVar) {
        k.m(str, SALogging.Constants.Detail.KEY_TYPE);
        k.m(fVar, "setter");
        k.m(eVar, "getter");
        this.type = str;
        this.setter = fVar;
        this.getter = eVar;
    }

    public final T fromSettingsData(String str) throws InvalidFlagStorageException {
        if (str != null) {
            if (!(str.length() == 0)) {
                try {
                    JSONObject jSONObject = new JSONObject(str);
                    if (k.d(jSONObject.getString(SALogging.Constants.Detail.KEY_TYPE), this.type)) {
                        return (T) this.getter.invoke(jSONObject, "value");
                    }
                    return null;
                } catch (JSONException e3) {
                    Log.w("FlagSerializer", "read error", e3);
                    throw new InvalidFlagStorageException();
                }
            }
        }
        return null;
    }

    public final String toSettingsData(T t10) {
        try {
            JSONObject jSONObjectPut = new JSONObject().put(SALogging.Constants.Detail.KEY_TYPE, this.type);
            f fVar = this.setter;
            k.l(jSONObjectPut, "it");
            fVar.invoke(jSONObjectPut, "value", t10);
            return jSONObjectPut.toString();
        } catch (JSONException e3) {
            Log.w("FlagSerializer", "write error", e3);
            return null;
        }
    }
}
