package com.honeyspace.ui.common.iconview;

import android.database.CharArrayBuffer;
import gi.k;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public final class LanguagePatternUtils {
    public static final LanguagePatternUtils INSTANCE = new LanguagePatternUtils();

    public static final class Korean {
        private static final int HANGEUL_CODE_CHOSUNG_HIEUH = 4370;
        private static final int HANGEUL_CODE_CHOSUNG_KIYEOK = 4352;
        private static final int HANGEUL_CODE_LETTER_HIEUH = 12622;
        private static final int HANGEUL_CODE_LETTER_KIYEOK = 12593;
        private static final int HANGEUL_CODE_SYLLABLE_GA = 44032;
        private static final int HANGEUL_CODE_SYLLABLE_HIH = 44032;
        public static final Korean INSTANCE = new Korean();
        private static final String[] KOREAN_RANGE_PATTERN = {"[\\uAC00-\\uAE4A]", "[\\uAE4C-\\uB091]", "", "[\\uB098-\\uB2E2]", "", "", "[\\uB2E4-\\uB52A]", "[\\uB530-\\uB775]", "[\\uB77C-\\uB9C1]", "", "", "", "", "", "", "", "[\\uB9C8-\\uBC11]", "[\\uBC14-\\uBE5B]", "[\\uBE60-\\uC0A5]", "", "[\\uC0AC-\\uC2F6]", "[\\uC2F8-\\uC53D]", "[\\uC544-\\uC78E]", "[\\uC790-\\uC9DA]", "[\\uC9DC-\\uCC27]", "[\\uCC28-\\uCE6D]", "[\\uCE74-\\uD0B9]", "[\\uD0C0-\\uD305]", "[\\uD30C-\\uD551]", "[\\uD558-\\uD79D]"};

        private Korean() {
        }

        private final String extractPattern(String str) {
            k.j(str);
            int length = str.length();
            StringBuilder sb2 = new StringBuilder();
            int i6 = 0;
            sb2.setLength(0);
            while (true) {
                int i10 = i6 + 1;
                int iCodePointAt = str.codePointAt(i6);
                if (isKoreanCharacter(iCodePointAt) && isConsonantCharacter(iCodePointAt)) {
                    sb2.append(getRegexPatternOfKoreanCharacter(iCodePointAt));
                } else {
                    sb2.appendCodePoint(iCodePointAt);
                }
                if (i10 >= length) {
                    String string = sb2.toString();
                    k.l(string, "sb.toString()");
                    return string;
                }
                i6 = i10;
            }
        }

        private final String getRegexPatternOfKoreanCharacter(int i6) {
            return KOREAN_RANGE_PATTERN[i6 - 12593];
        }

        private final boolean isConsonantCharacter(int i6) {
            return HANGEUL_CODE_LETTER_KIYEOK <= i6 && i6 < 12623;
        }

        private final boolean isKoreanCharacter(int i6) {
            if (HANGEUL_CODE_CHOSUNG_KIYEOK <= i6 && i6 < 4371) {
                return true;
            }
            if (HANGEUL_CODE_LETTER_KIYEOK <= i6 && i6 < 12623) {
                return true;
            }
            return 44032 <= i6 && i6 < 44033;
        }

        public final Pattern createPattern(String str) {
            k.m(str, "query");
            Pattern patternCompile = Pattern.compile("(" + extractPattern(LanguagePatternUtils.INSTANCE.escapeSpecialChar(str)) + ")");
            k.l(patternCompile, "compile(patternBuilder)");
            return patternCompile;
        }
    }

    private LanguagePatternUtils() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String escapeSpecialChar(String str) {
        if (str != null) {
            int i6 = 0;
            if (!(str.length() == 0)) {
                StringBuffer stringBuffer = new StringBuffer();
                while (i6 < str.length()) {
                    int i10 = i6 + 1;
                    char cCharAt = str.charAt(i6);
                    if (!Character.isLetterOrDigit(cCharAt)) {
                        stringBuffer.append("\\");
                    }
                    stringBuffer.append(cCharAt);
                    i6 = i10;
                }
                return stringBuffer.toString();
            }
        }
        return str;
    }

    private final CharArrayBuffer toCharArrayBuffer(String str, int i6) {
        if (i6 < 0) {
            return new CharArrayBuffer(0);
        }
        CharArrayBuffer charArrayBuffer = new CharArrayBuffer(i6);
        if (str != null) {
            char[] cArr = charArrayBuffer.data;
            if (cArr == null || cArr.length < str.length()) {
                char[] charArray = str.toCharArray();
                k.l(charArray, "this as java.lang.String).toCharArray()");
                charArrayBuffer.data = charArray;
            } else {
                str.getChars(0, str.length(), cArr, 0);
            }
            charArrayBuffer.sizeCopied = str.length();
        } else {
            charArrayBuffer.sizeCopied = 0;
        }
        return charArrayBuffer;
    }

    public final int getMatchedStringOffset(String str, String str2) {
        k.m(str2, "query");
        CharArrayBuffer charArrayBuffer = toCharArrayBuffer(str, 128);
        Pattern patternCreatePattern = Korean.INSTANCE.createPattern(str2);
        char[] cArr = charArrayBuffer.data;
        k.l(cArr, "targetBuffer.data");
        Matcher matcher = patternCreatePattern.matcher(new String(cArr, 0, charArrayBuffer.sizeCopied));
        if (matcher.find()) {
            return matcher.start();
        }
        return -1;
    }
}
