package com.samsung.context.sdk.samsunganalytics.internal.setting;

import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;
import com.honeyspace.ui.common.parser.a;
import com.samsung.context.sdk.samsunganalytics.internal.util.Preferences;
import com.samsung.context.sdk.samsunganalytics.internal.util.Utils;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public class SettingLogReader {
    private static final int STATUS_LOG_BODY_LENGTH_LIMIT = 512;
    private final Set<String> appPrefNames;
    private final Context context;
    private final String three_depth_collection_delimiter;
    private final String two_depth_collection_delimiter;
    private final String two_depth_delimiter;

    public SettingLogReader(Context context) {
        this.context = context;
        this.appPrefNames = Preferences.getPreferences(context).getStringSet(Preferences.APP_PREF_NAMES, new HashSet());
        Utils.Depth depth = Utils.Depth.TWO_DEPTH;
        this.two_depth_delimiter = depth.getKeyValueDLM();
        this.two_depth_collection_delimiter = depth.getCollectionDLM();
        this.three_depth_collection_delimiter = Utils.Depth.THREE_DEPTH.getCollectionDLM();
    }

    private Set<String> getKeySet(String str) {
        return Preferences.getPreferences(this.context).getStringSet(str, new HashSet());
    }

    private SharedPreferences getPreference(String str) {
        return this.context.getSharedPreferences(str, 0);
    }

    private List<String> readFromApp() {
        String strJ;
        if (this.appPrefNames.isEmpty()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        String string = "";
        for (String str : this.appPrefNames) {
            SharedPreferences preference = getPreference(str);
            Set<String> keySet = getKeySet(str);
            for (Map.Entry<String, ?> entry : preference.getAll().entrySet()) {
                if (keySet.contains(entry.getKey())) {
                    Class<?> cls = entry.getValue().getClass();
                    if (cls.equals(Integer.class) || cls.equals(Float.class) || cls.equals(Long.class) || cls.equals(String.class) || cls.equals(Boolean.class)) {
                        strJ = "" + entry.getKey() + this.two_depth_delimiter + entry.getValue();
                    } else {
                        Set<String> set = (Set) entry.getValue();
                        String str2 = "" + entry.getKey() + this.two_depth_delimiter;
                        String strJ2 = null;
                        for (String str3 : set) {
                            if (!TextUtils.isEmpty(strJ2)) {
                                StringBuilder sbO = a.o(strJ2);
                                sbO.append(this.three_depth_collection_delimiter);
                                strJ2 = sbO.toString();
                            }
                            strJ2 = a.j(strJ2, str3);
                        }
                        strJ = a.j(str2, strJ2);
                    }
                    if (strJ.length() + string.length() > 512) {
                        arrayList.add(string);
                        string = "";
                    } else if (!TextUtils.isEmpty(string)) {
                        StringBuilder sbO2 = a.o(string);
                        sbO2.append(this.two_depth_collection_delimiter);
                        string = sbO2.toString();
                    }
                    string = a.j(string, strJ);
                }
            }
        }
        if (string.length() != 0) {
            arrayList.add(string);
        }
        return arrayList;
    }

    public List<String> read() {
        return readFromApp();
    }
}
