package com.samsung.context.sdk.samsunganalytics;

import android.app.Activity;
import android.text.TextUtils;
import com.honeyspace.ui.common.parser.a;
import com.samsung.context.sdk.samsunganalytics.internal.policy.Validation;
import com.samsung.context.sdk.samsunganalytics.internal.util.Debug;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public class LogBuilders {

    public static class CustomBuilder extends LogBuilder<CustomBuilder> {
        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public /* bridge */ /* synthetic */ Map build() {
            return super.build();
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public CustomBuilder getThis() {
            return this;
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public /* bridge */ /* synthetic */ long getTimeStamp() {
            return super.getTimeStamp();
        }
    }

    public @interface CustomDimension {
        public static final String DETAIL = "det";
    }

    public static class DeviceBuilder extends LogBuilder<DeviceBuilder> {
        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public Map<String, String> build() {
            set("t", "dl");
            return super.build();
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public DeviceBuilder getThis() {
            return this;
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public /* bridge */ /* synthetic */ long getTimeStamp() {
            return super.getTimeStamp();
        }

        public DeviceBuilder setDimension(Map<String, String> map) {
            set("cd", Utils.makeDelimiterString(Validation.checkSizeLimit(map), Utils.Depth.TWO_DEPTH));
            return getThis();
        }
    }

    public @interface EventType {
        public static final int BACKGROUND = 1;
        public static final int NORMAL = 0;
        public static final int R_BACKGROUND = 11;
        public static final int R_NORMAL = 10;
    }

    public static abstract class LogBuilder<T extends LogBuilder> {
        protected Map<String, String> logs = new HashMap();

        public Map<String, String> build() {
            set("ts", String.valueOf(getTimeStamp()));
            return this.logs;
        }

        public abstract T getThis();

        public long getTimeStamp() {
            return System.currentTimeMillis();
        }

        public final T set(String str, String str2) {
            if (str != null) {
                this.logs.put(str, str2);
            }
            return (T) getThis();
        }

        public final T setSessionEnd() {
            set("sc", "e");
            return (T) getThis();
        }

        public final T setSessionStart() {
            set("sc", "s");
            return (T) getThis();
        }

        public final T setSessionUpdate() {
            set("sc", "u");
            return (T) getThis();
        }
    }

    public @interface Property {
        public static final String AGE = "ag";
        public static final String APP_DEVICE_ID = "app_device_id";
        public static final String APP_LANGUAGE = "al";
        public static final String COUNTRY_CODE = "cc";
        public static final String GENDER = "gd";
        public static final String SAMSUNG_ACCOUNT_ID = "guid";
    }

    public static class PropertyBuilder {
        private final Map<String, String> property = new HashMap();

        public Map<String, String> build() {
            if (this.property.isEmpty()) {
                return null;
            }
            this.property.put("t", "pp");
            return this.property;
        }

        public PropertyBuilder set(String str, String str2) {
            if (TextUtils.isEmpty(str)) {
                Utils.throwException("Failed to build [PropertyBuilder] : Key cannot be null.");
            } else if (str.equalsIgnoreCase("t")) {
                Utils.throwException("Failure to build logs [PropertyBuilder] : 't' is reserved word, choose another word.");
            } else {
                this.property.put(str, str2);
            }
            return this;
        }
    }

    public static class QuickSettingBuilder {
        private final Map<String, String> map = new HashMap();

        public Map<String, String> build() {
            if (!this.map.isEmpty()) {
                String strMakeDelimiterString = Utils.makeDelimiterString(this.map, Utils.Depth.TWO_DEPTH);
                this.map.clear();
                this.map.put("sti", strMakeDelimiterString);
                this.map.put("ts", String.valueOf(System.currentTimeMillis()));
                this.map.put("t", "st");
            }
            return this.map;
        }

        public final QuickSettingBuilder set(String str, int i6) {
            return set(str, Integer.toString(i6));
        }

        public final QuickSettingBuilder set(String str, float f10) {
            return set(str, Float.toString(f10));
        }

        public final QuickSettingBuilder set(String str, boolean z2) {
            return set(str, Boolean.toString(z2));
        }

        public final QuickSettingBuilder set(String str, Set<String> set) {
            String strJ = "";
            for (String str2 : set) {
                if (!TextUtils.isEmpty(strJ)) {
                    StringBuilder sbO = a.o(strJ);
                    sbO.append(Utils.Depth.THREE_DEPTH.getCollectionDLM());
                    strJ = sbO.toString();
                }
                strJ = a.j(strJ, str2);
            }
            return set(str, strJ);
        }

        public final QuickSettingBuilder set(String str, String str2) {
            if (TextUtils.isEmpty(str)) {
                Utils.throwException("Failure to build logs [setting] : Key cannot be null.");
            } else if (str.equalsIgnoreCase("t")) {
                Utils.throwException("Failure to build logs [setting] : 't' is reserved word, choose another word.");
            } else {
                this.map.put(str, str2);
            }
            return this;
        }
    }

    public static class SettingPrefBuilder {
        private final Map<String, Set<String>> map = new HashMap();

        private SettingPrefBuilder addAppPref(String str) {
            if (!this.map.containsKey(str) && !TextUtils.isEmpty(str)) {
                this.map.put(str, new HashSet());
            } else if (TextUtils.isEmpty(str)) {
                Utils.throwException("Failure to build logs [setting preference] : Preference name cannot be null.");
            }
            return this;
        }

        public SettingPrefBuilder addKey(String str, String str2) {
            if (TextUtils.isEmpty(str2)) {
                Utils.throwException("Failure to build logs [setting preference] : Setting key cannot be null.");
            }
            addAppPref(str);
            this.map.get(str).add(str2);
            return this;
        }

        public SettingPrefBuilder addKeys(String str, Set<String> set) {
            if (set == null || set.isEmpty()) {
                Utils.throwException("Failure to build logs [setting preference] : Setting keys cannot be null.");
            }
            addAppPref(str);
            Set<String> set2 = this.map.get(str);
            for (String str2 : set) {
                if (!TextUtils.isEmpty(str2)) {
                    set2.add(str2);
                }
            }
            return this;
        }

        public Map<String, Set<String>> build() {
            Debug.LogENG(this.map.toString());
            return this.map;
        }
    }

    public static class EventBuilder extends LogBuilder<EventBuilder> {
        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public Map<String, String> build() {
            if (!this.logs.containsKey("en")) {
                Utils.throwException("Failure to build Log : Event name cannot be null");
            }
            set("t", "ev");
            return super.build();
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public EventBuilder getThis() {
            return this;
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public /* bridge */ /* synthetic */ long getTimeStamp() {
            return super.getTimeStamp();
        }

        public EventBuilder setDimension(Map<String, String> map) {
            set("cd", Utils.makeDelimiterString(Validation.checkSizeLimit(map), Utils.Depth.TWO_DEPTH));
            return this;
        }

        public EventBuilder setEventId(String str) {
            if (TextUtils.isEmpty(str)) {
                Utils.throwException("Failure to build Log : Event id cannot be null");
            }
            set("en", str);
            return this;
        }

        @Deprecated
        public EventBuilder setEventName(String str) {
            return setEventId(str);
        }

        public EventBuilder setEventType(int i6) {
            set("et", String.valueOf(i6));
            return this;
        }

        public EventBuilder setEventValue(long j10) {
            set("ev", String.valueOf(j10));
            return this;
        }

        public EventBuilder setPersonalize(String[] strArr) {
            StringBuilder sb2 = new StringBuilder();
            for (String str : strArr) {
                if (sb2.length() != 0) {
                    sb2.append(Utils.Depth.TWO_DEPTH.getCollectionDLM());
                }
                sb2.append(str);
            }
            set("ps", sb2.toString());
            return this;
        }

        public EventBuilder setPersonalizedData(Map<String, String[]> map) {
            HashMap map2 = new HashMap();
            StringBuilder sb2 = new StringBuilder();
            for (Map.Entry<String, String[]> entry : map.entrySet()) {
                sb2.setLength(0);
                for (String str : entry.getValue()) {
                    if (sb2.length() != 0) {
                        sb2.append(Utils.Depth.THREE_DEPTH.getCollectionDLM());
                    }
                    sb2.append(str);
                }
                map2.put(entry.getKey(), sb2.toString());
            }
            set("pd", Utils.makeDelimiterString(map2, Utils.Depth.TWO_DEPTH));
            return this;
        }

        public EventBuilder setScreenView(String str) {
            if (!TextUtils.isEmpty(str)) {
                set("pn", str);
            }
            return getThis();
        }

        public EventBuilder setScreenView(Activity activity) {
            try {
                setScreenView(activity.getComponentName().getShortClassName());
            } catch (NullPointerException e3) {
                Debug.LogException(getClass(), e3);
            }
            return getThis();
        }
    }

    public static class ScreenViewBuilder extends LogBuilder<ScreenViewBuilder> {
        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public Map<String, String> build() {
            if (TextUtils.isEmpty(this.logs.get("pn"))) {
                Utils.throwException("Failure to build Log : Screen name cannot be null");
            } else {
                set("t", "pv");
            }
            return super.build();
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public ScreenViewBuilder getThis() {
            return this;
        }

        @Override // com.samsung.context.sdk.samsunganalytics.LogBuilders.LogBuilder
        public /* bridge */ /* synthetic */ long getTimeStamp() {
            return super.getTimeStamp();
        }

        public ScreenViewBuilder setDimension(Map<String, String> map) {
            set("cd", Utils.makeDelimiterString(Validation.checkSizeLimit(map), Utils.Depth.TWO_DEPTH));
            return getThis();
        }

        public ScreenViewBuilder setPersonalize(String[] strArr) {
            StringBuilder sb2 = new StringBuilder();
            for (String str : strArr) {
                if (sb2.length() != 0) {
                    sb2.append(Utils.Depth.TWO_DEPTH.getCollectionDLM());
                }
                sb2.append(str);
            }
            set("ps", sb2.toString());
            return this;
        }

        public ScreenViewBuilder setPersonalizedData(Map<String, String[]> map) {
            HashMap map2 = new HashMap();
            StringBuilder sb2 = new StringBuilder();
            for (Map.Entry<String, String[]> entry : map.entrySet()) {
                sb2.setLength(0);
                for (String str : entry.getValue()) {
                    if (sb2.length() != 0) {
                        sb2.append(Utils.Depth.THREE_DEPTH.getCollectionDLM());
                    }
                    sb2.append(str);
                }
                map2.put(entry.getKey(), sb2.toString());
            }
            set("pd", Utils.makeDelimiterString(map2, Utils.Depth.TWO_DEPTH));
            return this;
        }

        public ScreenViewBuilder setScreenValue(int i6) {
            set("pv", String.valueOf(i6));
            return this;
        }

        public ScreenViewBuilder setScreenView(String str) {
            if (TextUtils.isEmpty(str)) {
                Utils.throwException("Failure to set Screen View : Screen name cannot be null.");
            } else {
                set("pn", str);
            }
            return getThis();
        }

        public ScreenViewBuilder setScreenView(Activity activity) {
            try {
                setScreenView(activity.getComponentName().getShortClassName());
            } catch (NullPointerException e3) {
                Debug.LogException(getClass(), e3);
            }
            return getThis();
        }
    }
}
