package p5;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.performance.BinderChecker;
import j5.o;

/* JADX INFO: loaded from: classes.dex */
public final class d extends o {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final d f19702j;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f19705i;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f19704h = 2;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final char[] f19703e = new char[32];

    static {
        String property;
        try {
            property = System.getProperty("line.separator");
        } catch (Throwable unused) {
            property = ParserConstants.NEW_LINE;
        }
        f19702j = new d(property);
    }

    public d(String str) {
        int i6 = 0;
        for (int i10 = 0; i10 < 16; i10++) {
            BinderChecker.LINE_PREFIX.getChars(0, 2, this.f19703e, i6);
            i6 += 2;
        }
        this.f19705i = str;
    }

    public final void a(j5.e eVar, int i6) {
        eVar.l0(this.f19705i);
        if (i6 <= 0) {
            return;
        }
        int length = i6 * this.f19704h;
        while (true) {
            char[] cArr = this.f19703e;
            if (length <= cArr.length) {
                eVar.m0(cArr, length);
                return;
            } else {
                eVar.m0(cArr, cArr.length);
                length -= cArr.length;
            }
        }
    }
}
