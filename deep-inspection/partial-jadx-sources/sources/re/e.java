package re;

import gi.k;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Pattern f21658a;

    static {
        Pattern patternCompile = Pattern.compile("^[\\s|\\p{javaSpaceChar}]*(.*)[\\s|\\p{javaSpaceChar}]*$");
        k.l(patternCompile, "compile(\"^[\\\\s|\\\\p{javaS…s|\\\\p{javaSpaceChar}]*$\")");
        f21658a = patternCompile;
    }

    public static String a(CharSequence charSequence) {
        if (charSequence == null) {
            return "";
        }
        String strReplaceAll = f21658a.matcher(charSequence).replaceAll("$1");
        k.l(strReplaceAll, "m.replaceAll(\"$1\")");
        return strReplaceAll;
    }
}
