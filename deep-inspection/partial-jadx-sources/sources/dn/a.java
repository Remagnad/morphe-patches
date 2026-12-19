package dn;

import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Charset f9100a;

    static {
        Charset charsetForName = Charset.forName("UTF-8");
        gi.k.l(charsetForName, "forName(\"UTF-8\")");
        f9100a = charsetForName;
        gi.k.l(Charset.forName("UTF-16"), "forName(\"UTF-16\")");
        gi.k.l(Charset.forName("UTF-16BE"), "forName(\"UTF-16BE\")");
        gi.k.l(Charset.forName("UTF-16LE"), "forName(\"UTF-16LE\")");
        gi.k.l(Charset.forName("US-ASCII"), "forName(\"US-ASCII\")");
        gi.k.l(Charset.forName("ISO-8859-1"), "forName(\"ISO-8859-1\")");
    }
}
