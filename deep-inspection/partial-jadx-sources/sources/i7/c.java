package i7;

import android.content.Context;
import android.content.res.ColorStateList;
import com.google.android.setupcompat.template.FooterActionButton;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f14108a = new HashMap();

    public static void a(Context context, FooterActionButton footerActionButton, h7.a aVar) {
        if (h7.c.a(context).m(aVar)) {
            int iC = h7.c.a(context).c(context, aVar);
            if (iC != 0) {
                footerActionButton.setTextColor(ColorStateList.valueOf(iC));
                return;
            }
            return;
        }
        HashMap map = f14108a;
        if (!map.containsKey(Integer.valueOf(footerActionButton.getId()))) {
            throw new IllegalStateException("There is no saved default color for button");
        }
        footerActionButton.setTextColor((ColorStateList) map.get(Integer.valueOf(footerActionButton.getId())));
    }
}
