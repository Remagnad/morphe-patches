package com.honeyspace.ui.common.util;

import dn.n;
import java.text.Collator;
import java.util.Comparator;

/* JADX INFO: loaded from: classes2.dex */
public final class TitleComparator implements Comparator<String> {
    public static final TitleComparator INSTANCE = new TitleComparator();

    private TitleComparator() {
    }

    private final Collator getCollator() {
        return Collator.getInstance();
    }

    @Override // java.util.Comparator
    public int compare(String str, String str2) {
        LocaleUtils.Companion companion = LocaleUtils.Companion;
        if (companion.isChinesePinyinSortingOnApps()) {
            return companion.compareChineseTitle(str, str2);
        }
        if (str == null) {
            str = "";
        }
        String string = n.M0(str).toString();
        if (str2 == null) {
            str2 = "";
        }
        String string2 = n.M0(str2).toString();
        boolean z2 = false;
        boolean z3 = (n.s0(string) ^ true) && Character.isLetterOrDigit(string.codePointAt(0));
        if ((!n.s0(string2)) && Character.isLetterOrDigit(string2.codePointAt(0))) {
            z2 = true;
        }
        if (z3 && !z2) {
            return 1;
        }
        if (z3 || !z2) {
            return getCollator().compare(string, string2);
        }
        return -1;
    }
}
