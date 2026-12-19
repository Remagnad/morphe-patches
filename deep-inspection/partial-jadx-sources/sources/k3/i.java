package k3;

import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final /* synthetic */ int f16054f = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f16055a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String[] f16056b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public String f16057c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object[] f16058d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f16059e;

    static {
        Pattern.compile("\\s*\\d+\\s*(,\\s*\\d+\\s*)?");
    }

    public i(String str) {
        this.f16055a = str;
    }

    public static void a(StringBuilder sb2, String str, String str2) {
        if (str2 == null || str2.length() == 0) {
            return;
        }
        sb2.append(str);
        sb2.append(str2);
    }
}
