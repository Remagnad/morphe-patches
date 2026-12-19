package com.android.systemui.plugins;

import gi.k;
import kotlin.jvm.internal.f;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class ClockSettings {
    private final String clockId;
    private JSONObject metadata;
    private final Integer seedColor;
    public static final Companion Companion = new Companion(null);
    private static final String KEY_CLOCK_ID = "clockId";
    private static final String KEY_SEED_COLOR = "seedColor";
    private static final String KEY_METADATA = "metadata";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final ClockSettings deserialize(String str) throws JSONException {
            if (str == null || str.length() == 0) {
                return null;
            }
            JSONObject jSONObject = new JSONObject(str);
            ClockSettings clockSettings = new ClockSettings(!jSONObject.isNull(ClockSettings.KEY_CLOCK_ID) ? jSONObject.getString(ClockSettings.KEY_CLOCK_ID) : null, jSONObject.isNull(ClockSettings.KEY_SEED_COLOR) ? null : Integer.valueOf(jSONObject.getInt(ClockSettings.KEY_SEED_COLOR)));
            if (!jSONObject.isNull(ClockSettings.KEY_METADATA)) {
                JSONObject jSONObject2 = jSONObject.getJSONObject(ClockSettings.KEY_METADATA);
                k.l(jSONObject2, "json.getJSONObject(KEY_METADATA)");
                clockSettings.setMetadata(jSONObject2);
            }
            return clockSettings;
        }

        public final String serialize(ClockSettings clockSettings) {
            if (clockSettings == null) {
                return "";
            }
            String string = new JSONObject().put(ClockSettings.KEY_CLOCK_ID, clockSettings.getClockId()).put(ClockSettings.KEY_SEED_COLOR, clockSettings.getSeedColor()).put(ClockSettings.KEY_METADATA, clockSettings.getMetadata()).toString();
            k.l(string, "JSONObject()\n           …              .toString()");
            return string;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public ClockSettings() {
        this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
    }

    public static /* synthetic */ ClockSettings copy$default(ClockSettings clockSettings, String str, Integer num, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = clockSettings.clockId;
        }
        if ((i6 & 2) != 0) {
            num = clockSettings.seedColor;
        }
        return clockSettings.copy(str, num);
    }

    public final String component1() {
        return this.clockId;
    }

    public final Integer component2() {
        return this.seedColor;
    }

    public final ClockSettings copy(String str, Integer num) {
        return new ClockSettings(str, num);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ClockSettings)) {
            return false;
        }
        ClockSettings clockSettings = (ClockSettings) obj;
        return k.d(this.clockId, clockSettings.clockId) && k.d(this.seedColor, clockSettings.seedColor);
    }

    public final String getClockId() {
        return this.clockId;
    }

    public final JSONObject getMetadata() {
        return this.metadata;
    }

    public final Integer getSeedColor() {
        return this.seedColor;
    }

    public int hashCode() {
        String str = this.clockId;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        Integer num = this.seedColor;
        return iHashCode + (num != null ? num.hashCode() : 0);
    }

    public final void setMetadata(JSONObject jSONObject) {
        k.m(jSONObject, "<set-?>");
        this.metadata = jSONObject;
    }

    public String toString() {
        return "ClockSettings(clockId=" + this.clockId + ", seedColor=" + this.seedColor + ")";
    }

    public ClockSettings(String str, Integer num) {
        this.clockId = str;
        this.seedColor = num;
        this.metadata = new JSONObject();
    }

    public /* synthetic */ ClockSettings(String str, Integer num, int i6, f fVar) {
        this((i6 & 1) != 0 ? null : str, (i6 & 2) != 0 ? null : num);
    }
}
