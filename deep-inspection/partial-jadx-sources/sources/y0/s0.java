package y0;

import android.view.View;
import java.util.Collection;

/* JADX INFO: loaded from: classes.dex */
public abstract class s0 {
    public static void a(View view, Collection<View> collection, int i6) {
        view.addKeyboardNavigationClusters(collection, i6);
    }

    public static int b(View view) {
        return view.getImportantForAutofill();
    }

    public static int c(View view) {
        return view.getNextClusterForwardId();
    }

    public static boolean d(View view) {
        return view.hasExplicitFocusable();
    }

    public static boolean e(View view) {
        return view.isFocusedByDefault();
    }

    public static boolean f(View view) {
        return view.isImportantForAutofill();
    }

    public static boolean g(View view) {
        return view.isKeyboardNavigationCluster();
    }

    public static View h(View view, View view2, int i6) {
        return view.keyboardNavigationClusterSearch(view2, i6);
    }

    public static boolean i(View view) {
        return view.restoreDefaultFocus();
    }

    public static void j(View view, String... strArr) {
        view.setAutofillHints(strArr);
    }

    public static void k(View view, boolean z2) {
        view.setFocusedByDefault(z2);
    }

    public static void l(View view, int i6) {
        view.setImportantForAutofill(i6);
    }

    public static void m(View view, boolean z2) {
        view.setKeyboardNavigationCluster(z2);
    }

    public static void n(View view, int i6) {
        view.setNextClusterForwardId(i6);
    }

    public static void o(View view, CharSequence charSequence) {
        view.setTooltipText(charSequence);
    }
}
