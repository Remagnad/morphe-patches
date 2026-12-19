package com.honeyspace.ui.common.util;

import android.os.LocaleList;
import com.android.systemui.flags.FlagManager;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import dn.n;
import gi.k;
import java.text.Collator;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class LocaleUtils implements LogTag {
    private static final String CHINA_LOCALE = "zh_CN_#Hans";
    private static final String HONGKONG_LOCALE = "zh_HK_#Hant";
    private static final String NBSP_SPACE = " ";
    private static final String TAIWAN_LOCALE = "zh_TW_#Hant";
    private static LocaleUtils instance;
    private static Locale locale;
    private static f8.d processor;
    private final String tag;
    public static final Companion Companion = new Companion(null);
    private static final String ENGLISH_LANGUAGE = Locale.ENGLISH.getLanguage();
    private static final String CHINESE_LANGUAGE = Locale.CHINESE.getLanguage();
    private static final String JAPANESE_LANGUAGE = Locale.JAPANESE.getLanguage();
    private static final String KOREAN_LANGUAGE = Locale.KOREAN.getLanguage();

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        /* JADX WARN: Code duplicated, block: B:11:0x001e  */
        private final LocaleUtils getInstance() {
            kotlin.jvm.internal.f fVar = null;
            if (LocaleUtils.instance != null) {
                Locale locale = Locale.getDefault();
                Locale locale2 = LocaleUtils.locale;
                if (locale2 == null) {
                    k.Z("locale");
                    throw null;
                }
                if (!k.d(locale, locale2)) {
                    LocaleUtils.instance = new LocaleUtils(fVar);
                }
            } else {
                LocaleUtils.instance = new LocaleUtils(fVar);
            }
            return LocaleUtils.instance;
        }

        public final int compareChineseTitle(String str, String str2) {
            String strMakeSectionString;
            String strMakeSectionString2;
            Collator collator = Collator.getInstance();
            k.l(collator, "getInstance()");
            String str3 = str == null ? "" : str;
            if (str2 == null) {
                str2 = "";
            }
            LocaleUtils localeUtils = get();
            if (localeUtils != null && (strMakeSectionString2 = localeUtils.makeSectionString(str, true)) != null) {
                str3 = strMakeSectionString2;
            }
            LocaleUtils localeUtils2 = get();
            if (localeUtils2 != null && (strMakeSectionString = localeUtils2.makeSectionString(str2, true)) != null) {
                str2 = strMakeSectionString;
            }
            int iCompare = collator.compare(str3, str2);
            return iCompare == 0 ? collator.compare(str3, str2) : iCompare;
        }

        public final synchronized LocaleUtils get() {
            return getInstance();
        }

        public final boolean isChinesePinyinSortingOnApps() {
            return Rune.Companion.getSUPPORT_CHINA_MODEL() && k.d(Locale.getDefault().toString(), LocaleUtils.CHINA_LOCALE);
        }
    }

    public /* synthetic */ LocaleUtils(kotlin.jvm.internal.f fVar) {
        this();
    }

    private final String getConsistKey(String str) {
        f8.d dVar = processor;
        if (dVar != null) {
            return dVar.b(str);
        }
        k.Z("processor");
        throw null;
    }

    private final boolean isChinese() {
        if (!isChinesePinyinSearching()) {
            String str = CHINESE_LANGUAGE;
            Locale locale2 = locale;
            if (locale2 == null) {
                k.Z("locale");
                throw null;
            }
            if (!k.d(str, locale2.getLanguage())) {
                if (Rune.Companion.getSUPPORT_CHINA_MODEL()) {
                    String str2 = KOREAN_LANGUAGE;
                    Locale locale3 = locale;
                    if (locale3 == null) {
                        k.Z("locale");
                        throw null;
                    }
                    if (!k.d(str2, locale3.getLanguage())) {
                        String str3 = JAPANESE_LANGUAGE;
                        Locale locale4 = locale;
                        if (locale4 == null) {
                            k.Z("locale");
                            throw null;
                        }
                        if (!k.d(str3, locale4.getLanguage())) {
                        }
                    }
                }
                return false;
            }
        }
        return true;
    }

    private final boolean isChineseHK() {
        return k.d(Locale.getDefault().toString(), HONGKONG_LOCALE);
    }

    private final boolean isChineseTW() {
        return k.d(Locale.getDefault().toString(), TAIWAN_LOCALE);
    }

    private final boolean isJapanese() {
        String str = JAPANESE_LANGUAGE;
        Locale locale2 = locale;
        if (locale2 != null) {
            return k.d(str, locale2.getLanguage());
        }
        k.Z("locale");
        throw null;
    }

    public final Iterator<String> getNameLookupKeys(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        f8.d dVar = processor;
        if (dVar != null) {
            return dVar.a(str);
        }
        k.Z("processor");
        throw null;
    }

    public final String getSortKey(String str) {
        k.m(str, FlagManager.EXTRA_NAME);
        f8.d dVar = processor;
        if (dVar != null) {
            return dVar.c(str);
        }
        k.Z("processor");
        throw null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isChineseLookupSearching() {
        return isChineseHK() || isChineseTW() || isChinesePinyinSearching();
    }

    public final boolean isChinesePinyinSearching() {
        return k.d(Locale.getDefault().toString(), CHINA_LOCALE) || (Rune.Companion.getSUPPORT_CHINA_MODEL() && k.d(ENGLISH_LANGUAGE, Locale.getDefault().getLanguage()));
    }

    public final String makeSectionString(String str, boolean z2) {
        if (str == null || str.length() == 0) {
            return "";
        }
        String string = n.K0(n.y0(str, NBSP_SPACE, " ")).toString();
        if (!(string.length() > 0)) {
            LogTagBuildersKt.warn(this, "cannot make sectionString");
            return string;
        }
        if (!Character.isLetterOrDigit(string.charAt(0))) {
            return ItemKt.OLD_DELIMITER_USER_ID;
        }
        if (z2) {
            Locale locale2 = Locale.getDefault();
            k.l(locale2, "getDefault()");
            string = string.toUpperCase(locale2);
            k.l(string, "this as java.lang.String).toUpperCase(locale)");
        }
        return getConsistKey(string);
    }

    private LocaleUtils() {
        this.tag = "LocaleUtils";
        LogTagBuildersKt.info(this, "init primary = " + Locale.getDefault() + ", list = " + LocaleList.getDefault());
        Locale locale2 = Locale.getDefault();
        k.l(locale2, "getDefault()");
        locale = locale2;
        processor = isChineseTW() ? new f8.b(1) : isChineseHK() ? new f8.b(0) : isChinese() ? new f8.c(0) : isJapanese() ? new f8.c(1) : new f8.a();
    }
}
