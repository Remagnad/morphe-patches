package com.samsung.android.ocr.stride.postocr.entity;

import com.samsung.android.ocr.MOCRResult$Page;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import ng.b;

/* JADX INFO: loaded from: classes2.dex */
public class EmailCorrection {
    private static final String DOMAIN_EXTNS = "(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final String TAG = "EmailCorrection";
    private static final String REGEX_SPACE_BW_NAME = "([a-zA-Z0-9]+)(\\s)*(\\.)(\\s)*([a-zA-Z0-9]+)(\\s)*@(\\s)*([a-zA-Z0-9]+)(\\s)*(\\.)(\\s)*(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_SPACE_BW_NAMES = Pattern.compile(REGEX_SPACE_BW_NAME, 2);
    private static final String REGEX_EMAIL_BASIC = "([a-zA-Z0-9-._]+)(\\s)*@(\\s)*([a-zA-Z0-9]+)(\\s)*(\\.)(\\s)*(\\.)?(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_EMAIL_BASIC = Pattern.compile(REGEX_EMAIL_BASIC, 2);
    private static final String REGEX_EMAIL_COMMA = "([a-zA-Z0-9-._]+)(\\s)*@(\\s)*([a-zA-Z0-9]+)(\\s)*(,)(\\s)*(com|in|kr|se|org|net|mil|tk|cn|de|uk|nl|icu|ru|ir|au|ua|us|fr|es|ca|it|gov|edu|co)";
    private static final Pattern PAT_EMAIL_COMMA = Pattern.compile(REGEX_EMAIL_COMMA, 2);

    public enum RegexActions {
        REPLACE_COMMA,
        REPLACE_DOUBLE
    }

    private static int[] getMatchingIds(Matcher matcher, b bVar) {
        matcher.start();
        matcher.end();
        throw null;
    }

    private static void joinWords(b bVar, int i6, int i10) {
        joinWords(bVar, i6, i10, null);
    }

    public static void validateEmailLine(MOCRResult$Page mOCRResult$Page) {
        throw null;
    }

    private static void joinWords(b bVar, int i6, int i10, RegexActions regexActions) {
        new ArrayList();
        if (i6 <= 0) {
            throw null;
        }
        throw null;
    }
}
