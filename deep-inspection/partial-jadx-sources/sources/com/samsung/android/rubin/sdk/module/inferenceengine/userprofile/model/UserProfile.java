package com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.model;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class UserProfile {

    @ContractKey(key = "category")
    private final String category;

    @ContractKey(key = "create_time")
    private final String createdTime;

    @ContractKey(key = "data1")
    private final String data1;

    @ContractKey(key = "data10")
    private final String data10;

    @ContractKey(key = "data2")
    private final String data2;

    @ContractKey(key = "data3")
    private final String data3;

    @ContractKey(key = "data4")
    private final String data4;

    @ContractKey(key = "data5")
    private final String data5;

    @ContractKey(key = "data6")
    private final String data6;

    @ContractKey(key = "data7")
    private final String data7;

    @ContractKey(key = "data8")
    private final String data8;

    @ContractKey(key = "data9")
    private final String data9;

    @ContractKey(key = "data_type")
    private final String dataType;

    @ContractKey(key = "feature_type")
    private final String featureType;

    @ContractKey(key = "frequence")
    private final String frequency;

    @ContractKey(key = "period_type")
    @ContractMapper(PeriodTypeMapper.class)
    private final PeriodType periodType;

    @ContractKey(key = "score")
    private final String score;

    @ContractKey(key = "score_type")
    private final String scoreType;

    @ContractKey(key = "title")
    private final String title;

    @ContractKey(key = "value")
    private final String value;

    @ContractKey(key = "version")
    private final String version;

    public UserProfile() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 2097151, null);
    }

    public final String component1() {
        return this.version;
    }

    public final String component10() {
        return this.frequency;
    }

    public final String component11() {
        return this.score;
    }

    public final String component12() {
        return this.data1;
    }

    public final String component13() {
        return this.data2;
    }

    public final String component14() {
        return this.data3;
    }

    public final String component15() {
        return this.data4;
    }

    public final String component16() {
        return this.data5;
    }

    public final String component17() {
        return this.data6;
    }

    public final String component18() {
        return this.data7;
    }

    public final String component19() {
        return this.data8;
    }

    public final String component2() {
        return this.createdTime;
    }

    public final String component20() {
        return this.data9;
    }

    public final String component21() {
        return this.data10;
    }

    public final PeriodType component3() {
        return this.periodType;
    }

    public final String component4() {
        return this.category;
    }

    public final String component5() {
        return this.featureType;
    }

    public final String component6() {
        return this.dataType;
    }

    public final String component7() {
        return this.scoreType;
    }

    public final String component8() {
        return this.value;
    }

    public final String component9() {
        return this.title;
    }

    public final UserProfile copy(String str, String str2, PeriodType periodType, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, String str18, String str19, String str20) {
        k.m(str, "version");
        k.m(str2, "createdTime");
        k.m(periodType, "periodType");
        k.m(str3, "category");
        k.m(str4, "featureType");
        k.m(str5, "dataType");
        k.m(str6, "scoreType");
        k.m(str7, "value");
        k.m(str8, "title");
        k.m(str9, "frequency");
        k.m(str10, "score");
        k.m(str11, "data1");
        k.m(str12, "data2");
        k.m(str13, "data3");
        k.m(str14, "data4");
        k.m(str15, "data5");
        k.m(str16, "data6");
        k.m(str17, "data7");
        k.m(str18, "data8");
        k.m(str19, "data9");
        k.m(str20, "data10");
        return new UserProfile(str, str2, periodType, str3, str4, str5, str6, str7, str8, str9, str10, str11, str12, str13, str14, str15, str16, str17, str18, str19, str20);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof UserProfile)) {
            return false;
        }
        UserProfile userProfile = (UserProfile) obj;
        return k.d(this.version, userProfile.version) && k.d(this.createdTime, userProfile.createdTime) && this.periodType == userProfile.periodType && k.d(this.category, userProfile.category) && k.d(this.featureType, userProfile.featureType) && k.d(this.dataType, userProfile.dataType) && k.d(this.scoreType, userProfile.scoreType) && k.d(this.value, userProfile.value) && k.d(this.title, userProfile.title) && k.d(this.frequency, userProfile.frequency) && k.d(this.score, userProfile.score) && k.d(this.data1, userProfile.data1) && k.d(this.data2, userProfile.data2) && k.d(this.data3, userProfile.data3) && k.d(this.data4, userProfile.data4) && k.d(this.data5, userProfile.data5) && k.d(this.data6, userProfile.data6) && k.d(this.data7, userProfile.data7) && k.d(this.data8, userProfile.data8) && k.d(this.data9, userProfile.data9) && k.d(this.data10, userProfile.data10);
    }

    public final String getCategory() {
        return this.category;
    }

    public final String getCreatedTime() {
        return this.createdTime;
    }

    public final String getData1() {
        return this.data1;
    }

    public final String getData10() {
        return this.data10;
    }

    public final String getData2() {
        return this.data2;
    }

    public final String getData3() {
        return this.data3;
    }

    public final String getData4() {
        return this.data4;
    }

    public final String getData5() {
        return this.data5;
    }

    public final String getData6() {
        return this.data6;
    }

    public final String getData7() {
        return this.data7;
    }

    public final String getData8() {
        return this.data8;
    }

    public final String getData9() {
        return this.data9;
    }

    public final String getDataType() {
        return this.dataType;
    }

    public final String getFeatureType() {
        return this.featureType;
    }

    public final String getFrequency() {
        return this.frequency;
    }

    public final PeriodType getPeriodType() {
        return this.periodType;
    }

    public final String getScore() {
        return this.score;
    }

    public final String getScoreType() {
        return this.scoreType;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getValue() {
        return this.value;
    }

    public final String getVersion() {
        return this.version;
    }

    public int hashCode() {
        return this.data10.hashCode() + e.f(this.data9, e.f(this.data8, e.f(this.data7, e.f(this.data6, e.f(this.data5, e.f(this.data4, e.f(this.data3, e.f(this.data2, e.f(this.data1, e.f(this.score, e.f(this.frequency, e.f(this.title, e.f(this.value, e.f(this.scoreType, e.f(this.dataType, e.f(this.featureType, e.f(this.category, (this.periodType.hashCode() + e.f(this.createdTime, this.version.hashCode() * 31, 31)) * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31), 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("UserProfile(version=");
        sb2.append(this.version);
        sb2.append(", createdTime=");
        sb2.append(this.createdTime);
        sb2.append(", periodType=");
        sb2.append(this.periodType);
        sb2.append(", category=");
        sb2.append(this.category);
        sb2.append(", featureType=");
        sb2.append(this.featureType);
        sb2.append(", dataType=");
        sb2.append(this.dataType);
        sb2.append(", scoreType=");
        sb2.append(this.scoreType);
        sb2.append(", value=");
        sb2.append(this.value);
        sb2.append(", title=");
        sb2.append(this.title);
        sb2.append(", frequency=");
        sb2.append(this.frequency);
        sb2.append(", score=");
        sb2.append(this.score);
        sb2.append(", data1=");
        sb2.append(this.data1);
        sb2.append(", data2=");
        sb2.append(this.data2);
        sb2.append(", data3=");
        sb2.append(this.data3);
        sb2.append(", data4=");
        sb2.append(this.data4);
        sb2.append(", data5=");
        sb2.append(this.data5);
        sb2.append(", data6=");
        sb2.append(this.data6);
        sb2.append(", data7=");
        sb2.append(this.data7);
        sb2.append(", data8=");
        sb2.append(this.data8);
        sb2.append(", data9=");
        sb2.append(this.data9);
        sb2.append(", data10=");
        return e.k(sb2, this.data10, ')');
    }

    public UserProfile(String str, String str2, PeriodType periodType, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, String str18, String str19, String str20) {
        k.m(str, "version");
        k.m(str2, "createdTime");
        k.m(periodType, "periodType");
        k.m(str3, "category");
        k.m(str4, "featureType");
        k.m(str5, "dataType");
        k.m(str6, "scoreType");
        k.m(str7, "value");
        k.m(str8, "title");
        k.m(str9, "frequency");
        k.m(str10, "score");
        k.m(str11, "data1");
        k.m(str12, "data2");
        k.m(str13, "data3");
        k.m(str14, "data4");
        k.m(str15, "data5");
        k.m(str16, "data6");
        k.m(str17, "data7");
        k.m(str18, "data8");
        k.m(str19, "data9");
        k.m(str20, "data10");
        this.version = str;
        this.createdTime = str2;
        this.periodType = periodType;
        this.category = str3;
        this.featureType = str4;
        this.dataType = str5;
        this.scoreType = str6;
        this.value = str7;
        this.title = str8;
        this.frequency = str9;
        this.score = str10;
        this.data1 = str11;
        this.data2 = str12;
        this.data3 = str13;
        this.data4 = str14;
        this.data5 = str15;
        this.data6 = str16;
        this.data7 = str17;
        this.data8 = str18;
        this.data9 = str19;
        this.data10 = str20;
    }

    public /* synthetic */ UserProfile(String str, String str2, PeriodType periodType, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, String str12, String str13, String str14, String str15, String str16, String str17, String str18, String str19, String str20, int i6, f fVar) {
        this((i6 & 1) != 0 ? "UNKNOWN" : str, (i6 & 2) != 0 ? "UNKNOWN" : str2, (i6 & 4) != 0 ? PeriodType.UNKNOWN_TYPE : periodType, (i6 & 8) != 0 ? "UNKNOWN" : str3, (i6 & 16) != 0 ? "UNKNOWN" : str4, (i6 & 32) != 0 ? "UNKNOWN" : str5, (i6 & 64) != 0 ? "UNKNOWN" : str6, (i6 & 128) != 0 ? "UNKNOWN" : str7, (i6 & 256) != 0 ? "UNKNOWN" : str8, (i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? "UNKNOWN" : str9, (i6 & 1024) != 0 ? "UNKNOWN" : str10, (i6 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? "UNKNOWN" : str11, (i6 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? "UNKNOWN" : str12, (i6 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? "UNKNOWN" : str13, (i6 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? "UNKNOWN" : str14, (i6 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? "UNKNOWN" : str15, (i6 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? "UNKNOWN" : str16, (i6 & AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND) != 0 ? "UNKNOWN" : str17, (i6 & 262144) != 0 ? "UNKNOWN" : str18, (i6 & AppTransitionParams.TransitionParams.FLAG_DY) != 0 ? "UNKNOWN" : str19, (i6 & AppTransitionParams.TransitionParams.FLAG_WIDTH) != 0 ? "UNKNOWN" : str20);
    }
}
