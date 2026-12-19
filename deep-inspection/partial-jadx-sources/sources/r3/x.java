package r3;

import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final View f21184b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HashMap f21183a = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f21185c = new ArrayList();

    public x(View view) {
        this.f21184b = view;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return this.f21184b == xVar.f21184b && this.f21183a.equals(xVar.f21183a);
    }

    public final int hashCode() {
        return this.f21183a.hashCode() + (this.f21184b.hashCode() * 31);
    }

    public final String toString() {
        StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q("TransitionValues@" + Integer.toHexString(hashCode()) + ":\n", "    view = ");
        sbQ.append(this.f21184b);
        sbQ.append(ParserConstants.NEW_LINE);
        String strJ = com.honeyspace.ui.common.parser.a.j(sbQ.toString(), "    values:");
        HashMap map = this.f21183a;
        for (String str : map.keySet()) {
            strJ = strJ + "    " + str + ": " + map.get(str) + ParserConstants.NEW_LINE;
        }
        return strJ;
    }
}
