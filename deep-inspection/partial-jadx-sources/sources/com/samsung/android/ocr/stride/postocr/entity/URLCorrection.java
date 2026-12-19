package com.samsung.android.ocr.stride.postocr.entity;

import com.samsung.android.ocr.MOCRResult$Page;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ng.b;

/* JADX INFO: loaded from: classes2.dex */
public class URLCorrection {
    private static final String DOMAIN_EXTNS = "(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final String REGEX_SUB_HTTP = "(http(s)?)([:1\\/\\s]{2,5})";
    private static final String TAG = "URLCorrection";
    private static final String REGEX_HTTP_SPACE_COMMA = "(http(s)?)([:1\\/\\s]{2,5})(www)(\\.|\\s)+((([a-zA-Z0-9-]+)(\\s)*(,|\\.)(\\s)*)+)(\\s)*(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_HTTP_SPACE_COMMA = Pattern.compile(REGEX_HTTP_SPACE_COMMA, 2);
    private static final String REGEX_URL_COMMA_WO_SPACE = "((www)(,)([a-zA-Z0-9-.]+)([,.])(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co))|((www)([,.])([a-zA-Z0-9-._]+)(,)(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co))";
    private static final Pattern PAT_URL_COMMA_WO_SPACE = Pattern.compile(REGEX_URL_COMMA_WO_SPACE, 2);
    private static final String REGEX_URL_COMMA = "(www)(\\s)*(,)(\\s)*([a-zA-Z0-9-.]+)(\\s)*(,)(\\s)*(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_URL_COMMA = Pattern.compile(REGEX_URL_COMMA, 2);
    private static final String REGEX_URL_HTTP_BASIC = "(http(s)?)([:\\/\\s]{2,5})((([a-zA-Z0-9-]+)(\\s)*(\\.)(\\s)*){2,})(\\s)*(\\.)?(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_URL_HTTP_BASIC = Pattern.compile(REGEX_URL_HTTP_BASIC, 2);
    private static final String REGEX_URL_BASIC = "((([a-zA-Z0-9-]+)(\\s)*(\\.)(\\s)*){2,})(\\s)*(\\.)?(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_URL_BASIC = Pattern.compile(REGEX_URL_BASIC, 2);
    private static final String REGEX_STRICT_DOMAIN = "(?<=^|\\s)((([a-zA-Z0-9-]+)(\\s)*(\\.)(\\s)*)+)(\\s)*(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)(?=($|\\s))";
    private static final Pattern PAT_STRICT_DOMAIN = Pattern.compile(REGEX_STRICT_DOMAIN, 2);
    private static int GROUP_URL_HTTP_WWW = 3;

    public enum RegexActions {
        REPLACE_COMMA_MULTIPLE,
        REPLACE_COMMA,
        REPLACE_DOUBLE
    }

    private static void correctHttpSymbols(b bVar, int i6) {
        Pattern.compile(REGEX_SUB_HTTP);
        throw null;
    }

    private static void correctWwwDot(b bVar, int i6) {
        throw null;
    }

    private static int[] getMatchingIds(Matcher matcher, b bVar) {
        matcher.start();
        matcher.end();
        throw null;
    }

    private static void joinWords(b bVar, int i6, int i10) {
        joinWords(bVar, i6, i10, null);
    }

    public static void validateURLLine(MOCRResult$Page mOCRResult$Page) {
        throw null;
    }

    private static boolean validateUrl(String str) {
        String strTrim = str.toLowerCase().trim();
        return (strTrim.endsWith(". in") || strTrim.endsWith(". it")) ? false : true;
    }

    private static void joinWords(b bVar, int i6, int i10, RegexActions regexActions) {
        new ArrayList();
        if (i6 <= 0) {
            throw null;
        }
        throw null;
    }
}
