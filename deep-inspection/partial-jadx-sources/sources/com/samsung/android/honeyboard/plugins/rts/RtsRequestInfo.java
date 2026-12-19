package com.samsung.android.honeyboard.plugins.rts;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public class RtsRequestInfo {
    public static final String RTS_COUNTRY_CODE = "rts_country_code";
    public static final String RTS_LANGUAGE_CODE = "rts_language_code";
    public static final String RTS_SEARCH_TERM = "rts_search_term";
    private final Map<String, String> mData;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Key {
    }

    public RtsRequestInfo(Map<String, String> map) {
        HashMap map2 = new HashMap();
        this.mData = map2;
        map2.putAll(map);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0033  */
    private String getDefault(String str) {
        byte b3;
        int iHashCode = str.hashCode();
        if (iHashCode != 939597094) {
            if (iHashCode != 1004066773) {
                if (iHashCode == 2078886916 && str.equals(RTS_COUNTRY_CODE)) {
                    b3 = 1;
                } else {
                    b3 = -1;
                }
            } else if (str.equals(RTS_SEARCH_TERM)) {
                b3 = 2;
            } else {
                b3 = -1;
            }
        } else if (str.equals(RTS_LANGUAGE_CODE)) {
            b3 = 0;
        } else {
            b3 = -1;
        }
        if (b3 != 0) {
            return b3 != 1 ? "" : "US";
        }
        return "en";
    }

    public String getValue(String str) {
        return str == null ? "" : this.mData.getOrDefault(str, getDefault(str));
    }
}
