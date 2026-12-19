package n1;

import androidx.fragment.app.Fragment;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class g extends j {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(int i6, Fragment fragment, String str) {
        super(fragment, str);
        if (i6 != 1) {
            k.m(fragment, "fragment");
        } else {
            k.m(fragment, "fragment");
            super(fragment, str);
        }
    }
}
