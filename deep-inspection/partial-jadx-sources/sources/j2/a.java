package j2;

import android.database.CharArrayBuffer;
import android.net.Uri;
import com.honeyspace.common.log.SALoggingUtils;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f14717a = {"[\\uAC00-\\uAE4A]", "[\\uAE4C-\\uB091]", "", "[\\uB098-\\uB2E2]", "", "", "[\\uB2E4-\\uB52A]", "[\\uB530-\\uB775]", "[\\uB77C-\\uB9C1]", "", "", "", "", "", "", "", "[\\uB9C8-\\uBC11]", "[\\uBC14-\\uBE5B]", "[\\uBE60-\\uC0A5]", "", "[\\uC0AC-\\uC2F6]", "[\\uC2F8-\\uC53D]", "[\\uC544-\\uC78E]", "[\\uC790-\\uC9DA]", "[\\uC9DC-\\uCC27]", "[\\uCC28-\\uCE6D]", "[\\uCE74-\\uD0B9]", "[\\uD0C0-\\uD305]", "[\\uD30C-\\uD551]", "[\\uD558-\\uD79D]"};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f14718b = new Uri.Builder().scheme("content").authority("com.samsung.android.scs.ai.search").appendPath("v1").appendPath(SALoggingUtils.SA_APPLICATION).build();

    static {
        new Uri.Builder().scheme("content").authority("com.samsung.android.bixby.service.bixbysearch.ai.search").appendPath("v1").appendPath(SALoggingUtils.SA_APPLICATION).build();
    }

    public static int a(String str, String str2) {
        CharArrayBuffer charArrayBuffer = new CharArrayBuffer(128);
        char[] cArr = charArrayBuffer.data;
        if (cArr == null || cArr.length < str.length()) {
            charArrayBuffer.data = str.toCharArray();
        } else {
            str.getChars(0, str.length(), cArr, 0);
        }
        charArrayBuffer.sizeCopied = str.length();
        StringBuilder sb2 = new StringBuilder("(");
        if (str2 == null || !str2.matches("[0-9|a-z|A-Z|ㄱ-ㅎ|ㅏ-ㅣ|가-힣| ]*")) {
            str2 = str2 != null ? Pattern.quote(str2) : "";
        }
        int length = str2.length();
        StringBuilder sb3 = new StringBuilder();
        sb3.setLength(0);
        int i6 = 0;
        while (true) {
            int i10 = i6 + 1;
            int iCodePointAt = str2.codePointAt(i6);
            if ((iCodePointAt >= 4352 && iCodePointAt <= 4370) || (iCodePointAt >= 12593 && iCodePointAt <= 12622) || (iCodePointAt >= 44032 && iCodePointAt <= 44032)) {
                if (iCodePointAt >= 12593 && iCodePointAt <= 12622) {
                    sb3.append(f14717a[iCodePointAt - 12593]);
                } else {
                    sb3.appendCodePoint(iCodePointAt);
                }
            } else {
                sb3.appendCodePoint(iCodePointAt);
            }
            if (i10 >= length) {
                break;
            }
            i6 = i10;
        }
        sb2.append(sb3.toString());
        sb2.append(")");
        Matcher matcher = Pattern.compile(sb2.toString()).matcher(new String(charArrayBuffer.data, 0, charArrayBuffer.sizeCopied));
        if (matcher.find()) {
            return matcher.start();
        }
        return -1;
    }
}
